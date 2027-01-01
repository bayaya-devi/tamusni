import { spawnSync } from "node:child_process";
import { existsSync, mkdirSync, readFileSync, writeFileSync } from "node:fs";
import { dirname, resolve } from "node:path";
import { chromium } from "@playwright/test";
import { textIssues, checkPublicLink } from "./control-checks.mjs";

const kind=process.argv[2], token=process.env.MAINTENANCE_RUN_TOKEN;
if (!["technical","editorial"].includes(kind)||!token) throw new Error("Control configuration missing");
const site="https://tamusni.science", dir=resolve("artifacts/maintenance",kind);
mkdirSync(dir,{recursive:true});
async function api(mode, data) {
  const response=await fetch(site+"/api/maintenance/control?mode="+mode,{method:"POST",
    headers:{Authorization:"Bearer "+token,"Content-Type":"application/json"},body:JSON.stringify(data),signal:AbortSignal.timeout(90000)});
  if(!response.ok) throw new Error("CONTROL_API_"+mode+"_"+response.status);
  return response.json();
}
function command(name, args, timeout=1200000) {
  const p=spawnSync(process.execPath,args,{encoding:"utf8",timeout,maxBuffer:12*1024*1024});
  return {name,ok:p.status===0,code:p.status??-1};
}
function npmCli() {
  const root=dirname(process.execPath);
  const candidates=[process.env.npm_execpath,resolve(root,"node_modules/npm/bin/npm-cli.js"),
    resolve(root,"../lib/node_modules/npm/bin/npm-cli.js")];
  const path=candidates.find(p=>p&&existsSync(p));
  if(!path) throw new Error("NPM_CLI_UNAVAILABLE");
  return path;
}
async function technical(job) {
  const checks=[], issues=[], coverage=[];
  const legacy=await api("legacy-status",{id:job.id,token:job.token});
  for(const old of legacy.jobs.filter(j=>j.job_type==="weekly_maintenance"))
    issues.push("Historique à examiner sans renvoi automatique : "+old.idempotency_key+" "+old.status);
  for(const [name,args] of [["lint",["run","lint"]],["typecheck",["run","typecheck"]],["tests",["test"]],["build",["run","build:cloudflare"]]]) {
    const result=command(name,[npmCli(),...args]); checks.push(result);
    if(!result.ok) issues.push(name+"_failed");
  }
  const paths=["/robots.txt","/sitemap.xml","/news-sitemap.xml","/api/backend-status",
    ...["fr","ar","en","es","pt"].flatMap(l=>["/"+l+"/","/"+l+"/connexion/","/"+l+"/inscription/"])];
  for(const path of paths) {
    try {const r=await fetch(site+path,{redirect:"follow",signal:AbortSignal.timeout(20000)});
      checks.push({name:path,ok:r.status===200}); if(r.status!==200)issues.push(path+"_"+r.status);
    } catch {checks.push({name:path,ok:false});issues.push(path+"_unavailable");}
  }
  try {
    const xml=await (await fetch(site+"/sitemap.xml",{signal:AbortSignal.timeout(20000)})).text();
    const urls=[...xml.matchAll(/<loc>([^<]+)<\/loc>/g)].map(m=>m[1].replaceAll("&amp;","&"));
    for(const locale of ["fr","ar","en","es","pt"]) {
      const sample=urls.find(u=>u.startsWith(site+"/"+locale+"/articles/"));
      if(!sample){issues.push("sitemap_article_missing_"+locale);continue;}
      const response=await fetch(sample,{signal:AbortSignal.timeout(20000)});
      const html=await response.text();
      const ok=response.status===200&&/<h1[ >]/i.test(html)&&/article-body/.test(html);
      checks.push({name:"article_"+locale,ok});if(!ok)issues.push("article_"+locale);
    }
  } catch {issues.push("sitemap_sample_unavailable");}
  try {
    const browser=await chromium.launch({headless:true});
    for(const locale of ["fr","ar","en","es","pt"]) for(const width of [360,1440]) {
      const page=await browser.newPage({viewport:{width,height:850}});
      let errors=0; page.on("pageerror",()=>errors++);
      await page.route("**/*",route=>["GET","HEAD","OPTIONS"].includes(route.request().method())?route.continue():route.abort());
      try {
        const response=await page.goto(site+"/"+locale+"/",{waitUntil:"domcontentloaded",timeout:45000});
        const state=await page.evaluate(()=>({dir:document.documentElement.dir,lang:document.documentElement.lang,
          overflow:document.documentElement.scrollWidth-innerWidth,heading:!!document.querySelector("h1")}));
        const ok=response?.status()===200&&state.lang===locale&&state.dir===(locale==="ar"?"rtl":"ltr")&&state.overflow<=1&&state.heading&&errors===0;
        checks.push({name:locale+"_"+width,ok});if(!ok)issues.push("browser_"+locale+"_"+width);
      } catch {issues.push("browser_"+locale+"_"+width+"_failed");}
      await page.close();
    }
    await browser.close(); coverage.push("Navigation publique et affichage sur cinq langues, deux largeurs");
  } catch {issues.push("browser_unavailable");}
  const roles=["USER","CONTRIBUTOR","ADMIN"];
  if(roles.every(r=>process.env["TAMUSNI_"+r+"_EMAIL"]&&process.env["TAMUSNI_"+r+"_PASSWORD"])) {
    const result=command("roles",[npmCli(),"run","test:e2e","--","tests/e2e/roles.spec.mjs"]);
    checks.push(result);if(!result.ok)issues.push("roles_failed");
  } else issues.push("roles_credentials_unavailable");
  coverage.push("Écriture de commentaires, paiements et envois réels exclus de la production");
  return {kind,checks,issues,coverage,outcome:issues.length?"intervention requise":"succès"};
}
async function editorial(job) {
  let after="",total=0,checked=0,skipped=0;const issues=[],links=new Map(),byLocale={};
  async function link(url) {
    if(!links.has(url)) links.set(url,checkPublicLink(url));
    return links.get(url);
  }
  do {
    const page=await api("inventory",{id:job.id,token:job.token,after});
    const rows=[];
    for(const record of page.records) {
      total++;
      byLocale[record.locale]=(byLocale[record.locale]||0)+1;
      if(record.previous && !record.previous.issues.length) {skipped++;continue;}
      const problems=textIssues(record);
      // Verify each cover and source once per URL, including unchanged pending issues.
      if(!record.cover) problems.push("cover_missing");
      else {const failure=await link(record.cover);if(failure)problems.push("cover_"+failure);}
      if(!record.disclosure) problems.push("cover_provenance_review");
      if(!record.sources.length) problems.push("sources_missing");
      for(const source of record.sources) {
        const failure=await link(source.url);
        if(failure) problems.push("source_"+failure);
      }
      if(problems.length) issues.push({id:record.id,locale:record.locale,issues:problems});
      rows.push({id:record.id,locale:record.locale,fingerprint:record.fingerprint,issues:problems,
        missing:problems.includes("missing_translation_or_text")});
      checked++;
    }
    if(rows.length) await api("checkpoint",{id:job.id,token:job.token,rows});
    after=page.next;
  } while(after);
  return {kind,versionsSeen:total,versionsChecked:checked,unchanged:skipped,byLocale,issues,
    coverage:["Contrôle structurel et linguistique heuristique","Pertinence des images et fidélité sémantique à valider humainement en cas de doute"],
    outcome:issues.length?"intervention requise":"succès"};
}

