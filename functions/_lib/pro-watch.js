import { queueProNotice } from "./pro-mail.js";
import { fetchIntelligenceSignals, selectIntelligenceSignals } from "./pro-intelligence-sources.js";
export function watchCriteria(input) {
 const terms=(Array.isArray(input?.terms)?input.terms:[]).map(x=>String(x).trim().slice(0,80)).filter(Boolean).slice(0,12);
 const languages=(Array.isArray(input?.languages)?input.languages:[]).filter(x=>["fr","ar","en","es","pt"].includes(x)).slice(0,5);
 const frequency=["daily","weekly","monthly"].includes(input?.frequency)?input.frequency:"weekly";
 return {terms:[...new Set(terms)],languages:[...new Set(languages)],frequency};
}
export async function watchEligible(db,org) {
 return Boolean(await db.prepare(`SELECT 1 FROM pro_entitlements e JOIN pro_orders o ON o.id=e.order_id
 JOIN pro_organizations g ON g.id=e.organization_id WHERE e.organization_id=? AND e.service='intelligence'
 AND e.status='active' AND o.environment='live' AND g.verification='verified' AND (e.ends_at IS NULL OR e.ends_at>?) LIMIT 1`)
 .bind(org,new Date().toISOString()).first());
}
export async function runProWatches(env) {
 const db=env.DB,now=new Date().toISOString(),lease=new Date(Date.now()+300000).toISOString();
 const due=(await db.prepare("SELECT * FROM pro_watch_configs WHERE status='active' AND next_at<=? AND (lease_until IS NULL OR lease_until<?) ORDER BY next_at LIMIT 20").bind(now,now).all()).results;
 if(!due.length)return {completed:0,failed:0};
 // One bounded external fetch per run, shared across all due configurations.
 const external=await fetchIntelligenceSignals();
 let completed=0,failed=0;
 for(const w of due) {
  const claim=await db.prepare("UPDATE pro_watch_configs SET lease_until=? WHERE id=? AND status='active' AND next_at<=? AND (lease_until IS NULL OR lease_until<?) RETURNING id").bind(lease,w.id,now,now).first();
  if(!claim)continue;
  try {
   if(!await watchEligible(db,w.organization_id)){await db.prepare("UPDATE pro_watch_configs SET status='paused',lease_until=NULL WHERE id=?").bind(w.id).run();continue;}
   const criteria=watchCriteria(JSON.parse(w.criteria_json));
   if(!criteria.terms.length||!criteria.languages.length)throw new Error("CRITERIA");
   const interval={daily:1,weekly:7,monthly:30}[criteria.frequency];
   const from=new Date(Date.parse(w.next_at)-interval*86400000).toISOString();
   if(!criteria.languages.every(lang=>external.languages.includes(lang)))throw new Error("EXTERNAL_COVERAGE_UNAVAILABLE");
   const matches=selectIntelligenceSignals(external.rows,criteria,from,w.next_at);
   const period=w.next_at;
   await db.batch([
    db.prepare("INSERT OR IGNORE INTO pro_reports(id,config_id,period_key,body,sources_json,created_at) VALUES(?,?,?,?,?,?)").bind(crypto.randomUUID(),w.id,period,JSON.stringify({matches,from,to:period,coverage:{available:external.available,total:external.total,languages:external.languages,method:"official-rss",note:"Source feeds may not retain the entire period."}}),JSON.stringify(matches.map(x=>x.source)),now),
    db.prepare("UPDATE pro_watch_configs SET next_at=?,lease_until=NULL WHERE id=? AND lease_until=?").bind(new Date(Date.parse(period)+interval*86400000).toISOString(),w.id,lease)
   ]);
   if(w.notify_email) {
    const report=await db.prepare("SELECT id FROM pro_reports WHERE config_id=? AND period_key=?").bind(w.id,period).first();
    const owners=(await db.prepare("SELECT account_id FROM pro_members WHERE organization_id=? AND role='owner'").bind(w.organization_id).all()).results;
    for(const owner of owners)if(report)await queueProNotice(env,{accountId:owner.account_id,type:"report",key:w.id+":"+period+":"+owner.account_id,documentId:report.id}).catch(()=>console.error("pro_notice_queue_failed"));
   }
   completed++;
  } catch {failed++; // Keep the period due; use the lease as a bounded retry delay.
    await db.prepare("UPDATE pro_watch_configs SET lease_until=? WHERE id=? AND lease_until=?")
      .bind(new Date(Date.now()+3600000).toISOString(),w.id,lease).run();}
 }
 return {completed,failed};
}
