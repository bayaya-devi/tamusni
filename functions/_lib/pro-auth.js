import { hashToken, json, sameOrigin } from "./auth.js";

export const PRO_LOCALES=["fr","ar","en","es","pt"];
export const proLocale=value=>PRO_LOCALES.includes(value)?value:"fr";
export const proRandom=()=>[...crypto.getRandomValues(new Uint8Array(32))].map(v=>v.toString(16).padStart(2,"0")).join("");
export const proOrigin=env=>(env.PUBLIC_SITE_URL||"https://tamusni.science").replace(/\/$/,"");
export function proSameOrigin(request) {
  return Boolean(request.headers.get("Origin")) && sameOrigin(request);
}
export function proCookie(token, maxAge=43200) {
  return "__Host-tamusni_pro="+token+"; Path=/; Secure; HttpOnly; SameSite=Lax; Max-Age="+maxAge;
}
export async function proSession(context) {
  const raw=(context.request.headers.get("cookie")||"").split(/;\s*/).find(x=>x.startsWith("__Host-tamusni_pro="))?.slice(19);
  if (!raw || !/^[a-f0-9]{64}$/.test(raw)) return null;
  return context.env.DB.prepare(`SELECT a.id,a.email,a.name,a.locale,a.profile_type,a.mfa_secret,
    s.mfa,s.token_hash,EXISTS(SELECT 1 FROM pro_admins p WHERE p.account_id=a.id) AS platform_admin
    FROM pro_sessions s JOIN pro_accounts a ON a.id=s.account_id
    WHERE s.token_hash=? AND s.version=a.session_version AND s.expires_at>? AND a.verified_at IS NOT NULL`)
    .bind(await hashToken(raw),new Date().toISOString()).first();
}
export async function proCreateSession(db,account,mfa=false) {
  const token=proRandom(), now=new Date().toISOString();
  await db.prepare("INSERT INTO pro_sessions(token_hash,account_id,version,mfa,expires_at,created_at) VALUES(?,?,?,?,?,?)")
    .bind(await hashToken(token),account.id,account.session_version,mfa?1:0,new Date(Date.now()+43200000).toISOString(),now).run();
  return proCookie(token);
}
export function publicProAccount(session) {
  if(!session)return null;
  return {id:session.id,email:session.email,name:session.name,locale:session.locale,profileType:session.profile_type,
    mfaEnabled:Boolean(session.mfa_secret),mfaVerified:Boolean(session.mfa),platformAdmin:Boolean(session.platform_admin&&session.mfa)};
}
export async function proAudit(db,actor,action,target=null) {
  await db.prepare("INSERT INTO pro_audit(id,actor_id,action,target_id,created_at) VALUES(?,?,?,?,?)")
    .bind(crypto.randomUUID(),actor,action,target,new Date().toISOString()).run();
}
export const proError=(message,status=400)=>json({error:message},status);
export async function proOrganizationRole(db,accountId,orgId) {
  return db.prepare("SELECT role FROM pro_members WHERE account_id=? AND organization_id=?").bind(accountId,orgId).first();
}
export async function proCanManage(context,session,orgId) {
  if(!session?.mfa)return false;
  const member=await proOrganizationRole(context.env.DB,session.id,orgId);
  return ["owner","manager"].includes(member?.role);
}
export async function proChallenge(db,accountId,purpose,payload=null,ttl=1800) {
  const token=proRandom(), now=new Date().toISOString();
  await db.prepare("INSERT INTO pro_challenges(token_hash,account_id,purpose,payload,expires_at,created_at) VALUES(?,?,?,?,?,?)")
    .bind(await hashToken(token),accountId,purpose,payload,new Date(Date.now()+ttl*1000).toISOString(),now).run();
  return token;
}
export async function proConsume(db,token,purpose) {
  if(!/^[a-f0-9]{64}$/.test(String(token)))return null;
  const now=new Date().toISOString(), hash=await hashToken(token);
  return db.prepare("UPDATE pro_challenges SET used_at=? WHERE token_hash=? AND purpose=? AND used_at IS NULL AND expires_at>? RETURNING account_id,payload")
    .bind(now,hash,purpose,now).first();
}
export async function proAdFree(context) {
 const s=await proSession(context);
 if(!s)return false;
 const row=await context.env.DB.prepare(`SELECT 1 AS ok FROM pro_entitlements e JOIN pro_orders o ON o.id=e.order_id
 LEFT JOIN pro_seats t ON t.entitlement_id=e.id AND t.account_id=? AND t.revoked_at IS NULL
 LEFT JOIN pro_organizations g ON g.id=e.organization_id
 WHERE o.environment='live' AND e.service IN ('premium','business','campus') AND e.status='active'
 AND (e.ends_at IS NULL OR e.ends_at>?) AND ((e.organization_id IS NULL AND e.account_id=?) OR
 (t.account_id=? AND g.verification='verified')) LIMIT 1`).bind(s.id,new Date().toISOString(),s.id,s.id).first();
 return Boolean(row);
}
export async function proHasService(db,accountId,service) {
 return Boolean(await db.prepare(`SELECT 1 FROM pro_entitlements e JOIN pro_orders o ON o.id=e.order_id
 LEFT JOIN pro_seats t ON t.entitlement_id=e.id AND t.account_id=? AND t.revoked_at IS NULL
 LEFT JOIN pro_organizations g ON g.id=e.organization_id
 WHERE o.environment='live' AND (e.service=? OR (?='premium' AND e.service IN ('business','campus'))) AND e.status='active' AND (e.ends_at IS NULL OR e.ends_at>?)
 AND ((e.organization_id IS NULL AND e.account_id=?) OR (t.account_id=? AND g.verification='verified')) LIMIT 1`)
 .bind(accountId,service,service,new Date().toISOString(),accountId,accountId).first());
}
