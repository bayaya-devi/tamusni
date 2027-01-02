import { hashPassword, verifyPassword, hashToken, json, readBody } from "../../../_lib/auth.js";
import { consumeRateLimit, rateLimitResponse, verifyTurnstile } from "../../../_lib/account-security.js";
import { emailProvider } from "../../../_lib/email.js";
import { encryptMfaSecret, decryptMfaSecret, generateMfaSecret, verifyTotp } from "../../../_lib/mfa.js";
import { proSameOrigin, proLocale, proSession, proCreateSession, proCookie, proChallenge, proConsume, proAudit, publicProAccount } from "../../../_lib/pro-auth.js";
import { sendProLink, queueProNotice } from "../../../_lib/pro-mail.js";
import { validEmail } from "../../../_lib/auth.js";

const ok=()=>json({ok:true});
const invalid=()=>json({error:"Opération impossible ou lien expiré."},400);
const passwordOk=p=>typeof p==="string"&&p.length>=12&&p.length<=128;
export async function onRequestGet(context) {
  if(context.params.action!=="session")return json({error:"Not found"},404);
  return json({account:publicProAccount(await proSession(context)),turnstileSiteKey:context.env.TURNSTILE_SITE_KEY||""});
}
export async function onRequestPost(context) {
  if(!proSameOrigin(context.request))return json({error:"Origine refusée."},403);
  const {env}=context, action=context.params.action;
  if(!env.SESSION_SECRET)return json({error:"Service indisponible."},503);
  try {
    const b=await readBody(context.request);
    const email=String(b.email||"").trim().toLowerCase(), locale=proLocale(b.locale);
    const limit=await consumeRateLimit(context,"pro_"+action,email||"session");
    if(!limit.allowed)return rateLimitResponse(limit);
    if(action==="register"||action==="resend"||action==="forgot") {
      const captcha=await verifyTurnstile(context,b.turnstileToken);
      if(!captcha.success)return json({error:"Vérification antirobot requise."},400);
      if(!validEmail(email)||email.length>254)return invalid();
      if(!emailProvider(env))return json({error:"Messagerie indisponible."},503);
      let account=await env.DB.prepare("SELECT * FROM pro_accounts WHERE email=?").bind(email).first();
      if(action==="register") {
        const name=String(b.name||"").trim().slice(0,120);
        if(name.length<2||!passwordOk(b.password)||!["individual","company","education","institution","advertiser"].includes(b.profileType)||b.termsAccepted!==true)return invalid();
        if(!account) {
          const id=crypto.randomUUID(),now=new Date().toISOString();
          await env.DB.prepare("INSERT OR IGNORE INTO pro_accounts(id,email,name,password_hash,locale,profile_type,created_at,updated_at) VALUES(?,?,?,?,?,?,?,?)")
            .bind(id,email,name,await hashPassword(b.password),locale,b.profileType,now,now).run();
          account=await env.DB.prepare("SELECT * FROM pro_accounts WHERE id=?").bind(id).first();
        } else account=null;
      }
      const purpose=action==="forgot"?"reset":"verify";
      if(account && (purpose==="reset"?account.verified_at:!account.verified_at)) {
        const recent=await env.DB.prepare("SELECT created_at FROM pro_challenges WHERE account_id=? AND purpose=? ORDER BY created_at DESC LIMIT 1").bind(account.id,purpose).first();
        if(!recent||Date.now()-Date.parse(recent.created_at)>60000) {
          const token=await proChallenge(env.DB,account.id,purpose);
          try {await sendProLink(env,{to:email,locale:account.locale,purpose,token});}
          catch {return json({error:"Envoi indisponible. Réessayez plus tard."},503);}
        }
      }
      return json({ok:true,message:"Si l’adresse est éligible, un e-mail sera envoyé."},202);
    }
    if(action==="verify"||action==="reset"||action==="change-confirm") {
      const purpose=action==="change-confirm"?"change":action;
      if((action==="reset"||action==="verify")&&!passwordOk(b.password))return invalid();
      if(action==="verify"){
        if(!/^[a-f0-9]{64}$/.test(String(b.token||"")))return invalid();
        const pending=await env.DB.prepare("SELECT 1 FROM pro_challenges WHERE token_hash=? AND purpose='verify' AND used_at IS NULL AND expires_at>?")
          .bind(await hashToken(b.token),new Date().toISOString()).first();
        if(!pending)return invalid();
      }
      // The mailbox owner chooses the final password. A registration made by
      // somebody else must not retain that person's password after verification.
      const verifiedPassword=action==="verify"?await hashPassword(b.password):null;
      const challenge=await proConsume(env.DB,b.token,purpose);
      if(!challenge)return invalid();
      const now=new Date().toISOString();
      if(action==="verify")await env.DB.prepare("UPDATE pro_accounts SET verified_at=?,password_hash=?,session_version=session_version+1,updated_at=? WHERE id=? AND verified_at IS NULL").bind(now,verifiedPassword,now,challenge.account_id).run();
      else if(action==="reset")await env.DB.batch([
        env.DB.prepare("UPDATE pro_accounts SET password_hash=?,session_version=session_version+1,updated_at=? WHERE id=?").bind(await hashPassword(b.password),now,challenge.account_id),
        env.DB.prepare("DELETE FROM pro_sessions WHERE account_id=?").bind(challenge.account_id)]);
      else {
        if(!validEmail(challenge.payload)||await env.DB.prepare("SELECT id FROM pro_accounts WHERE email=?").bind(challenge.payload).first())return invalid();
        await env.DB.batch([
          env.DB.prepare("UPDATE pro_accounts SET email=?,session_version=session_version+1,updated_at=? WHERE id=?").bind(challenge.payload,now,challenge.account_id),
          env.DB.prepare("DELETE FROM pro_sessions WHERE account_id=?").bind(challenge.account_id)]);
      }
      if(action==="verify")await queueProNotice(env,{accountId:challenge.account_id,type:"welcome",key:challenge.account_id}).catch(()=>console.error("pro_notice_queue_failed"));
      await proAudit(env.DB,challenge.account_id,action);
      return ok();
    }
    if(action==="login") {
      const a=await env.DB.prepare("SELECT * FROM pro_accounts WHERE email=? AND verified_at IS NOT NULL").bind(email).first();
      if(!a||!await verifyPassword(String(b.password||""),a.password_hash))return json({error:"Identifiants invalides."},401);
      if(a.mfa_secret&&!await verifyTotp(await decryptMfaSecret(a.mfa_secret,env.SESSION_SECRET),b.code))return json({error:"Code multifacteur requis ou invalide.",mfaRequired:true},401);
      await proAudit(env.DB,a.id,"login");
      return json({ok:true},200,{"Set-Cookie":await proCreateSession(env.DB,a,Boolean(a.mfa_secret))});
    }
    const session=await proSession(context);
    if(!session)return json({error:"Connexion Pro requise."},401);
    if(action==="logout"||action==="logout-all") {
      if(action==="logout-all")await env.DB.batch([
        env.DB.prepare("UPDATE pro_accounts SET session_version=session_version+1 WHERE id=?").bind(session.id),
        env.DB.prepare("DELETE FROM pro_sessions WHERE account_id=?").bind(session.id)]);
      else await env.DB.prepare("DELETE FROM pro_sessions WHERE token_hash=?").bind(session.token_hash).run();
      return json({ok:true},200,{"Set-Cookie":proCookie("",0)});
    }
    const account=await env.DB.prepare("SELECT * FROM pro_accounts WHERE id=?").bind(session.id).first();
    if(!await verifyPassword(String(b.password||""),account.password_hash))return json({error:"Confirmation requise."},403);
    if(action==="mfa-start") {
      if(account.mfa_secret)return json({error:"Double authentification déjà active."},409);
      const secret=generateMfaSecret(), encrypted=await encryptMfaSecret(secret,env.SESSION_SECRET);
      const token=await proChallenge(env.DB,session.id,"mfa",encrypted,600);
      return json({secret,token});
    }
    if(action==="mfa-confirm") {
      const row=await env.DB.prepare("SELECT payload FROM pro_challenges WHERE token_hash=? AND account_id=? AND purpose='mfa' AND used_at IS NULL AND expires_at>?")
        .bind(await hashToken(String(b.token||"")),session.id,new Date().toISOString()).first();
      if(!row||!await verifyTotp(await decryptMfaSecret(row.payload,env.SESSION_SECRET),b.code))return invalid();
      const consumed=await proConsume(env.DB,b.token,"mfa");
      if(!consumed||consumed.account_id!==session.id)return invalid();
      await env.DB.batch([
        env.DB.prepare("UPDATE pro_accounts SET mfa_secret=?,session_version=session_version+1,updated_at=? WHERE id=? AND mfa_secret IS NULL").bind(row.payload,new Date().toISOString(),session.id),
        env.DB.prepare("DELETE FROM pro_sessions WHERE account_id=?").bind(session.id)]);
      account.session_version++;
      await proAudit(env.DB,session.id,"mfa_enabled");
      return json({ok:true},200,{"Set-Cookie":await proCreateSession(env.DB,account,true)});
    }
    if(action==="change-email") {
      if(!validEmail(email)||email.length>254||account.mfa_secret&&!session.mfa)return invalid();
      if(await env.DB.prepare("SELECT id FROM pro_accounts WHERE email=?").bind(email).first())return invalid();
      const token=await proChallenge(env.DB,session.id,"change",email);
      await sendProLink(env,{to:email,locale:account.locale,purpose:"change",token});return ok();
    }
    return json({error:"Action inconnue."},404);
  } catch {
    console.error("pro_auth_failed",action);
    return json({error:"Service momentanément indisponible."},503);
  }
}