for(let n=0;n<20;n++) {
  const {job}=await api("claim",{kind});
  if(!job) break;
  if(job.status==="sending") {
    const file=resolve(dir,job.id.replace(":","_")+".pdf"), data=resolve(dir,"report.json");
    writeFileSync(data,JSON.stringify({...job.result,scheduledAt:job.scheduledAt,generatedAt:new Date().toISOString()}));
    const pdf=spawnSync("python",["scripts/maintenance/control-report.py",data,file],{encoding:"utf8",timeout:120000});
    if(pdf.status!==0) {await api("release-report",{id:job.id,token:job.token});throw new Error("PDF_RENDER_FAILED");}
    await api("report",{id:job.id,token:job.token,pdf:readFileSync(file).toString("base64")});
    console.log("Report accepted",job.id);
    continue;
  }
  try {
    const result=kind==="technical"?await technical(job):await editorial(job);
    result.commit=spawnSync("git",["rev-parse","HEAD"],{encoding:"utf8"}).stdout?.trim()||"inconnu";
    result.nextLocal=kind==="technical"?"Chaque jour à 03 h":"Chaque dimanche à 04 h";
    await api("finish",{id:job.id,token:job.token,result});
    console.log("Control recorded",job.id,result.outcome);
  } catch(error) {
    await api("retry",{id:job.id,token:job.token,error:String(error.message).slice(0,100)}).catch(()=>{});
    throw error;
  }
}
