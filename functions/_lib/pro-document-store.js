import { proDocumentPdf } from "./pro-document.js";

export async function proDocumentForAccount(db,accountId,{type,id,locale="fr"}) {
 if(!/^[A-Za-z0-9-]{3,80}$/.test(String(id||"")))return null;
 let row,lines=[],date,reference=id,sandbox=false,kind=type;
 if(["receipt","refund"].includes(type)){
  row=await db.prepare(`SELECT t.*,o.environment,p.service FROM pro_transactions t JOIN pro_orders o ON o.id=t.order_id
    JOIN pro_products p ON p.id=o.product_id WHERE t.provider_id=? AND o.account_id=? AND t.status=?`)
   .bind(id,accountId,type==="receipt"?"paid":"refunded").first();
  if(!row)return null;date=row.created_at;sandbox=row.environment==="sandbox";
  lines=[row.service, (row.gross_minor/100).toFixed(2)+" "+row.currency, row.provider_id];
 }else if(["order","subscription"].includes(type)){
  row=await db.prepare("SELECT o.*,p.label FROM pro_orders o JOIN pro_products p ON p.id=o.product_id WHERE o.id=? AND o.account_id=?").bind(id,accountId).first();
  if(!row)return null;date=row.created_at;sandbox=row.environment==="sandbox";lines=[row.label,(row.amount_minor/100).toFixed(2)+" "+row.currency,row.status];
 }else if(type==="quote"){
  row=await db.prepare("SELECT * FROM pro_requests WHERE id=? AND account_id=? AND status IN ('quoted','accepted')").bind(id,accountId).first();
  if(!row||!row.quote_minor||!Number.isSafeInteger(row.quote_mad_minor))return null;date=row.updated_at;
  lines=[row.service,(row.quote_mad_minor/100).toFixed(2)+" MAD",(row.quote_minor/100).toFixed(2)+" "+row.currency,
    String(row.quote_seats)+" licences · "+String(row.quote_duration_days)+" d"];
 }else if(type==="intelligence"){
  row=await db.prepare(`SELECT r.* FROM pro_reports r JOIN pro_watch_configs w ON w.id=r.config_id
    JOIN pro_members m ON m.organization_id=w.organization_id WHERE r.id=? AND m.account_id=? AND m.role IN ('owner','manager')`).bind(id,accountId).first();
  if(!row)return null;date=row.created_at;const report=JSON.parse(row.body);
  lines=[String(report.from||"")+" — "+String(report.to||""),...(report.matches||[]).flatMap(x=>[x.title+" · "+x.publisher+" · "+x.date,x.source]),
   "Couverture / Coverage: "+String(report.coverage?.available??"?")+"/"+String(report.coverage?.total??"?")];
 }else if(type==="campaign"){
  row=await db.prepare(`SELECT c.* FROM pro_campaigns c JOIN pro_members m ON m.organization_id=c.organization_id
    WHERE c.id=? AND m.account_id=? AND m.role IN ('owner','manager')`).bind(id,accountId).first();
  if(!row)return null;date=row.updated_at;const counts=await db.prepare("SELECT kind,COUNT(*) n FROM pro_campaign_events WHERE campaign_id=? GROUP BY kind").bind(id).all();
  lines=[row.title,row.starts_at+" — "+row.ends_at,...counts.results.map(x=>x.kind+": "+x.n)];
 }else return null;
 return proDocumentPdf({type:kind,locale,reference,date,lines,sandbox});
}
