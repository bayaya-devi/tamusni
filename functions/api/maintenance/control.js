import { hashToken, json, readBody } from "../../_lib/auth.js";
import { claimControl, controlLease, CONTROL_LOCALES, fingerprint, scheduleControls, recoverControls } from "../../_lib/maintenance-controls.js";
import { emailLayout, escapeHtml, sendEmail } from "../../_lib/email.js";

async function authorized(request, expected) {
  const supplied = request.headers.get("Authorization")?.replace(/^Bearer\s+/i,"") || "";
  return Boolean(expected && supplied) && await hashToken(supplied) === await hashToken(expected);
}
async function inventory(db, after) {
  const {results: items} = await db.prepare(`SELECT id,slug,title,excerpt,body,summary,source_language,
    cover_url,image_disclosure,published_at,updated_at FROM content_items
    WHERE status='published' AND published_at<=? AND id>? ORDER BY id LIMIT 8`)
    .bind(new Date().toISOString(),after).all();
  const records = [];
  for (const item of items || []) {
    const [a,b,c,d] = await db.batch([
      db.prepare("SELECT locale,title,excerpt,body,summary,updated_at FROM content_translations WHERE content_id=?").bind(item.id),
      db.prepare("SELECT locale,title,excerpt,body,summary,updated_at FROM content_translations_extra WHERE content_id=?").bind(item.id),
      db.prepare("SELECT label,url,publisher FROM content_sources WHERE content_id=? ORDER BY id").bind(item.id),
      db.prepare("SELECT locale,fingerprint,result_json FROM maintenance_editorial_checks WHERE content_id=?").bind(item.id)
    ]);
    const translations = [...a.results,...b.results], sources = c.results;
    const previous = new Map(d.results.map(row=>[row.locale,row]));
    for (const locale of CONTROL_LOCALES) {
      const text = locale === (item.source_language || "fr") ? item : translations.find(row=>row.locale===locale);
      const data = {id:item.id,slug:item.slug,locale,sourceLanguage:item.source_language||"fr",
        text:text ? {title:text.title,excerpt:text.excerpt,body:text.body,summary:text.summary} : null,
        cover:item.cover_url,disclosure:item.image_disclosure,publishedAt:item.published_at,sources,
        source:{title:item.title,excerpt:item.excerpt,body:item.body,summary:item.summary}};
      const hash = await fingerprint(data);
      const old = previous.get(locale);
      records.push({...data,fingerprint:hash,previous:old?.fingerprint===hash ? JSON.parse(old.result_json) : null});
    }
  }
  return {records,next:items?.length===8 ? items.at(-1).id : null};
}
export async function onRequestPost({request,env}) {
  if (!await authorized(request,env.MAINTENANCE_RUN_TOKEN)) return json({error:"Not found"},404);
  const mode = new URL(request.url).searchParams.get("mode");
  try {
    const body = await readBody(request, 7_500_000);
    if (mode==="peek") {
      if (!["technical","editorial"].includes(body.kind)) return json({error:"Invalid kind"},400);
      await scheduleControls(env.DB,body.kind);
      await recoverControls(env.DB,body.kind);
      const due=await env.DB.prepare("SELECT 1 AS due FROM maintenance_controls WHERE kind=? AND status IN ('pending','retry','report_pending') AND (next_attempt_at IS NULL OR next_attempt_at<=?) LIMIT 1")
        .bind(body.kind,new Date().toISOString()).first();
      const uncertain=await env.DB.prepare("SELECT COUNT(*) AS count FROM maintenance_controls WHERE kind=? AND status='delivery_uncertain'").bind(body.kind).first();
      return json({ok:true,due:Boolean(due),uncertain:Number(uncertain?.count||0)});
    }
    if (mode === "claim") {
      if (!["technical","editorial"].includes(body.kind)) return json({error:"Invalid kind"},400);
      const job = await claimControl(env.DB,body.kind);
      return json({ok:true,job:job ? {id:job.id,token:job.lease_token,status:job.status,
        scheduledAt:job.scheduled_at,result:job.result_json ? JSON.parse(job.result_json) : null} : null});
    }
    const id = String(body.id||""), token=String(body.token||"");
    const job = await controlLease(env.DB,id,token,["report","release-report"].includes(mode) ? "sending" : "running");
    if (!job) return json({error:"Lease expired or invalid"},409);
    if (mode==="legacy-status" && job.kind==="technical") {
      const result=await env.DB.prepare("SELECT job_type,idempotency_key,status,scheduled_for FROM automation_jobs WHERE status IN ('failed','retry_pending','running') ORDER BY scheduled_for LIMIT 100").all();
      return json({ok:true,jobs:result.results||[]});
    }
    if (mode==="inventory" && job.kind==="editorial") return json({ok:true,...await inventory(env.DB,String(body.after||"").slice(0,200))});
    if (mode==="checkpoint" && job.kind==="editorial") {
      const rows=Array.isArray(body.rows)?body.rows:[];
      if (rows.length>40 || rows.some(r=>!CONTROL_LOCALES.includes(r.locale)||typeof r.id!=="string"||!/^[a-f0-9]{64}$/.test(r.fingerprint)||!Array.isArray(r.issues))) return json({error:"Invalid checkpoint"},400);
      const stamp=new Date().toISOString();
      const statements=rows.map(r=>env.DB.prepare(`INSERT INTO maintenance_editorial_checks(content_id,locale,fingerprint,result_json,checked_at)
        VALUES(?,?,?,?,?) ON CONFLICT(content_id,locale) DO UPDATE SET fingerprint=excluded.fingerprint,result_json=excluded.result_json,checked_at=excluded.checked_at`)
        .bind(r.id,r.locale,r.fingerprint,JSON.stringify({issues:r.issues.slice(0,30)}),stamp));
      // Existing translation queue handles missing versions; never overwrite a ready translation.
      for (const r of rows.filter(r=>r.missing && r.locale)) {
        if (!await env.DB.prepare("SELECT id FROM content_items WHERE id=? AND status='published' AND COALESCE(source_language,'fr')<>?").bind(r.id,r.locale).first()) continue;
        const table=["es","pt"].includes(r.locale)?"content_translations_extra":"content_translations";
        const exists=await env.DB.prepare(`SELECT content_id FROM ${table} WHERE content_id=? AND locale=? AND length(trim(body))>0`).bind(r.id,r.locale).first();
        if (!exists) statements.push(env.DB.prepare(`INSERT INTO translation_queue(id,content_id,locale,status,created_at,updated_at)
          VALUES(?,?,?,'pending',?,?) ON CONFLICT(content_id,locale) DO UPDATE SET status='pending',next_retry_at=NULL,last_error=NULL,updated_at=excluded.updated_at
          WHERE translation_queue.status IN ('ready','failed')`).bind(crypto.randomUUID(),r.id,r.locale,stamp,stamp));
      }
      if (statements.length) await env.DB.batch(statements);
      return json({ok:true});
    }
    if (mode==="finish") {
      if (!body.result || JSON.stringify(body.result).length>500000) return json({error:"Invalid result"},400);
      await env.DB.prepare("UPDATE maintenance_controls SET status='report_pending',result_json=?,lease_token=NULL,lease_until=NULL,next_attempt_at=NULL,updated_at=? WHERE id=? AND lease_token=? AND status='running'")
        .bind(JSON.stringify(body.result),new Date().toISOString(),id,token).run();
      return json({ok:true});
    }
    if (mode==="retry") {
      const delay=Math.min(6*3600000,300000*2**Math.min(6,job.attempts-1));
      await env.DB.prepare("UPDATE maintenance_controls SET status='retry',last_error=?,next_attempt_at=?,lease_token=NULL,lease_until=NULL,updated_at=? WHERE id=? AND lease_token=?")
        .bind(String(body.error||"CONTROL_FAILED").slice(0,160),new Date(Date.now()+delay).toISOString(),new Date().toISOString(),id,token).run();
      return json({ok:true});
    }
    if (mode==="release-report") {
      await env.DB.prepare("UPDATE maintenance_controls SET status='report_pending',next_attempt_at=?,lease_token=NULL,lease_until=NULL,updated_at=? WHERE id=? AND lease_token=?")
        .bind(new Date(Date.now()+300000).toISOString(),new Date().toISOString(),id,token).run();
      return json({ok:true});
    }
    if (mode==="report") {
      const pdf=String(body.pdf||"");
      if (pdf.length<1000 || pdf.length>7000000 || !/^[A-Za-z0-9+/=]+$/.test(pdf) || !atob(pdf.slice(0,16)).startsWith("%PDF-")) return json({error:"Invalid PDF"},400);
      const result=JSON.parse(job.result_json||"{}");
      const subject="TAMUSNI — Contrôle "+job.kind+" — "+job.local_date;
      const content="Contrôle "+job.kind+" du "+job.local_date+" : "+String(result.outcome||"intervention requise");
      // A provider timeout is ambiguous. Keep it for manual reconciliation instead of duplicating mail.
      try {
        await sendEmail(env,{to:env.MAINTENANCE_REPORT_TO||"aetbconseil@gmail.com",subject,
          text:content,html:emailLayout("Rapport de maintenance","<p>"+escapeHtml(content)+"</p>"),
          attachments:[{name:"TAMUSNI_"+job.kind+"_"+job.local_date+".pdf",content:pdf}]});
      } catch (error) {
        if (error?.message==="EMAIL_NOT_CONFIGURED") {
          await env.DB.prepare("UPDATE maintenance_controls SET status='report_pending',next_attempt_at=?,last_error='EMAIL_REJECTED',lease_token=NULL,lease_until=NULL,updated_at=? WHERE id=? AND lease_token=?")
            .bind(new Date(Date.now()+1800000).toISOString(),new Date().toISOString(),id,token).run();
          throw error;
        }
        await env.DB.prepare("UPDATE maintenance_controls SET status='delivery_uncertain',last_error='EMAIL_DELIVERY_UNCERTAIN',lease_token=NULL,lease_until=NULL,updated_at=? WHERE id=? AND lease_token=?")
          .bind(new Date().toISOString(),id,token).run();
        throw error;
      }
      await env.DB.prepare("UPDATE maintenance_controls SET status='completed',lease_token=NULL,lease_until=NULL,last_error=NULL,updated_at=? WHERE id=? AND lease_token=?")
        .bind(new Date().toISOString(),id,token).run();
      return json({ok:true});
    }
    return json({error:"Invalid mode"},400);
  } catch (error) {
    console.error("maintenance_control_failed",String(error?.message||"unknown").slice(0,100));
    return json({error:"Control unavailable"},503);
  }
}
