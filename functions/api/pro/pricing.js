import { json, readBody } from "../../_lib/auth.js";
import { proSession, proSameOrigin, proAudit } from "../../_lib/pro-auth.js";
import { suggestedCurrency, validCurrency, proPrices, refreshProRates } from "../../_lib/pro-fx.js";

export async function onRequestGet(c) {
 try {
  const session=await proSession(c);
  const preferred=session?await c.env.DB.prepare("SELECT preferred_currency FROM pro_accounts WHERE id=?").bind(session.id).first():null;
  const requested=new URL(c.request.url).searchParams.get("currency");
  const currency=validCurrency(requested)?requested:validCurrency(preferred?.preferred_currency)?preferred.preferred_currency:suggestedCurrency(c.request.cf?.country);
  if(currency!=="MAD")await refreshProRates(c.env.DB);
  const prices=await proPrices(c.env.DB,currency);
  return json({...prices,transactionCurrency:"EUR",preferredCurrency:preferred?.preferred_currency||null});
 } catch {return json({error:"Pricing unavailable"},503);}
}
export async function onRequestPost(c) {
 if(!proSameOrigin(c.request))return json({error:"Forbidden"},403);
 const s=await proSession(c);if(!s)return json({error:"Unauthorized"},401);
 const b=await readBody(c.request);
 if(b.action==="preference"){
  if(!validCurrency(b.currency))return json({error:"Invalid currency"},400);
  await c.env.DB.prepare("UPDATE pro_accounts SET preferred_currency=?,updated_at=? WHERE id=?").bind(b.currency,new Date().toISOString(),s.id).run();
  return json({ok:true});
 }
 if(b.action==="price"){
  if(!s.platform_admin||!s.mfa)return json({error:"MFA required"},403);
  if(!/^[a-z0-9-]{2,60}$/.test(String(b.id||""))||!Number.isSafeInteger(b.amountMadMinor)||b.amountMadMinor<100||b.amountMadMinor>100000000||
    !["validated","proposed","archived"].includes(b.approval))return json({error:"Invalid price"},400);
  const r=await c.env.DB.prepare("UPDATE pro_price_reference SET amount_mad_minor=?,approval=?,updated_at=? WHERE id=? AND (max_mad_minor IS NULL OR max_mad_minor>=?)")
   .bind(b.amountMadMinor,b.approval,new Date().toISOString(),b.id,b.amountMadMinor).run();
  if(!r.meta?.changes)return json({error:"Not found"},404);
  await proAudit(c.env.DB,s.id,"price_updated",b.id);return json({ok:true});
 }
 return json({error:"Invalid action"},400);
}
