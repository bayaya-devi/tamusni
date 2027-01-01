export function proPublicUrl(value) {
 try{const u=new URL(String(value));return u.protocol==="https:"&&!u.username&&!u.password&&u.hostname.includes(".")&&!/^(localhost|127\.|10\.|192\.168\.|169\.254\.|172\.(1[6-9]|2\d|3[01])\.)/i.test(u.hostname)&&!u.hostname.includes(":")?u.href:null;}catch{return null;}
}
export async function proCampaignEligible(db,orderId,org) {
 return db.prepare(`SELECT o.id,p.service,e.ends_at FROM pro_orders o JOIN pro_products p ON p.id=o.product_id
 JOIN pro_entitlements e ON e.order_id=o.id JOIN pro_organizations g ON g.id=o.organization_id
 WHERE o.id=? AND o.organization_id=? AND o.environment='live' AND o.status='paid' AND e.status='active'
 AND g.verification='verified' AND (e.ends_at IS NULL OR e.ends_at>?)`).bind(orderId,org,new Date().toISOString()).first();
}
export async function activeProCampaign(db) {
 const now=new Date().toISOString();
 return db.prepare(`SELECT c.id,c.title,c.description,c.destination_url,c.image_url FROM pro_campaigns c
 JOIN pro_orders o ON o.id=c.order_id JOIN pro_entitlements e ON e.order_id=o.id
 JOIN pro_organizations g ON g.id=c.organization_id WHERE c.kind='advertising' AND c.status='approved'
 AND c.starts_at<=? AND c.ends_at>? AND o.environment='live' AND o.status='paid' AND e.status='active'
 AND g.verification='verified' AND (e.ends_at IS NULL OR e.ends_at>?) ORDER BY c.starts_at LIMIT 1`).bind(now,now,now).first();
}
async function signingKey(secret) {
 if(!secret)throw new Error("SIGNING_KEY");
 return crypto.subtle.importKey("raw",new TextEncoder().encode(secret),{name:"HMAC",hash:"SHA-256"},false,["sign","verify"]);
}
const encode=bytes=>btoa(String.fromCharCode(...new Uint8Array(bytes))).replace(/\+/g,"-").replace(/\//g,"_").replace(/=+$/,"");
const decode=s=>Uint8Array.from(atob(s.replace(/-/g,"+").replace(/_/g,"/")+"=".repeat((4-s.length%4)%4)),x=>x.charCodeAt(0));
export async function proCampaignToken(id,secret) {
 const data=id+"."+Math.floor(Date.now()/1000+600),key=await signingKey(secret);
 return data+"."+encode(await crypto.subtle.sign("HMAC",key,new TextEncoder().encode(data)));
}
export async function verifyProCampaignToken(token,secret) {
 try {
  const [id,expiry,signature,...rest]=String(token).split(".");
  if(rest.length||!/^[a-f0-9-]{36}$/i.test(id)||!/^\d{10}$/.test(expiry)||Number(expiry)<Date.now()/1000)return null;
  const ok=await crypto.subtle.verify("HMAC",await signingKey(secret),decode(signature),new TextEncoder().encode(id+"."+expiry));
  return ok?id:null;
 }catch{return null;}
}

export async function proSponsored(db,id=null) {
 const now=new Date().toISOString();
 const sql=`SELECT c.id,c.title,c.description,c.destination_url,c.image_url FROM pro_campaigns c
 JOIN pro_orders o ON o.id=c.order_id JOIN pro_entitlements e ON e.order_id=o.id
 JOIN pro_organizations g ON g.id=c.organization_id WHERE c.kind='sponsored' AND c.status='approved'
 AND c.starts_at<=? AND c.ends_at>? AND o.environment='live' AND o.status='paid' AND e.status='active'
 AND g.verification='verified' AND (e.ends_at IS NULL OR e.ends_at>?)`;
 if(id)return db.prepare(sql+" AND c.id=?").bind(now,now,now,id).first();
 return (await db.prepare(sql+" ORDER BY c.starts_at DESC LIMIT 20").bind(now,now,now).all()).results;
}
