import { escapeHtml, sendEmail } from "./email.js";
import { encryptMfaSecret, decryptMfaSecret } from "./mfa.js";
import { proLocale, proOrigin } from "./pro-auth.js";

const labels={
 fr:{verify:"Confirmez votre compte TAMUSNI Pro",reset:"Réinitialisez votre mot de passe",invite:"Invitation à TAMUSNI Pro",change:"Confirmez votre nouvelle adresse",welcome:"Bienvenue sur TAMUSNI Pro",open:"Ouvrir TAMUSNI Pro",note:"Ce lien est personnel et expire rapidement."},
 ar:{verify:"تأكيد حساب تاموسني برو",reset:"إعادة تعيين كلمة المرور",invite:"دعوة إلى تاموسني برو",change:"تأكيد بريدك الإلكتروني الجديد",welcome:"مرحباً بك في تاموسني برو",open:"فتح تاموسني برو",note:"هذا الرابط شخصي وتنتهي صلاحيته قريباً."},
 en:{verify:"Confirm your TAMUSNI Pro account",reset:"Reset your password",invite:"TAMUSNI Pro invitation",change:"Confirm your new email",welcome:"Welcome to TAMUSNI Pro",open:"Open TAMUSNI Pro",note:"This link is personal and expires shortly."},
 es:{verify:"Confirma tu cuenta TAMUSNI Pro",reset:"Restablece tu contraseña",invite:"Invitación a TAMUSNI Pro",change:"Confirma tu nuevo correo",welcome:"Te damos la bienvenida a TAMUSNI Pro",open:"Abrir TAMUSNI Pro",note:"Este enlace es personal y caduca pronto."},
 pt:{verify:"Confirme a sua conta TAMUSNI Pro",reset:"Reponha a sua palavra-passe",invite:"Convite para TAMUSNI Pro",change:"Confirme o novo e-mail",welcome:"Bem-vindo ao TAMUSNI Pro",open:"Abrir TAMUSNI Pro",note:"Esta ligação é pessoal e expira em breve."}
};
const guidance={
 fr:["Consultez votre espace sécurisé pour les détails et les actions disponibles.","Si vous n’êtes pas à l’origine de cette demande, ignorez ce message."],
 en:["Visit your secure workspace for details and available actions.","If you did not make this request, ignore this message."],
 ar:["يرجى زيارة مساحتك الآمنة للاطلاع على التفاصيل والإجراءات المتاحة.","إذا لم تطلب ذلك، فتجاهل هذه الرسالة."],
 es:["Consulta tu espacio seguro para ver los detalles y las acciones disponibles.","Si no hiciste esta solicitud, ignora este mensaje."],
 pt:["Consulte a sua área segura para ver os detalhes e as ações disponíveis.","Se não fez este pedido, ignore esta mensagem."]
};
async function deliverProLink(env,{to,locale,purpose,token,receiptPayment,accountId,documentId,name}) {
  const lang=proLocale(locale), t=labels[lang];
  const isNotice=noticeTypes.includes(purpose);
  const url=proOrigin(env)+"/"+lang+"/pro/"+(purpose==="payment"&&receiptPayment?"?receipt="+encodeURIComponent(receiptPayment):isNotice?"":"?purpose="+encodeURIComponent(purpose)+"&token="+encodeURIComponent(token));
  const subject=isNotice?notices[lang][noticeTypes.indexOf(purpose)]:(t[purpose]||t.welcome);
  const dir=lang==="ar"?"rtl":"ltr",origin=proOrigin(env);
  const html=`<!doctype html><html lang="${lang}" dir="${dir}"><body style="margin:0;background:#f1f5f9;color:#111a2e;font-family:Arial,sans-serif">
    <table role="presentation" width="100%" cellpadding="0" cellspacing="0"><tr><td align="center" style="padding:24px 12px">
    <table role="presentation" width="560" cellpadding="0" cellspacing="0" style="width:100%;max-width:560px;background:#fff;border:1px solid #dce1e8">
    <tr><td style="padding:24px 28px;border-bottom:3px solid #2563eb"><img src="${escapeHtml(origin)}/brand/${dir==="rtl"?"tamusni-ar":"tamusni-latin"}.png" alt="TAMUSNI" width="132" style="display:block;border:0;max-width:100%"></td></tr>
    <tr><td style="padding:26px 28px"><h1 style="font-size:23px;line-height:1.35;margin:0 0 18px">${escapeHtml(subject)}</h1>
    ${name?`<p>${escapeHtml(name)}</p>`:""}<p style="font-size:16px;line-height:1.6">${escapeHtml(isNotice?guidance[lang][0]:t.note)}</p>
    <p style="margin:24px 0"><a href="${escapeHtml(url)}" style="display:inline-block;background:#2563eb;color:#fff;padding:12px 20px;text-decoration:none;border-radius:8px;font-weight:bold">${escapeHtml(t.open)}</a></p>
    <p style="font-size:13px;color:#525e70">${escapeHtml(guidance[lang][1])}</p></td></tr>
    <tr><td style="padding:18px 28px;border-top:1px solid #dce1e8;font-size:12px;color:#525e70">TAMUSNI Pro · Technologies • Sciences • Futur</td></tr></table>
    </td></tr></table></body></html>`;
  const type=purpose==="payment"?"receipt":purpose==="quote"?"quote":purpose==="report"?"intelligence":null;
  let attachments=[];
  if(type&&accountId&&(documentId||receiptPayment)){
    const {proDocumentForAccount}=await import("./pro-document-store.js");
    const pdf=await proDocumentForAccount(env.DB,accountId,{type,id:documentId||receiptPayment,locale:lang});
    if(!pdf)throw new Error("DOCUMENT_UNAVAILABLE");
    let binary="";for(const b of pdf)binary+=String.fromCharCode(b);
    attachments=[{name:"TAMUSNI-Pro-"+type+".pdf",content:btoa(binary)}];
  }
  return sendEmail(env,{to,subject,html,text:subject+"\n"+url,attachments});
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
export async function queueProNotice(env,{accountId,type,key,documentId}) {
 if(!env.SESSION_SECRET||!noticeTypes.includes(type)||!key)return;
 const account=await env.DB.prepare("SELECT email,locale,name FROM pro_accounts WHERE id=? AND verified_at IS NOT NULL").bind(accountId).first();
 if(!account)return;
 const payload=await encryptMfaSecret(JSON.stringify({to:account.email,name:account.name,accountId,locale:account.locale,purpose:type,
  ...(type==="payment"?{receiptPayment:key}:{}),...(type==="quote"?{documentId:key}:{}),...(documentId?{documentId}:{})}),env.SESSION_SECRET);
 const now=new Date().toISOString();
 await env.DB.prepare("INSERT OR IGNORE INTO pro_mail_outbox(id,template,payload_json,next_at,created_at,expires_at) VALUES(?,?,?,?,?,?)")
  .bind("notice:"+await hashToken(type+":"+key),type,payload,now,now,new Date(Date.now()+7*86400000).toISOString()).run();
}
