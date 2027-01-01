import { json, readBody, hashToken } from "../../_lib/auth.js";
import { proSameOrigin } from "../../_lib/pro-auth.js";
import { verifyProCampaignToken } from "../../_lib/pro-campaign.js";
import { consumeRateLimit } from "../../_lib/account-security.js";
export async function onRequestPost(c) {
 if(!proSameOrigin(c.request))return json({error:"Origin"},403);
 try {
  const b=await readBody(c.request,2000),id=await verifyProCampaignToken(b.token,c.env.SESSION_SECRET);
  if(!id||!["impression","click"].includes(b.kind))return json({error:"Invalid event"},400);
  const limit=await consumeRateLimit(c,"pro_campaign_event",c.request.headers.get("CF-Connecting-IP")||"unknown");
  if(!limit.allowed)return json({error:"Rate limited"},429);
  const now=new Date().toISOString();
  const active=await c.env.DB.prepare(`SELECT c.id FROM pro_campaigns c JOIN pro_orders o ON o.id=c.order_id
    JOIN pro_entitlements e ON e.order_id=o.id JOIN pro_organizations g ON g.id=c.organization_id
    WHERE c.id=? AND c.kind='advertising' AND c.status='approved' AND c.starts_at<=? AND c.ends_at>?
    AND o.environment='live' AND o.status='paid' AND e.status='active' AND g.verification='verified' AND (e.ends_at IS NULL OR e.ends_at>?)`).bind(id,now,now,now).first();
  if(!active)return json({error:"Inactive"},404);
  const actor=await hashToken([c.env.SESSION_SECRET,c.request.headers.get("CF-Connecting-IP")||"unknown",c.request.headers.get("User-Agent")||"",now.slice(0,13),id,b.kind].join("|"));
  await c.env.DB.prepare("INSERT OR IGNORE INTO pro_campaign_events(event_key,campaign_id,kind,created_at) VALUES(?,?,?,?)").bind(actor,id,b.kind,now).run();
  return json({ok:true});
 }catch{return json({error:"Unavailable"},503);}
}
