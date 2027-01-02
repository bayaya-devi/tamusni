import { proSession, proLocale } from "../../_lib/pro-auth.js";
import { proDocumentForAccount } from "../../_lib/pro-document-store.js";
import { json } from "../../_lib/auth.js";
export async function onRequestGet(c) {
 const session=await proSession(c);if(!session)return json({error:"Unauthorized"},401);
 const q=new URL(c.request.url).searchParams;
 if(["intelligence","campaign"].includes(q.get("type"))&&!session.mfa)return json({error:"MFA required"},403);
 const pdf=await proDocumentForAccount(c.env.DB,session.id,{type:q.get("type"),id:q.get("id"),locale:proLocale(q.get("locale")||session.locale)});
 if(!pdf)return json({error:"Not found"},404);
 return new Response(pdf,{headers:{"Content-Type":"application/pdf","Content-Disposition":'attachment; filename="TAMUSNI-Pro-document.pdf"',
  "Cache-Control":"private, no-store","X-Content-Type-Options":"nosniff"}});
}
