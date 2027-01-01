import { emailLayout, escapeHtml, sendEmail } from "./email.js";
import { encryptMfaSecret, decryptMfaSecret } from "./mfa.js";
import { proLocale, proOrigin } from "./pro-auth.js";

const labels={
 fr:{verify:"Confirmez votre compte TAMUSNI Pro",reset:"Réinitialisez votre mot de passe",invite:"Invitation à TAMUSNI Pro",change:"Confirmez votre nouvelle adresse",welcome:"Bienvenue sur TAMUSNI Pro",open:"Ouvrir TAMUSNI Pro",note:"Ce lien est personnel et expire rapidement."},
 ar:{verify:"تأكيد حساب تاموسني برو",reset:"إعادة تعيين كلمة المرور",invite:"دعوة إلى تاموسني برو",change:"تأكيد بريدك الإلكتروني الجديد",welcome:"مرحباً بك في تاموسني برو",open:"فتح تاموسني برو",note:"هذا الرابط شخصي وتنتهي صلاحيته قريباً."},
 en:{verify:"Confirm your TAMUSNI Pro account",reset:"Reset your password",invite:"TAMUSNI Pro invitation",change:"Confirm your new email",welcome:"Welcome to TAMUSNI Pro",open:"Open TAMUSNI Pro",note:"This link is personal and expires shortly."},
 es:{verify:"Confirma tu cuenta TAMUSNI Pro",reset:"Restablece tu contraseña",invite:"Invitación a TAMUSNI Pro",change:"Confirma tu nuevo correo",welcome:"Te damos la bienvenida a TAMUSNI Pro",open:"Abrir TAMUSNI Pro",note:"Este enlace es personal y caduca pronto."},
 pt:{verify:"Confirme a sua conta TAMUSNI Pro",reset:"Reponha a sua palavra-passe",invite:"Convite para TAMUSNI Pro",change:"Confirme o novo e-mail",welcome:"Bem-vindo ao TAMUSNI Pro",open:"Abrir TAMUSNI Pro",note:"Esta ligação é pessoal e expira em breve."}
};
async function deliverProLink(env,{to,locale,purpose,token,receiptPayment}) {
  const lang=proLocale(locale), t=labels[lang];
  const isNotice=noticeTypes.includes(purpose);
  const url=proOrigin(env)+"/"+lang+"/pro/"+(purpose==="payment"&&receiptPayment?"?receipt="+encodeURIComponent(receiptPayment):isNotice?"":"?purpose="+encodeURIComponent(purpose)+"&token="+encodeURIComponent(token));
  const subject=isNotice?notices[lang][noticeTypes.indexOf(purpose)]:(t[purpose]||t.welcome);
  const html=emailLayout(subject,`<div dir="${lang==="ar"?"rtl":"ltr"}"><p>${escapeHtml(isNotice?subject:t.note)}</p><p><a href="${escapeHtml(url)}">${escapeHtml(t.open)}</a></p></div>`,{locale:lang,direction:lang==="ar"?"rtl":"ltr"});
  return sendEmail(env,{to,subject,html,text:subject+"\n"+url});
}

