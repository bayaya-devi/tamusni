import test from "node:test";
import assert from "node:assert/strict";
import { DatabaseSync } from "node:sqlite";
import { readFileSync } from "node:fs";
import { claimControl, controlOccurrences, recoverControls, scheduleControls } from "../functions/_lib/maintenance-controls.js";
import { newsletterClock } from "../functions/_lib/newsletter-core.js";
import { textIssues } from "../scripts/maintenance/control-checks.mjs";

function database() {
  const sqlite=new DatabaseSync(":memory:");
  sqlite.exec(readFileSync(new URL("../migrations/0052_maintenance_controls.sql",import.meta.url),"utf8"));
  return {sqlite,prepare(sql) {return {bind(...args) {
    const stmt=sqlite.prepare(sql);
    return {first:async()=>stmt.get(...args)||null,run:async()=>stmt.run(...args),all:async()=>({results:stmt.all(...args)})};
  }}},batch:async statements=>Promise.all(statements.map(s=>s.run()))};
}
test("no execution before the local start and correct daily/weekly times",()=>{
  assert.deepEqual(controlOccurrences("technical",null,new Date("2027-01-03T01:59:59Z")),[]);
  const a=controlOccurrences("technical",null,new Date("2027-01-05T03:00:00Z"));
  assert.deepEqual(a.map(x=>x.day),["2027-01-03","2027-01-04","2027-01-05"]);
  const b=controlOccurrences("editorial",null,new Date("2027-01-10T03:00:00Z"));
  assert.deepEqual(b.map(x=>x.day),["2027-01-03","2027-01-10"]);
  for(const entry of [...a,...b]) assert.equal(newsletterClock(new Date(entry.scheduled)).date,entry.day);
  assert.equal(newsletterClock(new Date(a[0].scheduled)).hour,3);
  assert.equal(newsletterClock(new Date(b[0].scheduled)).hour,4);
});
test("wall clock follows Casablanca offset changes",()=>{
  const entries=controlOccurrences("technical","2027-02-01",new Date("2027-04-01T12:00:00Z"));
  for(const entry of entries) assert.equal(newsletterClock(new Date(entry.scheduled)).hour,3);
  assert.ok(new Set(entries.map(x=>x.scheduled.slice(11,16))).size>=2);
});
test("durable scheduling, exclusive lease and interrupted execution",async()=>{
  const db=database(), now=new Date("2027-01-04T10:00:00Z");
  await scheduleControls(db,"technical",now);await scheduleControls(db,"technical",now);
  const job=await claimControl(db,"technical",now);
  assert.equal(job.id,"technical:2027-01-03");
  assert.equal(await claimControl(db,"technical",now),null);
  await recoverControls(db,"technical",new Date("2027-01-04T14:00:00Z"));
  const retry=await claimControl(db,"technical",new Date("2027-01-04T14:00:00Z"));
  assert.equal(retry.id,job.id);assert.notEqual(retry.lease_token,job.lease_token);
  assert.equal(db.sqlite.prepare("SELECT COUNT(*) n FROM maintenance_controls").get().n,2);
  db.sqlite.close();
});
test("interrupted email is not sent again automatically",async()=>{
  const db=database(), now=new Date("2027-01-03T10:00:00Z");
  await claimControl(db,"editorial",now);
  db.sqlite.exec("UPDATE maintenance_controls SET status='sending',lease_until='2027-01-03T11:00:00Z'");
  await recoverControls(db,"editorial",new Date("2027-01-03T12:00:00Z"));
  assert.equal(db.sqlite.prepare("SELECT status FROM maintenance_controls").get().status,"delivery_uncertain");
  assert.equal(await claimControl(db,"editorial",new Date("2027-01-03T12:00:00Z")),null);
  db.sqlite.close();
});
test("technical tokens and Arabic brands are preserved while damaged text is flagged",()=>{
  const source={body:"GPT-5 2027"};
  assert.deepEqual(textIssues({locale:"ar",sourceLanguage:"fr",source,text:{title:"الذكاء الاصطناعي",body:"OpenAI GPT-5 في 2027"}}),[]);
  assert.ok(textIssues({locale:"ar",sourceLanguage:"fr",source,text:{title:"News",body:"the report �"}}).includes("encoding"));
});
