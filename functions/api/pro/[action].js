import { proPrices, convertMadMinor } from "../../_lib/pro-fx.js";
import { proPublicUrl, proCampaignEligible, proSponsored } from "../../_lib/pro-campaign.js";
import { requireRecentSession } from "../../_lib/auth.js";
import { proHasService } from "../../_lib/pro-auth.js";
import { watchCriteria, watchEligible } from "../../_lib/pro-watch.js";
import { json, readBody, hashToken, cleanText, validEmail } from "../../_lib/auth.js";
import { proSession, proSameOrigin, proCanManage, proOrganizationRole, proRandom, proLocale, proOrigin, proAudit } from "../../_lib/pro-auth.js";
import { sendProLink, queueProNotice } from "../../_lib/pro-mail.js";
import { paypalConfig, paypalAccess, paypalCall, paypalMinor, validateOrderUnit, validateCapture, recordProPayment, createSandboxPlan } from "../../_lib/pro-paypal.js";
import { proReceiptPdf } from "../../_lib/pro-receipt.js";

const fail=(error,status=400)=>json({error},status);
const services=["premium","business","campus","intelligence","advertising","sponsored"];
const admin=s=>Boolean(s?.platform_admin&&s.mfa);
const id=()=>crypto.randomUUID();
const now=()=>new Date().toISOString();
const uuid=value=>/^[a-f0-9-]{36}$/i.test(String(value||""));
export async function onRequestGet(c) {
  const action=c.params.action,db=c.env.DB;
  if(action==="sponsored-list")return json({items:await proSponsored(db)});
  if(action==="catalog") {
    const products=await db.prepare("SELECT id,service,label,amount_minor,currency,seats,duration_days,interval_unit,environment,reference_price_id,reference_mad_minor FROM pro_products WHERE enabled=1 AND approved_at IS NOT NULL AND environment='live' AND quote_id IS NULL AND reference_price_id IN (SELECT id FROM pro_price_reference WHERE approval='validated')").all();
    let live=false;try{paypalConfig(c.env,"live");live=true;}catch{}
    return json({products:live?products.results:[],live});
  }
  const s=await proSession(c);if(!s)return fail("Connexion Pro requise.",401);
  if(action==="student-status") {
    const own=await db.prepare("SELECT status,expires_at FROM pro_student_eligibility WHERE account_id=?").bind(s.id).first();
    return json({eligibility:own||null});
  }
  if(action==="admin-students") {
    if(!admin(s))return fail("Administration Pro avec MFA requise.",403);
    const rows=await db.prepare("SELECT e.account_id,e.status,e.requested_at,e.expires_at,a.email FROM pro_student_eligibility e JOIN pro_accounts a ON a.id=e.account_id ORDER BY e.updated_at DESC LIMIT 200").all();
    return json({students:rows.results});
  }
  if(action==="receipt") {
    const payment=new URL(c.request.url).searchParams.get("payment")||"";
    if(!/^[A-Za-z0-9-]{5,80}$/.test(payment))return fail("Justificatif introuvable.",404);
    const receipt=await db.prepare(`SELECT t.provider_id,t.gross_minor,t.currency,t.created_at,p.service,d.reference,o.environment
      FROM pro_transactions t JOIN pro_orders o ON o.id=t.order_id JOIN pro_products p ON p.id=o.product_id
      JOIN pro_documents d ON d.order_id=o.id WHERE t.provider_id=? AND o.account_id=? AND t.status='paid'`)
      .bind(payment,s.id).first();
    if(!receipt)return fail("Justificatif introuvable.",404);
    return new Response(proReceiptPdf(receipt),{headers:{"Content-Type":"application/pdf","Content-Disposition":'attachment; filename="TAMUSNI-Pro-receipt.pdf"',"Cache-Control":"private, no-store","X-Content-Type-Options":"nosniff"}});
  }
  if(action==="admin-available") {
    const classic=await requireRecentSession(c);
    return json({available:Boolean(classic?.role==="ADMIN"&&classic.email.toLowerCase()===s.email.toLowerCase()&&s.mfa&&!s.platform_admin)});
  }
  if(action==="campaigns") {
    const org=new URL(c.request.url).searchParams.get("organizationId")||"";
    if(!await proCanManage(c,s,org))return fail("Accès refusé.",403);
    const rows=await db.prepare("SELECT c.*, (SELECT COUNT(*) FROM pro_campaign_events e WHERE e.campaign_id=c.id AND e.kind='impression') impressions,(SELECT COUNT(*) FROM pro_campaign_events e WHERE e.campaign_id=c.id AND e.kind='click') clicks FROM pro_campaigns c WHERE organization_id=?").bind(org).all();
    return json({campaigns:rows.results});
  }
  if(action==="resources") {
    const locale=proLocale(new URL(c.request.url).searchParams.get("locale"));
    const allowed=[];for(const service of ["premium","business","campus","intelligence"])if(await proHasService(db,s.id,service))allowed.push(service);
    const rows=allowed.length?(await db.prepare("SELECT id,service,kind,title,body FROM pro_resources WHERE status='published' AND locale=? AND service IN ("+allowed.map(()=>"?").join(",")+") ORDER BY updated_at DESC LIMIT 100").bind(locale,...allowed).all()).results:[];
    return json({resources:rows});
  }
  if(action==="reports") {
    const org=new URL(c.request.url).searchParams.get("organizationId")||"";
    if(!await proCanManage(c,s,org)||!await watchEligible(db,org))return fail("Accès refusé.",403);
    const reports=await db.prepare("SELECT r.id,r.body,r.created_at FROM pro_reports r JOIN pro_watch_configs w ON w.id=r.config_id WHERE w.organization_id=? ORDER BY r.created_at DESC LIMIT 50").bind(org).all();
    const configs=await db.prepare("SELECT id,criteria_json,frequency,next_at,status FROM pro_watch_configs WHERE organization_id=?").bind(org).all();
    return json({reports:reports.results,configs:configs.results});
  }
  if(action==="members") {
    const org=new URL(c.request.url).searchParams.get("organizationId")||"";
    if(!await proCanManage(c,s,org))return fail("Accès refusé.",403);
    const [members,licenses]=await db.batch([
      db.prepare("SELECT a.id,a.email,a.name,m.role FROM pro_members m JOIN pro_accounts a ON a.id=m.account_id WHERE m.organization_id=?").bind(org),
      db.prepare("SELECT e.id,e.seats,e.status,e.ends_at,t.account_id,t.revoked_at FROM pro_entitlements e LEFT JOIN pro_seats t ON t.entitlement_id=e.id WHERE e.organization_id=?").bind(org)]);
    return json({members:members.results,licenses:licenses.results});
  }
  if(action==="dashboard") {
    const [orgs,orders,rights,requests]=await db.batch([
      db.prepare("SELECT o.*,m.role FROM pro_organizations o JOIN pro_members m ON m.organization_id=o.id WHERE m.account_id=?").bind(s.id),
      db.prepare("SELECT o.id,o.organization_id,o.status,o.amount_minor,o.currency,o.environment,p.label,p.interval_unit,(SELECT t.provider_id FROM pro_transactions t WHERE t.order_id=o.id AND t.status='paid' ORDER BY t.created_at DESC LIMIT 1) AS receipt_payment FROM pro_orders o JOIN pro_products p ON p.id=o.product_id WHERE o.account_id=? ORDER BY o.created_at DESC LIMIT 100").bind(s.id),
      db.prepare("SELECT e.* FROM pro_entitlements e LEFT JOIN pro_seats t ON t.entitlement_id=e.id AND t.account_id=? AND t.revoked_at IS NULL WHERE (e.organization_id IS NULL AND e.account_id=?) OR t.account_id=?").bind(s.id,s.id,s.id),
      db.prepare("SELECT id,organization_id,service,status,quote_minor,quote_mad_minor,quote_seats,quote_duration_days,currency,created_at,(SELECT id FROM pro_products p WHERE p.quote_id=pro_requests.id) AS product_id FROM pro_requests WHERE account_id=? ORDER BY created_at DESC LIMIT 100").bind(s.id)
    ]);
    return json({organizations:orgs.results,orders:orders.results,entitlements:rights.results,requests:requests.results});
  }
  if(action==="admin") {
    if(!admin(s))return fail("Administration Pro avec MFA requise.",403);
    const [organizations,products,orders,transactions,requests,documents,audit,campaigns]=await db.batch([
      db.prepare("SELECT * FROM pro_organizations ORDER BY created_at DESC LIMIT 200"),
      db.prepare("SELECT * FROM pro_products ORDER BY created_at DESC"),
      db.prepare("SELECT id,product_id,organization_id,amount_minor,currency,environment,status,created_at FROM pro_orders ORDER BY created_at DESC LIMIT 200"),
      db.prepare("SELECT * FROM pro_transactions ORDER BY created_at DESC LIMIT 200"),
      db.prepare("SELECT * FROM pro_requests ORDER BY created_at DESC LIMIT 200"),
      db.prepare("SELECT * FROM pro_documents ORDER BY issued_at DESC LIMIT 200"),
      db.prepare("SELECT action,target_id,created_at FROM pro_audit ORDER BY created_at DESC LIMIT 100"),
      db.prepare("SELECT * FROM pro_campaigns ORDER BY created_at DESC LIMIT 200")
    ]);
    return json({organizations:organizations.results,products:products.results,orders:orders.results,transactions:transactions.results,requests:requests.results,documents:documents.results,audit:audit.results,campaigns:campaigns.results});
  }
  return fail("Not found",404);
}
export async function onRequestPost(c) {
  if(!proSameOrigin(c.request))return fail("Origine refusée.",403);
  const s=await proSession(c),db=c.env.DB,action=c.params.action;
  if(!s)return fail("Connexion Pro requise.",401);
  try {
    const b=await readBody(c.request), stamp=now(), org=String(b.organizationId||"");
    if(action==="student-request") {
      await db.prepare(`INSERT INTO pro_student_eligibility(account_id,status,requested_at,updated_at) VALUES(?,'requested',?,?)
        ON CONFLICT(account_id) DO UPDATE SET status='requested',requested_at=excluded.requested_at,updated_at=excluded.updated_at,verified_by=NULL,expires_at=NULL
        WHERE pro_student_eligibility.status='declined' OR (pro_student_eligibility.status='verified' AND pro_student_eligibility.expires_at<=?)`)
        .bind(s.id,stamp,stamp,stamp).run();
      await proAudit(db,s.id,action,s.id);return json({ok:true});
    }
    if(action==="admin-student") {
      if(!admin(s))return fail("Administration Pro avec MFA requise.",403);
      if(!["verified","declined"].includes(b.status)||b.status==="verified"&&(!Number.isFinite(Date.parse(b.expiresAt))||Date.parse(b.expiresAt)<=Date.now()||Date.parse(b.expiresAt)>Date.now()+366*86400000))return fail("Validité invalide.");
      const result=await db.prepare("UPDATE pro_student_eligibility SET status=?,verified_by=?,expires_at=?,updated_at=? WHERE account_id=? AND status='requested'")
       .bind(b.status,s.id,b.status==="verified"?new Date(b.expiresAt).toISOString():null,stamp,String(b.accountId||"")).run();
      if(!result.meta?.changes)return fail("Demande introuvable.",404);
      await proAudit(db,s.id,action,String(b.accountId));return json({ok:true});
    }
    if(action==="campaign") {
      if(!await proCanManage(c,s,org))return fail("Accès refusé.",403);
      const order=await proCampaignEligible(db,String(b.orderId||""),org);
      const title=cleanText(b.title,160),description=String(b.description||"").trim().slice(0,12000),destination=proPublicUrl(b.destinationUrl),image=b.imageUrl?proPublicUrl(b.imageUrl):null;
      const start=Date.parse(b.startsAt),end=Date.parse(b.endsAt);
      if(!order||!["advertising","sponsored"].includes(order.service)||title.length<3||description.length<30||!destination||b.imageUrl&&!image||
        !Number.isFinite(start)||!Number.isFinite(end)||end<=start||end<=Date.now()||order.ends_at&&end>Date.parse(order.ends_at))return fail("Campagne invalide.");
      await db.prepare("INSERT INTO pro_campaigns(id,order_id,organization_id,kind,title,description,destination_url,image_url,starts_at,ends_at,created_at,updated_at) VALUES(?,?,?,?,?,?,?,?,?,?,?,?)")
        .bind(id(),order.id,org,order.service,title,description,destination,image,new Date(start).toISOString(),new Date(end).toISOString(),stamp,stamp).run();
      await proAudit(db,s.id,action,order.id);return json({ok:true});
    }
    if(action==="admin-campaign") {
      if(!admin(s))return fail("Administration Pro avec MFA requise.",403);
      if(!["approved","suspended","rejected"].includes(b.status))return fail("Statut invalide.");
      const campaign=await db.prepare("SELECT * FROM pro_campaigns WHERE id=?").bind(String(b.id||"")).first();
      if(!campaign||b.status==="approved"&&!await proCampaignEligible(db,campaign.order_id,campaign.organization_id))return fail("Campagne non éligible.",409);
      await db.prepare("UPDATE pro_campaigns SET status=?,updated_at=? WHERE id=?").bind(b.status,stamp,campaign.id).run();
      await proAudit(db,s.id,action,campaign.id);return json({ok:true});
    }
    if(action==="admin-link") {
      const classic=await requireRecentSession(c);
      if(!classic||classic.role!=="ADMIN"||classic.email.toLowerCase()!==s.email.toLowerCase()||!s.mfa)return fail("Accès refusé.",403);
      await db.prepare("INSERT OR IGNORE INTO pro_admins(account_id) VALUES(?)").bind(s.id).run();
      await proAudit(db,s.id,action,classic.sub);return json({ok:true});
    }
    if(action==="admin-resource") {
      if(!admin(s))return fail("Administration Pro avec MFA requise.",403);
      if(!["premium","business","campus","intelligence"].includes(b.service)||!["dossier","analysis","comparison","library","worksheet","glossary","quiz","newsletter","alert"].includes(b.kind)||
        !["fr","ar","en","es","pt"].includes(b.resourceLocale)||!["draft","published"].includes(b.status)||!cleanText(b.title,160)||typeof b.body!=="string"||!b.body.trim()||b.body.length>12000)return fail("Ressource invalide.");
      const resourceId=id();
      await db.prepare("INSERT INTO pro_resources(id,service,kind,locale,title,body,status,created_at,updated_at) VALUES(?,?,?,?,?,?,?,?,?)")
       .bind(resourceId,b.service,b.kind,b.resourceLocale,cleanText(b.title,160),b.body.trim(),b.status,stamp,stamp).run();
      await proAudit(db,s.id,action,resourceId);return json({ok:true,id:resourceId});
    }
    if(action==="watch") {
      if(!await proCanManage(c,s,org)||!await watchEligible(db,org))return fail("Accès refusé.",403);
      const criteria=watchCriteria(b.criteria);
      if(!criteria.terms.length||!criteria.languages.length)return fail("Critères invalides.");
      const days={daily:1,weekly:7,monthly:30}[criteria.frequency];
      await db.prepare("INSERT INTO pro_watch_configs(id,organization_id,criteria_json,frequency,next_at,notify_email,status) VALUES(?,?,?,?,?,?,'active')")
        .bind(id(),org,JSON.stringify(criteria),criteria.frequency,new Date(Date.now()+days*86400000).toISOString(),b.notifyEmail===true?1:0).run();
      await proAudit(db,s.id,action,org);return json({ok:true});
    }
    if(action==="watch-pause") {
      if(!await proCanManage(c,s,org))return fail("Accès refusé.",403);
      await db.prepare("UPDATE pro_watch_configs SET status='paused' WHERE id=? AND organization_id=?").bind(String(b.id||""),org).run();
      return json({ok:true});
    }
    if(action==="accept-quote") {
      const q=await db.prepare("SELECT * FROM pro_requests WHERE id=? AND account_id=? AND status='quoted'").bind(String(b.id||""),s.id).first();
      if(!q||!Number.isSafeInteger(q.quote_minor)||q.quote_minor<100||!Number.isSafeInteger(q.quote_seats)||q.quote_seats<1||
        !Number.isSafeInteger(q.quote_duration_days)||q.quote_duration_days<1)return fail("Devis indisponible.",404);
      if(q.organization_id&&!await proCanManage(c,s,q.organization_id))return fail("Accès refusé.",403);
      if(c.env.PRO_LIVE_APPROVED!=="true")return fail("Vente réelle non approuvée.",403);
      if(b.amountMinor!==q.quote_minor||b.seats!==q.quote_seats||b.durationDays!==q.quote_duration_days)return fail("Le devis a changé. Rechargez-le.",409);
      const productId=id();
      const accepted=await db.batch([
        db.prepare("INSERT OR IGNORE INTO pro_products(id,service,label,amount_minor,currency,seats,duration_days,interval_unit,environment,quote_id,enabled,approved_at,created_at,reference_mad_minor,fx_rate_scaled,fx_rate_date) SELECT ?,service,?,quote_minor,'EUR',quote_seats,quote_duration_days,'once','live',id,1,?,?,quote_mad_minor,quote_fx_scaled,quote_fx_date FROM pro_requests WHERE id=? AND status='quoted' AND quote_minor=? AND quote_seats=? AND quote_duration_days=? AND quote_mad_minor IS NOT NULL").bind(productId,"Devis "+q.id,stamp,stamp,q.id,q.quote_minor,q.quote_seats,q.quote_duration_days),
        db.prepare("UPDATE pro_requests SET status='accepted',updated_at=? WHERE id=? AND status='quoted' AND EXISTS(SELECT 1 FROM pro_products WHERE id=?)").bind(stamp,q.id,productId)]);
      if(!accepted[1].meta?.changes)return fail("Le devis a changé. Rechargez-le.",409);
      await proAudit(db,s.id,action,q.id);return json({ok:true});
    }
    if(action==="organization") {
      if(!s.mfa)return fail("Activez la double authentification.",403);
      const name=cleanText(b.name,160),kind=b.kind;
      if(name.length<2||!["company","education","institution","advertiser"].includes(kind))return fail("Informations invalides.");
      const orgId=id();
      await db.batch([
        db.prepare("INSERT INTO pro_organizations(id,name,kind,created_at) VALUES(?,?,?,?)").bind(orgId,name,kind,stamp),
        db.prepare("INSERT INTO pro_members(organization_id,account_id,role) VALUES(?,?,'owner')").bind(orgId,s.id)
      ]);
      await proAudit(db,s.id,"organization_created",orgId);return json({ok:true,id:orgId});
    }
    if(action==="invite") {
      if(!await proCanManage(c,s,org))return fail("Accès refusé.",403);
      const email=String(b.email||"").trim().toLowerCase(),role=b.role;
      if(!validEmail(email)||!["manager","member","student","teacher"].includes(role))return fail("Invitation invalide.");
      const token=proRandom();
      await db.prepare("INSERT INTO pro_invitations(token_hash,organization_id,email,role,expires_at,created_by) VALUES(?,?,?,?,?,?)")
        .bind(await hashToken(token),org,email,role,new Date(Date.now()+7*86400000).toISOString(),s.id).run();
      await sendProLink(c.env,{to:email,locale:proLocale(b.locale),purpose:"invite",token});
      await proAudit(db,s.id,"invitation_created",org);return json({ok:true});
    }
    if(action==="accept-invite") {
      if(!s.mfa)return fail("Double authentification requise.",403);
      const token=String(b.token||"");if(!/^[a-f0-9]{64}$/.test(token))return fail("Invitation invalide.");
      const hash=await hashToken(token);
      const invite=await db.prepare("SELECT * FROM pro_invitations WHERE token_hash=? AND email=? AND accepted_at IS NULL AND expires_at>?").bind(hash,s.email,stamp).first();
      if(!invite)return fail("Invitation expirée.");
      await db.batch([
        db.prepare("INSERT OR IGNORE INTO pro_members(organization_id,account_id,role) SELECT organization_id,?,role FROM pro_invitations WHERE token_hash=? AND accepted_at IS NULL AND expires_at>?").bind(s.id,hash,stamp),
        db.prepare("UPDATE pro_invitations SET accepted_at=? WHERE token_hash=? AND accepted_at IS NULL").bind(stamp,hash)]);
      await proAudit(db,s.id,"invitation_accepted",invite.organization_id);return json({ok:true});
    }
    if(action==="seat"||action==="revoke-seat") {
      if(!await proCanManage(c,s,org))return fail("Accès refusé.",403);
      const entitlement=String(b.entitlementId||""),member=String(b.accountId||"");
      const right=await db.prepare("SELECT * FROM pro_entitlements WHERE id=? AND organization_id=? AND status='active' AND ends_at>?").bind(entitlement,org,stamp).first();
      if(!right||!await proOrganizationRole(db,member,org))return fail("Licence ou membre introuvable.",404);
      if(action==="seat") {
        const result=await db.prepare(`INSERT INTO pro_seats(entitlement_id,account_id,assigned_at,revoked_at)
          SELECT ?,?,?,NULL WHERE (SELECT COUNT(*) FROM pro_seats WHERE entitlement_id=? AND revoked_at IS NULL)<?
          ON CONFLICT(entitlement_id,account_id) DO UPDATE SET revoked_at=NULL,assigned_at=excluded.assigned_at WHERE pro_seats.revoked_at IS NOT NULL`)
          .bind(entitlement,member,stamp,entitlement,right.seats).run();
        if(!result.meta?.changes)return fail("Aucune licence disponible.",409);
      } else await db.prepare("UPDATE pro_seats SET revoked_at=? WHERE entitlement_id=? AND account_id=?").bind(stamp,entitlement,member).run();
      await proAudit(db,s.id,action,entitlement);return json({ok:true});
    }
    if(action==="request") {
      if(!services.includes(b.service)||b.service!=="premium"&&!org||String(b.brief||"").trim().length<30)return fail("Demande invalide.");
      if(org&&!await proCanManage(c,s,org))return fail("Accès refusé.",403);
      const requestId=id();
      await db.prepare("INSERT INTO pro_requests(id,account_id,organization_id,service,brief,created_at,updated_at) VALUES(?,?,?,?,?,?,?)")
        .bind(requestId,s.id,org||null,b.service,cleanText(b.brief,5000),stamp,stamp).run();
      await queueProNotice(c.env,{accountId:s.id,type:"request",key:requestId}).catch(()=>console.error("pro_notice_queue_failed"));
      return json({ok:true,id:requestId});
    }
    if(action==="admin-refund") {
      if(!admin(s))return fail("Administration Pro avec MFA requise.",403);
      const transaction=await db.prepare(`SELECT t.*,o.environment,o.account_id FROM pro_transactions t
        JOIN pro_orders o ON o.id=t.order_id WHERE t.id=? AND t.status='paid'`).bind(String(b.id||"")).first();
      if(!transaction||!["capture","PAYMENT.CAPTURE.COMPLETED","PAYMENT.SALE.COMPLETED"].includes(transaction.event_type))return fail("Paiement introuvable.",404);
      if(transaction.environment==="live"&&c.env.PRO_LIVE_APPROVED!=="true")return fail("Mode réel non approuvé.",403);
      const kind=transaction.event_type==="PAYMENT.SALE.COMPLETED"?"sale":"capture";
      const previous=await db.prepare("SELECT id,gross_minor FROM pro_transactions WHERE order_id=? AND event_type=? AND status='refunded'")
        .bind(transaction.order_id,"refund:"+transaction.provider_id).first();
      if(previous)return previous.gross_minor===transaction.gross_minor?json({ok:true,alreadyRefunded:true}):fail("Remboursement partiel à rapprocher manuellement.",409);
      const config=paypalConfig(c.env,transaction.environment),token=await paypalAccess(config);
      const path=kind==="sale"?"/v1/payments/sale/":"/v2/payments/captures/";
      const payment=await paypalCall(config,token,path+encodeURIComponent(transaction.provider_id));
      const amount=kind==="sale"?payment.amount?.total:payment.amount?.value;
      const currency=kind==="sale"?payment.amount?.currency:payment.amount?.currency_code;
      if(String(payment.status||payment.state).toUpperCase()!=="COMPLETED"||currency!==transaction.currency||paypalMinor(amount)!==transaction.gross_minor)
        return fail("Paiement non vérifiable. Rapprochement manuel requis.",409);
      const key=(await hashToken("pro-refund:"+transaction.provider_id)).slice(0,32);
      const refund=await paypalCall(config,token,path+encodeURIComponent(transaction.provider_id)+"/refund",{method:"POST",key,
        body:kind==="sale"?{amount:{total:(transaction.gross_minor/100).toFixed(2),currency:transaction.currency}}:{}});
      const refundAmount=kind==="sale"?refund.amount?.total:refund.amount?.value;
      const refundCurrency=kind==="sale"?refund.amount?.currency:refund.amount?.currency_code;
      if(!refund.id||String(refund.status||refund.state).toUpperCase()!=="COMPLETED"||refundCurrency!==transaction.currency||paypalMinor(refundAmount)!==transaction.gross_minor)
        return fail("Remboursement en attente de rapprochement.",409);
      await db.batch([
        db.prepare("INSERT OR IGNORE INTO pro_transactions(id,order_id,provider_id,event_type,gross_minor,currency,status,created_at) VALUES(?,?,?,?,?,?,'refunded',?)")
          .bind(id(),transaction.order_id,refund.id,"refund:"+transaction.provider_id,transaction.gross_minor,transaction.currency,stamp),
        db.prepare("UPDATE pro_orders SET status='review',updated_at=? WHERE id=?").bind(stamp,transaction.order_id),
        db.prepare("UPDATE pro_entitlements SET status='suspended' WHERE order_id=?").bind(transaction.order_id)]);
      await proAudit(db,s.id,action,transaction.order_id);
      if(transaction.environment==="live")await queueProNotice(c.env,{accountId:transaction.account_id,type:"refund",key:refund.id}).catch(()=>console.error("pro_notice_queue_failed"));
      return json({ok:true});
    }
    if(action==="admin-sandbox-plan") {
      if(!admin(s))return fail("Administration Pro avec MFA requise.",403);
      const label=cleanText(b.label,120);
      if(!uuid(b.nonce)||label.length<2||!Number.isSafeInteger(b.amountMinor)||b.amountMinor<100||b.amountMinor>10000000||
        !["month","year"].includes(b.interval))return fail("Plan Sandbox invalide.");
      const config=paypalConfig(c.env,"sandbox"),token=await paypalAccess(config);
      const requestId={product:(await hashToken("pro-product:"+b.nonce)).slice(0,32),plan:(await hashToken("pro-plan:"+b.nonce)).slice(0,32)};
      const planId=await createSandboxPlan(config,token,{label,amountMinor:b.amountMinor,interval:b.interval,nonce:b.nonce},requestId);
      await proAudit(db,s.id,action,planId);return json({ok:true,planId});
    }
    if(action==="admin-verify"||action==="admin-product"||action==="admin-quote") {
      if(!admin(s))return fail("Administration Pro avec MFA requise.",403);
      if(action==="admin-verify") {
        if(!["verified","suspended","pending"].includes(b.status))return fail("Statut invalide.");
        await db.prepare("UPDATE pro_organizations SET verification=? WHERE id=?").bind(b.status,org).run();
      } else if(action==="admin-quote") {
        if(!Number.isSafeInteger(b.amountMadMinor)||b.amountMadMinor<100||b.amountMadMinor>100000000||!Number.isSafeInteger(b.seats)||b.seats<1||b.seats>100000||
          !Number.isSafeInteger(b.durationDays)||b.durationDays<1||b.durationDays>3650)return fail("Conditions du devis invalides.");
        const rate=(await proPrices(db,"EUR")).rate;
        if(!rate)return fail("Taux EUR indisponible.",503);
        const amount=convertMadMinor(b.amountMadMinor,rate.rate_scaled);
        if(amount<100)return fail("Montant de facturation insuffisant.");
        const result=await db.prepare("UPDATE pro_requests SET quote_minor=?,quote_mad_minor=?,quote_fx_scaled=?,quote_fx_date=?,quote_seats=?,quote_duration_days=?,status='quoted',updated_at=? WHERE id=? AND status IN ('submitted','quoted')").bind(amount,b.amountMadMinor,rate.rate_scaled,rate.rate_date,b.seats,b.durationDays,stamp,String(b.id||"")).run();
        if(!result.meta?.changes)return fail("Demande indisponible.",409);
      } else {
        let reference=null, rate=null, amount=b.amountMinor;
        if(b.environment==="live") {
          if(!b.referencePriceId)return fail("Tarif MAD validé requis.");
          reference=await db.prepare("SELECT * FROM pro_price_reference WHERE id=? AND approval='validated'").bind(String(b.referencePriceId)).first();
          if(!reference||reference.quote_only||reference.service!==b.service||reference.seats!==b.seats||reference.interval_unit!==b.interval)return fail("Tarif MAD incompatible.");
          rate=(await proPrices(db,"EUR")).rate;
          if(!rate)return fail("Taux EUR indisponible.",503);
          amount=convertMadMinor(reference.amount_mad_minor,rate.rate_scaled);
        }
        if(!services.includes(b.service)||!Number.isSafeInteger(amount)||amount<100||
          !Number.isSafeInteger(b.seats)||b.seats<1||!Number.isSafeInteger(b.durationDays)||b.durationDays<1||
          !["once","month","year"].includes(b.interval)||!["sandbox","live"].includes(b.environment)||!cleanText(b.label,120))return fail("Produit invalide.");
        if(b.environment==="live"&&c.env.PRO_LIVE_APPROVED!=="true")return fail("Vente réelle non approuvée.",403);
        if(b.interval!=="once"&&!/^P-[A-Z0-9]+$/.test(String(b.paypalPlanId||"")))return fail("Plan PayPal requis.");
        await db.prepare("INSERT INTO pro_products(id,service,label,amount_minor,currency,seats,duration_days,interval_unit,environment,paypal_plan_id,enabled,approved_at,created_at,reference_price_id,reference_mad_minor,fx_rate_scaled,fx_rate_date) VALUES(?,?,?,?,'EUR',?,?,?,?,?,?,?,?,?,?,?,?)")
          .bind(id(),b.service,cleanText(b.label,120),amount,b.seats,b.durationDays,b.interval,b.environment,b.paypalPlanId||null,b.approved===true?1:0,b.approved===true?stamp:null,stamp,reference?.id||null,reference?.amount_mad_minor||null,rate?.rate_scaled||null,rate?.rate_date||null).run();
      }
      if(action==="admin-quote") {
        const q=await db.prepare("SELECT account_id FROM pro_requests WHERE id=?").bind(String(b.id||"")).first();
        if(q)await queueProNotice(c.env,{accountId:q.account_id,type:"quote",key:b.id}).catch(()=>console.error("pro_notice_queue_failed"));
      }
      await proAudit(db,s.id,action,org||String(b.id||""));return json({ok:true});
    }
    if(action==="checkout") {
      if(!uuid(b.productId)||!uuid(b.nonce))return fail("Commande invalide.");
      const product=await db.prepare("SELECT * FROM pro_products WHERE id=? AND enabled=1 AND approved_at IS NOT NULL").bind(b.productId).first();
      if(!product||product.environment==="sandbox"&&!admin(s))return fail("Offre indisponible.",404);
      if(product.reference_price_id==="premium-student"&&!await db.prepare("SELECT 1 FROM pro_student_eligibility WHERE account_id=? AND status='verified' AND expires_at>?").bind(s.id,stamp).first())return fail("Éligibilité étudiante à vérifier.",403);
      if(product.environment==="live"&&!product.quote_id) {
        const ref=await db.prepare("SELECT amount_mad_minor FROM pro_price_reference WHERE id=? AND approval='validated'").bind(product.reference_price_id||"").first();
        if(!ref||ref.amount_mad_minor!==product.reference_mad_minor)return fail("Tarif à actualiser.",409);
      }
      if(product.quote_id) {
        const quote=await db.prepare("SELECT account_id,organization_id,status FROM pro_requests WHERE id=?").bind(product.quote_id).first();
        if(!quote||quote.account_id!==s.id||quote.status!=="accepted"||(quote.organization_id||"")!==org)return fail("Accès refusé.",403);
      }
      if(product.service!=="premium"&&!org)return fail("Organisation requise.");
      if(org) {
        if(!await proCanManage(c,s,org))return fail("Accès refusé.",403);
        const organization=await db.prepare("SELECT * FROM pro_organizations WHERE id=? AND verification='verified'").bind(org).first();
        if(!organization||product.service==="campus"&&organization.kind!=="education")return fail("Organisation non vérifiée.",403);
      }
      const config=paypalConfig(c.env,product.environment),token=await paypalAccess(config);
      if(product.interval_unit!=="once") {
        const plan=await paypalCall(config,token,"/v1/billing/plans/"+encodeURIComponent(product.paypal_plan_id));
        const cycle=plan.billing_cycles?.find(x=>x.tenure_type==="REGULAR");
        if(plan.status!=="ACTIVE"||cycle?.frequency?.interval_unit!==product.interval_unit.toUpperCase()||
          Number(cycle?.frequency?.interval_count)!==1||cycle?.pricing_scheme?.fixed_price?.currency_code!=="EUR"||
          paypalMinor(cycle?.pricing_scheme?.fixed_price?.value)!==product.amount_minor)throw new Error("PLAN_MISMATCH");
      }
      const key=s.id+":"+b.nonce;
      await db.prepare("INSERT OR IGNORE INTO pro_orders(id,account_id,organization_id,product_id,amount_minor,currency,environment,request_key,created_at,updated_at) VALUES(?,?,?,?,?,?,?,?,?,?)")
        .bind(id(),s.id,org||null,product.id,product.amount_minor,product.currency,product.environment,key,stamp,stamp).run();
      const order=await db.prepare("SELECT * FROM pro_orders WHERE request_key=?").bind(key).first();
      if(order.product_id!==product.id||order.organization_id!==(org||null))return fail("Clé de commande déjà utilisée.",409);
      const base=proOrigin(c.env)+"/"+proLocale(s.locale)+"/pro/";
      const context={return_url:base+"?return="+order.id,cancel_url:base+"?cancelled=1",user_action:"PAY_NOW"};
      let result;
      if(product.interval_unit==="once") {
        result=await paypalCall(config,token,"/v2/checkout/orders",{method:"POST",key:order.id,body:{intent:"CAPTURE",
          purchase_units:[{custom_id:order.id,amount:{currency_code:order.currency,value:(order.amount_minor/100).toFixed(2)}}],
          payment_source:{paypal:{experience_context:context}}}});
      } else result=await paypalCall(config,token,"/v1/billing/subscriptions",{method:"POST",key:order.id,
        body:{plan_id:product.paypal_plan_id,custom_id:order.id,application_context:context}});
      const approval=result.links?.find(x=>["approve","payer-action"].includes(x.rel))?.href;
      if(!result.id||!approval)return fail("Approbation indisponible.",502);
      const url=new URL(approval);
      if(url.protocol!=="https:"||!["www.paypal.com","www.sandbox.paypal.com"].includes(url.hostname))throw new Error("PAYPAL_URL");
      await db.prepare("UPDATE pro_orders SET provider_id=?,status='pending',updated_at=? WHERE id=? AND (provider_id IS NULL OR provider_id=?) AND status='created'")
        .bind(result.id,stamp,order.id,result.id).run();
      return json({ok:true,approvalUrl:approval});
    }
    if(action==="capture") {
      const order=await db.prepare("SELECT o.*,p.interval_unit,p.duration_days,p.paypal_plan_id FROM pro_orders o JOIN pro_products p ON p.id=o.product_id WHERE o.id=? AND o.account_id=?")
        .bind(String(b.orderId||""),s.id).first();
      if(!order?.provider_id)return fail("Commande introuvable.",404);
      if(order.status==="paid")return json({ok:true});
      if(order.interval_unit!=="once")return json({ok:true,pending:true});
      const config=paypalConfig(c.env,order.environment),token=await paypalAccess(config);
      const path="/v2/checkout/orders/"+encodeURIComponent(order.provider_id);
      const details=await paypalCall(config,token,path);
      if(!validateOrderUnit(details.purchase_units?.[0],order,config.merchant))return fail("Commande non vérifiée.",409);
      let result=details;
      if(details.status==="APPROVED")result=await paypalCall(config,token,path+"/capture",{method:"POST",key:order.id});
      const capture=result.purchase_units?.[0]?.payments?.captures?.[0];
      if(!validateCapture(capture,order))return fail("Paiement non confirmé.",409);
      await recordProPayment(db,order,{id:capture.id,amount:order.amount_minor,eventId:"capture:"+capture.id,eventType:"capture",
        endsAt:new Date(Date.now()+order.duration_days*86400000).toISOString()});
      if(order.environment==="live")await queueProNotice(c.env,{accountId:s.id,type:"payment",key:capture.id}).catch(()=>console.error("pro_notice_queue_failed"));
      return json({ok:true});
    }
    if(action==="cancel") {
      const order=await db.prepare("SELECT o.*,p.interval_unit FROM pro_orders o JOIN pro_products p ON p.id=o.product_id WHERE o.id=? AND o.account_id=?").bind(String(b.orderId||""),s.id).first();
      if(!order?.provider_id||order.interval_unit==="once")return fail("Abonnement introuvable.",404);
      const config=paypalConfig(c.env,order.environment),token=await paypalAccess(config);
      await paypalCall(config,token,"/v1/billing/subscriptions/"+encodeURIComponent(order.provider_id)+"/cancel",{method:"POST",body:{reason:"Annulation demandée par le titulaire"}});
      await db.prepare("UPDATE pro_orders SET status='cancelled',updated_at=? WHERE id=?").bind(stamp,order.id).run();
      await queueProNotice(c.env,{accountId:s.id,type:"cancel",key:order.id}).catch(()=>console.error("pro_notice_queue_failed"));
      await proAudit(db,s.id,"subscription_cancelled",order.id);return json({ok:true});
    }
    return fail("Action inconnue.",404);
  } catch {console.error("pro_commerce_failed",action);return fail("Service momentanément indisponible.",503);}
}