// Encrypted outbox. A lease prevents concurrent cron executions sending the same message.
export async function sendProLink(env,payload) {
  if(!env.SESSION_SECRET)throw new Error("MAIL_KEY_MISSING");
  const id=crypto.randomUUID(),now=new Date().toISOString();
  const expires=new Date(Date.now()+(payload.purpose==="invite"?7*86400000:30*60000)).toISOString();
  const encrypted=await encryptMfaSecret(JSON.stringify(payload),env.SESSION_SECRET);
  await env.DB.prepare("INSERT INTO pro_mail_outbox(id,template,payload_json,next_at,created_at,expires_at) VALUES(?,?,?,?,?,?)")
    .bind(id,payload.purpose,encrypted,now,now,expires).run();
  const result=await deliverOutboxItem(env,id);
  if(result==="failed")throw new Error("MAIL_PENDING");
}
async function deliverOutboxItem(env,id) {
  const now=new Date().toISOString(),lease=new Date(Date.now()+120000).toISOString();
  const row=await env.DB.prepare("UPDATE pro_mail_outbox SET lease_until=?,attempts=attempts+1 WHERE id=? AND status='pending' AND next_at<=? AND expires_at>? AND (lease_until IS NULL OR lease_until<?) RETURNING *")
    .bind(lease,id,now,now,now).first();
  if(!row)return "skipped";
  try {
    await deliverProLink(env,JSON.parse(await decryptMfaSecret(row.payload_json,env.SESSION_SECRET)));
    await env.DB.prepare("UPDATE pro_mail_outbox SET status='sent',sent_at=?,payload_json='{}',lease_until=NULL WHERE id=?").bind(new Date().toISOString(),id).run();
    return "sent";
  } catch {
    const exhausted=row.attempts>=6;
    await env.DB.prepare("UPDATE pro_mail_outbox SET status=?,next_at=?,lease_until=NULL WHERE id=?")
      .bind(exhausted?"failed":"pending",new Date(Date.now()+Math.min(3600000,60000*2**row.attempts)).toISOString(),id).run();
    return "failed";
  }
}
export async function drainProMail(env) {
  const now=new Date().toISOString();
  await env.DB.prepare("UPDATE pro_mail_outbox SET status='expired',payload_json='{}',lease_until=NULL WHERE status='pending' AND expires_at<=?").bind(now).run();
  const rows=(await env.DB.prepare("SELECT id FROM pro_mail_outbox WHERE status='pending' AND next_at<=? AND (lease_until IS NULL OR lease_until<?) ORDER BY created_at LIMIT 25").bind(now,now).all()).results;
  const results=[];for(const row of rows)results.push(await deliverOutboxItem(env,row.id));
  return {processed:results.length,failed:results.filter(x=>x==="failed").length};
}
import { hashToken } from "./auth.js";
const notices={
 fr:["Bienvenue sur TAMUSNI Pro","Demande reçue","Devis disponible","Paiement confirmé","Abonnement résilié","Rapport disponible","Campagne confirmée","Remboursement","Échec de paiement","Expiration de licence","Renouvellement prochain","Connexion inhabituelle"],
 en:["Welcome to TAMUSNI Pro","Request received","Quote available","Payment confirmed","Subscription cancelled","Report available","Campaign confirmed","Refund","Payment failed","Licence expiry","Renewal reminder","Unusual sign-in"],
 ar:["مرحباً بك في تاموسني برو","تم استلام الطلب","عرض السعر متاح","تم تأكيد الدفع","تم إلغاء الاشتراك","التقرير متاح","تم تأكيد الحملة","استرداد المبلغ","فشل الدفع","انتهاء الترخيص","تذكير بالتجديد","تسجيل دخول غير معتاد"],
 es:["Bienvenido a TAMUSNI Pro","Solicitud recibida","Presupuesto disponible","Pago confirmado","Suscripción cancelada","Informe disponible","Campaña confirmada","Reembolso","Pago fallido","Licencia caducada","Recordatorio de renovación","Acceso inusual"],
 pt:["Bem-vindo ao TAMUSNI Pro","Pedido recebido","Orçamento disponível","Pagamento confirmado","Subscrição cancelada","Relatório disponível","Campanha confirmada","Reembolso","Falha no pagamento","Licença expirada","Lembrete de renovação","Acesso invulgar"]
};
const noticeTypes=["welcome","request","quote","payment","cancel","report","campaign","refund","failed","expiry","renewal","unusual"];
export async function queueProNotice(env,{accountId,type,key}) {
 if(!env.SESSION_SECRET||!noticeTypes.includes(type)||!key)return;
 const account=await env.DB.prepare("SELECT email,locale FROM pro_accounts WHERE id=? AND verified_at IS NOT NULL").bind(accountId).first();
 if(!account)return;
 const payload=await encryptMfaSecret(JSON.stringify({to:account.email,locale:account.locale,purpose:type,...(type==="payment"?{receiptPayment:key}:{})}),env.SESSION_SECRET);
 const now=new Date().toISOString();
 await env.DB.prepare("INSERT OR IGNORE INTO pro_mail_outbox(id,template,payload_json,next_at,created_at,expires_at) VALUES(?,?,?,?,?,?)")
  .bind("notice:"+await hashToken(type+":"+key),type,payload,now,now,new Date(Date.now()+7*86400000).toISOString()).run();
}
