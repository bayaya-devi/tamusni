import { queueProNotice } from "../../_lib/pro-mail.js";
import { json, readBody } from "../../_lib/auth.js";
import { paypalConfig, paypalAccess, paypalCall, paypalMinor, validateOrderUnit, validateCapture, recordProPayment, refundPaymentId } from "../../_lib/pro-paypal.js";

export async function onRequestPost({request,env}) {
  try {
    const environment=new URL(request.url).searchParams.get("environment");
    const config=paypalConfig(env,environment),event=await readBody(request,1000000),token=await paypalAccess(config);
    if(!event.id||!event.event_type)return json({error:"Invalid event"},400);
    const verified=await paypalCall(config,token,"/v1/notifications/verify-webhook-signature",{method:"POST",body:{
      auth_algo:request.headers.get("paypal-auth-algo"),cert_url:request.headers.get("paypal-cert-url"),
      transmission_id:request.headers.get("paypal-transmission-id"),transmission_sig:request.headers.get("paypal-transmission-sig"),
      transmission_time:request.headers.get("paypal-transmission-time"),webhook_id:config.webhook,webhook_event:event}});
    if(verified.verification_status!=="SUCCESS")return json({error:"Invalid signature"},400);
    if(await env.DB.prepare("SELECT id FROM pro_webhook_events WHERE id=?").bind(event.id).first())return json({received:true});
    const resource=event.resource||{},type=event.event_type,stamp=new Date().toISOString();
    if(type==="PAYMENT.CAPTURE.COMPLETED") {
      const provider=resource.supplementary_data?.related_ids?.order_id;
      const order=await env.DB.prepare("SELECT o.*,p.duration_days FROM pro_orders o JOIN pro_products p ON p.id=o.product_id WHERE o.provider_id=? AND o.environment=?")
        .bind(provider||"",environment).first();
      if(!order)return json({error:"Unknown order"},404);
      const details=await paypalCall(config,token,"/v2/checkout/orders/"+encodeURIComponent(provider));
      const unit=details.purchase_units?.[0],capture=unit?.payments?.captures?.find(x=>x.id===resource.id);
      if(!validateOrderUnit(unit,order,config.merchant)||!validateCapture(capture,order))return json({error:"Payment mismatch"},409);
      const breakdown=capture.seller_receivable_breakdown;
      await recordProPayment(env.DB,order,{id:capture.id,amount:order.amount_minor,
        fee:paypalMinor(breakdown?.paypal_fee?.value),net:paypalMinor(breakdown?.net_amount?.value),
        eventId:event.id,eventType:type,endsAt:new Date(Date.now()+order.duration_days*86400000).toISOString()});
      if(environment==="live")await queueProNotice(env,{accountId:order.account_id,type:"payment",key:resource.id}).catch(()=>console.error("pro_notice_queue_failed"));
      return json({received:true});
    }
    if(type==="PAYMENT.SALE.COMPLETED") {
      const subscription=resource.billing_agreement_id;
      const order=await env.DB.prepare("SELECT o.*,p.paypal_plan_id,p.interval_unit FROM pro_orders o JOIN pro_products p ON p.id=o.product_id WHERE o.provider_id=? AND o.environment=?")
        .bind(subscription||"",environment).first();
      if(!order)return json({error:"Unknown subscription"},404);
      const details=await paypalCall(config,token,"/v1/billing/subscriptions/"+encodeURIComponent(subscription));
      const end=details.billing_info?.next_billing_time;
      const when=Date.parse(resource.create_time||event.create_time);
      if(details.custom_id!==order.id||details.plan_id!==order.paypal_plan_id||details.status!=="ACTIVE"||
        !Number.isFinite(when)||!end||resource.amount?.currency!=="EUR"||paypalMinor(resource.amount?.total)!==order.amount_minor)
        return json({error:"Subscription mismatch"},409);
      const dates=new URLSearchParams({start_time:new Date(when-86400000).toISOString(),end_time:new Date(when+86400000).toISOString()});
      const transactions=await paypalCall(config,token,"/v1/billing/subscriptions/"+encodeURIComponent(subscription)+"/transactions?"+dates);
      const payment=transactions.transactions?.find(x=>x.id===resource.id&&x.status==="COMPLETED");
      if(!payment||payment.amount_with_breakdown?.gross_amount?.currency_code!=="EUR"||
        paypalMinor(payment.amount_with_breakdown?.gross_amount?.value)!==order.amount_minor)return json({error:"Transaction mismatch"},409);
      await recordProPayment(env.DB,order,{id:resource.id,amount:order.amount_minor,
        fee:paypalMinor(payment.amount_with_breakdown?.fee_amount?.value),net:paypalMinor(payment.amount_with_breakdown?.net_amount?.value),
        eventId:event.id,eventType:type,endsAt:end});
      if(environment==="live")await queueProNotice(env,{accountId:order.account_id,type:"payment",key:resource.id}).catch(()=>console.error("pro_notice_queue_failed"));
      return json({received:true});
    }
    if(["PAYMENT.CAPTURE.REFUNDED","PAYMENT.SALE.REFUNDED","PAYMENT.CAPTURE.REVERSED","CUSTOMER.DISPUTE.CREATED"].includes(type)) {
      const capture=refundPaymentId(type,resource);
      const transaction=await env.DB.prepare("SELECT t.order_id,t.gross_minor,t.currency,o.account_id FROM pro_transactions t JOIN pro_orders o ON o.id=t.order_id WHERE t.provider_id=? AND o.environment=? AND t.status='paid'")
        .bind(capture||"",environment).first();
      if(!transaction)return json({error:"Transaction requires reconciliation"},409);
      const changes=[
        env.DB.prepare("UPDATE pro_entitlements SET status='suspended' WHERE order_id=?").bind(transaction.order_id),
        env.DB.prepare("UPDATE pro_orders SET status='review',updated_at=? WHERE id=?").bind(stamp,transaction.order_id)];
      if(["PAYMENT.CAPTURE.REFUNDED","PAYMENT.SALE.REFUNDED"].includes(type)) {
        const amount=paypalMinor(resource.amount?.value||resource.amount?.total),currency=resource.amount?.currency_code||resource.amount?.currency;
        if(resource.id&&amount>0&&amount<=transaction.gross_minor&&currency===transaction.currency)
          changes.push(env.DB.prepare("INSERT OR IGNORE INTO pro_transactions(id,order_id,provider_id,event_type,gross_minor,currency,status,created_at) VALUES(?,?,?,?,?,?,'refunded',?)")
            .bind(crypto.randomUUID(),transaction.order_id,resource.id,"refund:"+capture,amount,currency,stamp));
      }
      changes.push(env.DB.prepare("INSERT OR IGNORE INTO pro_webhook_events(id,event_type,processed_at) VALUES(?,?,?)").bind(event.id,type,stamp));
      await env.DB.batch(changes);
      if(environment==="live"&&type!=="CUSTOMER.DISPUTE.CREATED")await queueProNotice(env,{accountId:transaction.account_id,type:"refund",key:resource.id||event.id}).catch(()=>console.error("pro_notice_queue_failed"));
      return json({received:true});
    }
    if(["BILLING.SUBSCRIPTION.CANCELLED","BILLING.SUBSCRIPTION.SUSPENDED","BILLING.SUBSCRIPTION.EXPIRED","BILLING.SUBSCRIPTION.PAYMENT.FAILED"].includes(type)) {
      const order=await env.DB.prepare("SELECT id,account_id FROM pro_orders WHERE provider_id=? AND environment=?").bind(resource.id||"",environment).first();
      if(!order)return json({error:"Unknown subscription"},404);
      const current=await paypalCall(config,token,"/v1/billing/subscriptions/"+encodeURIComponent(resource.id));
      if(type==="BILLING.SUBSCRIPTION.CANCELLED"&&current.status==="CANCELLED")
        await env.DB.prepare("UPDATE pro_orders SET status='cancelled',updated_at=? WHERE id=?").bind(stamp,order.id).run();
      else if(["SUSPENDED","EXPIRED"].includes(current.status))
        await env.DB.prepare("UPDATE pro_entitlements SET status='suspended' WHERE order_id=?").bind(order.id).run();
      if(environment==="live")await queueProNotice(env,{accountId:order.account_id,type:type==="BILLING.SUBSCRIPTION.PAYMENT.FAILED"?"failed":type==="BILLING.SUBSCRIPTION.CANCELLED"?"cancel":"expiry",key:event.id}).catch(()=>console.error("pro_notice_queue_failed"));
    }
    await env.DB.prepare("INSERT OR IGNORE INTO pro_webhook_events(id,event_type,processed_at) VALUES(?,?,?)").bind(event.id,type,stamp).run();
    return json({received:true});
  } catch {console.error("pro_paypal_webhook_failed");return json({error:"Webhook unavailable"},503);}
}
