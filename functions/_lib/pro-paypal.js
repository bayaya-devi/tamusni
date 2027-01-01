export function paypalMinor(value) {
  const match=String(value||"").match(/^(\d{1,9})(?:\.(\d{1,2}))?$/);
  return match?Number(match[1])*100+Number((match[2]||"").padEnd(2,"0")):null;
}
export function paypalConfig(env,environment) {
  if(!["sandbox","live"].includes(environment))throw new Error("PAYPAL_ENV");
  if(environment==="live"&&env.PRO_LIVE_APPROVED!=="true")throw new Error("LIVE_DISABLED");
  const prefix="PRO_PAYPAL_"+environment.toUpperCase()+"_";
  const config={base:environment==="live"?"https://api-m.paypal.com":"https://api-m.sandbox.paypal.com",
    client:env[prefix+"CLIENT_ID"],secret:env[prefix+"CLIENT_SECRET"],
    merchant:env[prefix+"MERCHANT_ID"],webhook:env[prefix+"WEBHOOK_ID"]};
  if(!config.client||!config.secret||!config.merchant||!config.webhook)throw new Error("PAYPAL_NOT_CONFIGURED");
  return config;
}
export async function paypalAccess(config) {
  const response=await fetch(config.base+"/v1/oauth2/token",{method:"POST",
    headers:{Authorization:"Basic "+btoa(config.client+":"+config.secret),"Content-Type":"application/x-www-form-urlencoded"},
    body:"grant_type=client_credentials",signal:AbortSignal.timeout(20000)});
  if(!response.ok)throw new Error("PAYPAL_AUTH");
  return (await response.json()).access_token;
}
export async function paypalCall(config,token,path,{method="GET",body,key}={}) {
  const headers={Authorization:"Bearer "+token,"Content-Type":"application/json"};
  if(key)headers["PayPal-Request-Id"]=key;
  const response=await fetch(config.base+path,{method,headers,...(body?{body:JSON.stringify(body)}:{}),signal:AbortSignal.timeout(25000)});
  const data=await response.json().catch(()=>({}));
  if(!response.ok)throw new Error("PAYPAL_REQUEST_"+response.status);
  return data;
}
export function validateOrderUnit(unit,order,merchant) {
  return Boolean(unit&&unit.custom_id===order.id&&unit.payee?.merchant_id===merchant&&
    unit.amount?.currency_code===order.currency&&paypalMinor(unit.amount?.value)===Number(order.amount_minor));
}
export function validateCapture(capture,order) {
  return Boolean(capture?.id&&capture.status==="COMPLETED"&&capture.amount?.currency_code===order.currency&&
    paypalMinor(capture.amount?.value)===Number(order.amount_minor));
}
export async function recordProPayment(db,order,{id,amount,fee=null,net=null,endsAt,eventId,eventType}) {
  const now=new Date().toISOString();
  if(!id||!eventId||!Number.isSafeInteger(amount)||amount!==Number(order.amount_minor)||!endsAt||Date.parse(endsAt)<=Date.now())throw new Error("PAYMENT_INVALID");
  // A provider transaction can grant rights once. Late events cannot revive a reviewed order.
  const transactionId=crypto.randomUUID();
  await db.batch([
    db.prepare(`INSERT OR IGNORE INTO pro_transactions(id,order_id,provider_id,event_type,gross_minor,fee_minor,net_minor,currency,status,created_at)
      SELECT ?,id,?,?,?,?,?,currency,'paid',? FROM pro_orders WHERE id=? AND status IN ('created','pending','paid')`)
      .bind(transactionId,id,eventType,amount,fee,net,now,order.id),
    db.prepare("UPDATE pro_orders SET status='paid',updated_at=? WHERE id=? AND status IN ('created','pending','paid') AND EXISTS(SELECT 1 FROM pro_transactions WHERE id=? AND order_id=?)")
      .bind(now,order.id,transactionId,order.id),
    db.prepare(`INSERT OR IGNORE INTO pro_entitlements(id,order_id,account_id,organization_id,service,seats,starts_at,ends_at,status)
      SELECT ?,o.id,o.account_id,o.organization_id,p.service,p.seats,?,?, 'active' FROM pro_orders o JOIN pro_products p ON p.id=o.product_id
      WHERE o.id=? AND o.status='paid' AND EXISTS(SELECT 1 FROM pro_transactions WHERE id=? AND order_id=?)`)
      .bind(crypto.randomUUID(),now,endsAt,order.id,transactionId,order.id),
    db.prepare("UPDATE pro_entitlements SET ends_at=CASE WHEN ends_at<? THEN ? ELSE ends_at END WHERE order_id=? AND status='active' AND EXISTS(SELECT 1 FROM pro_transactions WHERE id=? AND order_id=?)")
      .bind(endsAt,endsAt,order.id,transactionId,order.id),
    db.prepare("INSERT OR IGNORE INTO pro_documents(id,order_id,reference,issued_at) SELECT ?,id,?,? FROM pro_orders WHERE id=? AND status='paid'")
      .bind(crypto.randomUUID(),"PRO-"+order.id,now,order.id),
    db.prepare("INSERT OR IGNORE INTO pro_webhook_events(id,event_type,processed_at) SELECT ?,?,? WHERE EXISTS(SELECT 1 FROM pro_transactions WHERE provider_id=? AND order_id=?)")
      .bind(eventId,eventType,now,id,order.id)
  ]);
}
