import { watchCriteria, runProWatches } from "../functions/_lib/pro-watch.js";
import { intelligenceFeeds, parseIntelligenceFeed, selectIntelligenceSignals, fetchIntelligenceSignals } from "../functions/_lib/pro-intelligence-sources.js";
import { onRequestPost as authPost } from "../functions/api/pro/auth/[action].js";
import test from "node:test";
import assert from "node:assert/strict";
import { DatabaseSync } from "node:sqlite";
import { readFileSync } from "node:fs";
import { proCreateSession, proSession, proChallenge, proConsume, proCanManage, proAdFree, proCookie } from "../functions/_lib/pro-auth.js";
import { paypalConfig, paypalMinor, validateOrderUnit, validateCapture, recordProPayment, createSandboxPlan, refundPaymentId } from "../functions/_lib/pro-paypal.js";
import { onRequestPost as webhook } from "../functions/api/pro/paypal-webhook.js";
import { onRequestGet as proGet, onRequestPost as proPost } from "../functions/api/pro/[action].js";
import { proReceiptPdf } from "../functions/_lib/pro-receipt.js";
import { convertMadMinor, rateScaled, validRateDate, suggestedCurrency, refreshProRates, proPrices, currencies } from "../functions/_lib/pro-fx.js";
import { onRequestPost as pricingPost } from "../functions/api/pro/pricing.js";
import { onRequestGet as documentGet } from "../functions/api/pro/document.js";
import { proDocumentPdf } from "../functions/_lib/pro-document.js";
import { PDFDocument } from "pdf-lib";

test("Sandbox plans use separate idempotency keys and refuse live credentials",async()=>{
 const input={label:"Plan de test",amountMinor:1250,interval:"month",nonce:"12345678-1234-1234-1234-123456789abc"};
 const keys={product:"product-key",plan:"plan-key"},calls=[];
 const call=async(_config,_token,path,options)=>{calls.push({path,...options});return {id:path.includes("products")?"PROD-TEST":"P-TEST"};};
 assert.equal(await createSandboxPlan({base:"https://api-m.sandbox.paypal.com"},"test",input,keys,call),"P-TEST");
 assert.equal(calls[0].key,keys.product);assert.equal(calls[1].key,keys.plan);
 assert.equal(calls[1].body.billing_cycles[0].pricing_scheme.fixed_price.value,"12.50");
 await assert.rejects(()=>createSandboxPlan({base:"https://api-m.paypal.com"},"test",input,keys,call));
 assert.equal(calls.length,2);
});

test("Refund notifications resolve the original payment rather than the refund ID",()=>{
 assert.equal(refundPaymentId("PAYMENT.CAPTURE.REFUNDED",{id:"REFUND123",links:[{rel:"up",href:"https://api-m.sandbox.paypal.com/v2/payments/captures/CAPTURE123"}]}),"CAPTURE123");
 assert.equal(refundPaymentId("PAYMENT.CAPTURE.REFUNDED",{id:"REFUND123",links:[{rel:"up",href:"https://evil.example/v2/payments/captures/CAPTURE123"}]}),null);
});

test("Payment receipts are valid PDFs and restricted to the purchaser",async()=>{
 const db=database();seed(db);
 await recordProPayment(db,{id:"o",amount_minor:1000,currency:"EUR"},{id:"CAPTURE123",amount:1000,eventId:"ev",eventType:"capture",endsAt:new Date(Date.now()+86400000).toISOString()});
 const request=async account=>{const cookie=await proCreateSession(db,{id:account,session_version:1},true);
  return proGet({env:{DB:db},params:{action:"receipt"},request:new Request("https://tamusni.science/api/pro/receipt?payment=CAPTURE123",{headers:{cookie:cookie.split(";")[0]}})});};
 const own=await request("a");assert.equal(own.status,200);assert.equal(own.headers.get("Content-Type"),"application/pdf");
 const pdf=await own.text();assert.ok(pdf.startsWith("%PDF-1.4"));assert.ok(pdf.includes("10.00 EUR"));
 assert.equal((await request("b")).status,404);
 assert.throws(()=>proReceiptPdf({gross_minor:1,currency:"USD"}));
});

function database() {
 const sqlite=new DatabaseSync(":memory:");
 sqlite.exec("PRAGMA foreign_keys=ON");
 sqlite.exec("CREATE TABLE security_rate_limits(bucket_hash TEXT PRIMARY KEY,action TEXT,attempts INTEGER,window_started_at TEXT,blocked_until TEXT,updated_at TEXT)");
 sqlite.exec(readFileSync(new URL("../migrations/0053_tamusni_pro.sql",import.meta.url),"utf8"));
 sqlite.exec(readFileSync(new URL("../migrations/0055_pro_quote_terms.sql",import.meta.url),"utf8"));
 for(const file of ["0056_pro_mad_pricing.sql","0057_pro_price_snapshots.sql","0058_pro_quote_fx.sql","0059_pro_localized_resources.sql","0060_pro_commercial_approval.sql"])
  sqlite.exec(readFileSync(new URL("../migrations/"+file,import.meta.url),"utf8"));
 const prepare=sql=>{
  const statement=sqlite.prepare(sql);
  const bind=(...args)=>({
   first:async()=>statement.get(...args)||null,
   all:async()=>({results:statement.all(...args)}),
   run:async()=>({meta:{changes:Number(statement.run(...args).changes)}})
  });
  return {...bind(),bind};
 };
 return {sqlite,prepare,batch:async statements=>{sqlite.exec("BEGIN");try{const r=[];for(const s of statements)r.push(await s.run());sqlite.exec("COMMIT");return r;}catch(e){sqlite.exec("ROLLBACK");throw e;}}};
}
const stamp="2027-01-01T00:00:00.000Z";
test("MAD reference conversion uses integer rounding, dated rates and independent country preferences",()=>{
 assert.equal(suggestedCurrency("MA"),"MAD");assert.equal(suggestedCurrency("FR"),"EUR");
 assert.equal(suggestedCurrency("US"),"USD");assert.equal(suggestedCurrency("XX"),"MAD");
 assert.equal(rateScaled("0.091519"),9151900);assert.equal(rateScaled("-1"),null);
 assert.equal(convertMadMinor(2900,rateScaled("0.091519")),265);
 assert.equal(convertMadMinor(2900,rateScaled("1")),2900);
 assert.throws(()=>convertMadMinor(1,0));
 assert.equal(validRateDate("2020-01-01"),false);
});
test("FX refresh persists a complete snapshot, throttles requests and rejects stale rates",async()=>{
 const db=database(),now=Date.now(),date=new Date(now).toISOString().slice(0,10);
 let calls=0;
 const fetcher=async()=>{calls++;return Response.json(currencies.filter(c=>c!=="MAD").map(quote=>({base:"MAD",quote,date,rate:0.1})));};
 assert.equal(await refreshProRates(db,fetcher,now),true);
 assert.equal(await refreshProRates(db,fetcher,now),false);assert.equal(calls,1);
 const prices=await proPrices(db,"EUR",now);assert.equal(prices.products[0].amount_mad_minor,2900);
 assert.equal(prices.products[0].display_minor,290);
 assert.equal((await proPrices(db,"EUR",now+8*86400000)).rate,null);
});
test("price changes require a Pro administrator with MFA",async()=>{
 const db=database();seed(db);
 const invoke=async(id,mfa)=>{const cookie=await proCreateSession(db,{id,session_version:1},mfa);
 return pricingPost({env:{DB:db},request:new Request("https://tamusni.science/api/pro/pricing",{method:"POST",
 headers:{Origin:"https://tamusni.science",Cookie:cookie.split(";")[0],"Content-Type":"application/json"},
 body:JSON.stringify({action:"price",id:"premium-month",amountMadMinor:3000,approval:"validated"})})});};
 assert.equal((await invoke("a",true)).status,403);
 db.sqlite.exec("INSERT INTO pro_admins VALUES('a')");
 assert.equal((await invoke("a",false)).status,403);assert.equal((await invoke("a",true)).status,200);
 assert.equal(db.sqlite.prepare("SELECT amount_mad_minor FROM pro_price_reference WHERE id='premium-month'").get().amount_mad_minor,3000);
});
test("live products derive their immutable EUR price from the approved MAD reference",async()=>{
 const db=database();seed(db);db.sqlite.exec("INSERT INTO pro_admins VALUES('a')");
 db.sqlite.prepare("INSERT INTO pro_fx_rates VALUES('MAD','EUR',9151900,?,'test',?)").run(new Date().toISOString().slice(0,10),stamp);
 const cookie=await proCreateSession(db,{id:"a",session_version:1},true);
 const call=body=>proPost({env:{DB:db,PRO_LIVE_APPROVED:"true"},params:{action:"admin-product"},
  request:new Request("https://tamusni.science/api/pro/admin-product",{method:"POST",
   headers:{Origin:"https://tamusni.science",Cookie:cookie.split(";")[0],"Content-Type":"application/json"},body:JSON.stringify(body)})});
 const input={service:"premium",label:"Premium",amountMinor:999999,seats:1,durationDays:30,interval:"month",
  environment:"live",paypalPlanId:"P-TEST",approved:true,referencePriceId:"premium-month"};
 assert.equal((await call(input)).status,200);
 const p=db.sqlite.prepare("SELECT * FROM pro_products WHERE reference_price_id='premium-month'").get();
 assert.equal(p.amount_minor,265);assert.equal(p.reference_mad_minor,2900);assert.equal(p.fx_rate_scaled,9151900);
 assert.equal((await call({...input,referencePriceId:"premium-year"})).status,400);
 assert.equal((await call({...input,referencePriceId:"sponsored-range",service:"sponsored",interval:"once"})).status,400);
});
test("localized A4 documents paginate and private downloads enforce ownership",async()=>{
 for(const locale of ["fr","ar","en","es","pt"]){
  const pdf=await proDocumentPdf({type:"intelligence",locale,reference:"TEST-001",date:stamp,
   lines:Array(45).fill(locale==="ar"?"تقرير الذكاء الاصطناعي OpenAI":"Évolution scientifique e inovação")});
  const doc=await PDFDocument.load(pdf);assert.ok(doc.getPageCount()>1);
  assert.ok(Math.abs(doc.getPage(0).getWidth()-595.28)<1);
 }
 const db=database();seed(db);
 const get=async account=>{const cookie=await proCreateSession(db,{id:account,session_version:1},true);
  return documentGet({env:{DB:db},request:new Request("https://tamusni.science/api/pro/document?type=order&id=o",{headers:{Cookie:cookie.split(";")[0]}})});};
 // Identifiers shorter than production UUIDs are rejected.
 assert.equal((await get("a")).status,404);
 db.sqlite.exec("UPDATE pro_orders SET id='order-test' WHERE id='o'");
 const cookie=await proCreateSession(db,{id:"a",session_version:1},true);
 const response=await documentGet({env:{DB:db},request:new Request("https://tamusni.science/api/pro/document?type=order&id=order-test",{headers:{Cookie:cookie.split(";")[0]}})});
 assert.equal(response.status,200);assert.equal(response.headers.get("Cache-Control"),"private, no-store");
 const other=await proCreateSession(db,{id:"b",session_version:1},true);
 assert.equal((await documentGet({env:{DB:db},request:new Request("https://tamusni.science/api/pro/document?type=order&id=order-test",{headers:{Cookie:other.split(";")[0]}})})).status,404);
});
test("commercial approval is recorded without enabling live purchases",()=>{
 const db=database();
 assert.equal(db.sqlite.prepare("SELECT COUNT(*) n FROM pro_price_reference WHERE approval='validated'").get().n,13);
 assert.equal(db.sqlite.prepare("SELECT COUNT(*) n FROM pro_products WHERE enabled=1 AND environment='live'").get().n,0);
});

test("student eligibility requests are private and decisions require administrator MFA",async()=>{
 const db=database();seed(db);
 const cookie=await proCreateSession(db,{id:"a",session_version:1},true);
 const call=(action,body)=>proPost({env:{DB:db},params:{action},request:new Request("https://tamusni.science/api/pro/"+action,{method:"POST",
  headers:{Origin:"https://tamusni.science",Cookie:cookie.split(";")[0],"Content-Type":"application/json"},body:JSON.stringify(body)})});
 assert.equal((await call("student-request",{})).status,200);
 assert.equal((await call("admin-student",{accountId:"a",status:"verified",expiresAt:new Date(Date.now()+86400000).toISOString()})).status,403);
 db.sqlite.exec("INSERT INTO pro_admins VALUES('b')");
 assert.equal(db.sqlite.prepare("SELECT status FROM pro_student_eligibility WHERE account_id='a'").get().status,"requested");
});

function seed(db) {
 db.sqlite.exec(`INSERT INTO pro_accounts(id,email,name,password_hash,locale,profile_type,verified_at,created_at,updated_at) VALUES
 ('a','a@example.test','A','hash','fr','individual','${stamp}','${stamp}','${stamp}'),
 ('b','b@example.test','B','hash','fr','company','${stamp}','${stamp}','${stamp}');
 INSERT INTO pro_organizations(id,name,kind,verification,created_at) VALUES ('org','Org','company','verified','${stamp}');
 INSERT INTO pro_members VALUES ('org','b','owner');
 INSERT INTO pro_products(id,service,label,amount_minor,currency,seats,duration_days,interval_unit,environment,enabled,created_at) VALUES
 ('p','premium','Premium',1000,'EUR',1,30,'once','live',1,'${stamp}');
 INSERT INTO pro_orders(id,account_id,product_id,amount_minor,currency,environment,request_key,created_at,updated_at) VALUES
 ('o','a','p',1000,'EUR','live','key','${stamp}','${stamp}');`);
}
test("Pro sessions are distinct and revoked versions cease to work",async()=>{
 const db=database();seed(db);
 const cookie=await proCreateSession(db,{id:"a",session_version:1},true);
 const context={env:{DB:db},request:new Request("https://tamusni.science/",{headers:{cookie:cookie.split(";")[0]}})};
 assert.equal((await proSession(context)).id,"a");
 assert.equal(await proSession({...context,request:new Request(context.request.url,{headers:{cookie:"tamusni_session=abc"}})}),null);
 db.sqlite.exec("UPDATE pro_accounts SET session_version=2 WHERE id='a'");
 assert.equal(await proSession(context),null);
 assert.match(proCookie("x"),/Secure; HttpOnly; SameSite=Lax/);
});
test("verification challenges expire and can only be consumed once",async()=>{
 const db=database();seed(db);const token=await proChallenge(db,"a","verify");
 assert.equal((await proConsume(db,token,"verify")).account_id,"a");
 assert.equal(await proConsume(db,token,"verify"),null);
 const expired=await proChallenge(db,"a","reset",null,-1);
 assert.equal(await proConsume(db,expired,"reset"),null);
});
test("organization management requires membership and MFA",async()=>{
 const db=database();seed(db);const c={env:{DB:db}};
 assert.equal(await proCanManage(c,{id:"a",mfa:1},"org"),false);
 assert.equal(await proCanManage(c,{id:"b",mfa:0},"org"),false);
 assert.equal(await proCanManage(c,{id:"b",mfa:1},"org"),true);
});

test("quotes require explicit seats, duration and unchanged terms before acceptance",async()=>{
 const db=database();seed(db);db.sqlite.exec("INSERT INTO pro_admins VALUES('a')");
 db.sqlite.prepare("INSERT INTO pro_fx_rates VALUES('MAD','EUR',10000000,?,'test',?)").run(new Date().toISOString().slice(0,10),stamp);
 db.sqlite.prepare("INSERT INTO pro_requests(id,account_id,organization_id,service,brief,created_at,updated_at) VALUES('q','b','org','campus','test',?,?)").run(stamp,stamp);
 const call=async(account,action,body)=>{
  const cookie=await proCreateSession(db,{id:account,session_version:1},true);
  return proPost({env:{DB:db,PRO_LIVE_APPROVED:"true"},params:{action},request:new Request("https://tamusni.science/api/pro/"+action,
   {method:"POST",headers:{Origin:"https://tamusni.science",Cookie:cookie.split(";")[0],"Content-Type":"application/json"},body:JSON.stringify(body)})});
 };
 assert.equal((await call("a","admin-quote",{id:"q",amountMinor:1000})).status,400);
 assert.equal((await call("a","admin-quote",{id:"q",amountMadMinor:10000,seats:20,durationDays:90})).status,200);
 assert.equal((await call("b","accept-quote",{id:"q",amountMinor:999,seats:20,durationDays:90})).status,409);
 assert.equal((await call("b","accept-quote",{id:"q",amountMinor:1000,seats:20,durationDays:90})).status,200);
 assert.deepEqual({...db.sqlite.prepare("SELECT seats,duration_days FROM pro_products WHERE quote_id='q'").get()},{seats:20,duration_days:90});
});
test("PayPal validates currency, merchant, amounts and live gate",()=>{
 assert.equal(paypalMinor("12.34"),1234);assert.equal(paypalMinor("1.234"),null);
 assert.throws(()=>paypalConfig({},"live"));
 const o={id:"o",amount_minor:1000,currency:"EUR"};
 assert.equal(validateOrderUnit({custom_id:"o",payee:{merchant_id:"m"},amount:{currency_code:"EUR",value:"10.00"}},o,"m"),true);
 assert.equal(validateOrderUnit({custom_id:"o",payee:{merchant_id:"other"},amount:{currency_code:"EUR",value:"10.00"}},o,"m"),false);
 assert.equal(validateCapture({id:"c",status:"COMPLETED",amount:{currency_code:"USD",value:"10.00"}},o),false);
});
test("payment replay grants once and suspended orders cannot be revived",async()=>{
 const db=database();seed(db);const order={id:"o",amount_minor:1000,currency:"EUR"};
 const payment={id:"capture",amount:1000,eventId:"ev",eventType:"capture",endsAt:new Date(Date.now()+86400000).toISOString()};
 await recordProPayment(db,order,payment);
 await recordProPayment(db,order,{...payment,eventId:"ev2",endsAt:new Date(Date.now()+999999999).toISOString()});
 assert.equal(db.sqlite.prepare("SELECT count(*) n FROM pro_transactions").get().n,1);
 assert.equal(db.sqlite.prepare("SELECT ends_at FROM pro_entitlements").get().ends_at,payment.endsAt);
 db.sqlite.exec("UPDATE pro_orders SET status='review'; UPDATE pro_entitlements SET status='suspended'");
 await recordProPayment(db,order,{...payment,id:"late",eventId:"late"});
 assert.equal(db.sqlite.prepare("SELECT status FROM pro_orders").get().status,"review");
 assert.equal(db.sqlite.prepare("SELECT status FROM pro_entitlements").get().status,"suspended");
});
test("sandbox and expired entitlements do not suppress ads",async()=>{
 const db=database();seed(db);
 const cookie=await proCreateSession(db,{id:"a",session_version:1},true);
 const c={env:{DB:db},request:new Request("https://tamusni.science",{headers:{cookie:cookie.split(";")[0]}})};
 assert.equal(await proAdFree(c),false);
 await recordProPayment(db,{id:"o",amount_minor:1000,currency:"EUR"},{id:"c",amount:1000,eventId:"e",eventType:"capture",endsAt:new Date(Date.now()+86400000).toISOString()});
 assert.equal(await proAdFree(c),true);
 db.sqlite.exec("UPDATE pro_orders SET environment='sandbox'");
 assert.equal(await proAdFree(c),false);
});
test("unconfigured webhook fails closed",async()=>{
 const r=await webhook({request:new Request("https://tamusni.science/api/pro/paypal-webhook?environment=live",{method:"POST",body:"{}"}),env:{}});
 assert.equal(r.status,503);
});

test("watch criteria are bounded and an empty queue is safe",async()=>{
 const db=database();
 assert.deepEqual(watchCriteria({terms:[" AI ","AI"],languages:["fr","invalid"],frequency:"bad"}),{terms:["AI"],languages:["fr"],frequency:"weekly"});
 assert.deepEqual(await runProWatches({DB:db}),{completed:0,failed:0});
});

test("external intelligence accepts only reviewed HTTPS sources and filters language and period",async()=>{
 const feed=intelligenceFeeds[0];
 const item=(url,date="Wed, 30 Dec 2026 12:00:00 GMT")=>`<item><title><![CDATA[AI &amp; standards]]></title><link>${url}</link><pubDate>${date}</pubDate><description>Research</description></item>`;
 const xml="<rss><channel>"+item("https://www.nist.gov/example")+item("https://evil.example/")+item("http://www.nist.gov/example")+"</channel></rss>";
 const rows=parseIntelligenceFeed(xml,feed);
 assert.equal(rows.length,1);assert.equal(rows[0].title,"AI & standards");
 assert.equal(selectIntelligenceSignals(rows,{languages:["en"],terms:["AI"]},"2026-12-29","2026-12-31").length,1);
 assert.equal(selectIntelligenceSignals(rows,{languages:["fr"],terms:["AI"]},"2026-12-29","2026-12-31").length,0);
 assert.equal(parseIntelligenceFeed("<!DOCTYPE rss>"+xml,feed).length,0);
 const failed=await fetchIntelligenceSignals(async()=>new Response("unavailable",{status:503}));
 assert.equal(failed.available,0);assert.deepEqual(failed.languages,[]);
});

test("external watch keeps an unavailable period due and retries without duplicating reports",async()=>{
 const db=database();seed(db);
 await recordProPayment(db,{id:"o",amount_minor:1000,currency:"EUR"},{id:"cap",amount:1000,eventId:"ev",eventType:"capture",endsAt:new Date(Date.now()+86400000).toISOString()});
 db.sqlite.exec("UPDATE pro_orders SET organization_id='org'; UPDATE pro_entitlements SET organization_id='org',service='intelligence';");
 const due=new Date(Date.now()-1000).toISOString();
 db.sqlite.prepare("INSERT INTO pro_watch_configs(id,organization_id,criteria_json,frequency,next_at,status) VALUES(?,?,?,?,?,'active')")
  .run("watch","org",JSON.stringify({terms:["AI"],languages:["en"],frequency:"daily"}),"daily",due);
 const previous=globalThis.fetch;
 try {
  globalThis.fetch=async()=>new Response("",{status:503});
  assert.deepEqual(await runProWatches({DB:db}),{completed:0,failed:1});
  assert.equal(db.sqlite.prepare("SELECT next_at FROM pro_watch_configs").get().next_at,due);
  db.sqlite.exec("UPDATE pro_watch_configs SET lease_until=NULL");
  globalThis.fetch=async()=>new Response("<rss><channel><item><title>AI research</title><link>https://www.nist.gov/test</link><pubDate>"+new Date(Date.parse(due)-3600000).toUTCString()+"</pubDate><description>AI</description></item></channel></rss>");
  // Only NIST feeds accept this host, so test an English-only watch.
  assert.deepEqual(await runProWatches({DB:db}),{completed:1,failed:0});
  assert.deepEqual(await runProWatches({DB:db}),{completed:0,failed:0});
  assert.equal(db.sqlite.prepare("SELECT count(*) n FROM pro_reports").get().n,1);
 } finally {globalThis.fetch=previous;}
});
test("Pro registration requires email confirmation and reset tokens are single use",async()=>{
 const db=database(),env={DB:db,SESSION_SECRET:"test-only-secret-at-least-32-characters",BREVO_API_KEY:"test-only",TURNSTILE_REQUIRED:"false"};
 const previous=globalThis.fetch,mail=[];
 globalThis.fetch=async(url,options)=>{if(String(url).includes("api.brevo.com")){mail.push(JSON.parse(options.body));return new Response("{}",{status:201});}throw Error("Unexpected fetch");};
 const call=(action,data)=>authPost({env,params:{action},request:new Request("https://tamusni.science/api/pro/auth/"+action,{method:"POST",headers:{Origin:"https://tamusni.science","Content-Type":"application/json"},body:JSON.stringify(data)})});
 try {
  const credentials={email:"pro-test@example.test",password:"long-test-password-123",locale:"fr"};
  assert.equal((await call("register",{...credentials,name:"Test Pro",profileType:"individual",termsAccepted:true})).status,202);
  assert.equal(mail.length,1);
  assert.equal((await call("login",credentials)).status,401);
  const token=mail[0].textContent.match(/token=([a-f0-9]{64})/)[1];
  assert.equal((await call("verify",{token})).status,400);
  assert.equal((await call("verify",{token,password:credentials.password})).status,200);
  assert.equal((await call("verify",{token,password:credentials.password})).status,400);
  const login=await call("login",credentials);assert.equal(login.status,200);assert.match(login.headers.get("Set-Cookie"),/__Host-tamusni_pro=/);
  assert.equal((await call("forgot",credentials)).status,202);
  const reset=mail[1].textContent.match(/token=([a-f0-9]{64})/)[1];
  assert.equal((await call("reset",{token:reset,password:"another-long-password-123"})).status,200);
  assert.equal((await call("reset",{token:reset,password:"another-long-password-123"})).status,400);
 } finally {globalThis.fetch=previous;}
});
test("Pro writes reject missing origin",async()=>{
 const r=await authPost({env:{},params:{action:"register"},request:new Request("https://tamusni.science/api/pro/auth/register",{method:"POST",body:"{}"})});
 assert.equal(r.status,403);
});
import { proPublicUrl, proCampaignToken, verifyProCampaignToken, proCampaignEligible } from "../functions/_lib/pro-campaign.js";
import { proHasService } from "../functions/_lib/pro-auth.js";
test("campaign URLs and signed tracking tokens fail closed",async()=>{
 assert.equal(proPublicUrl("http://example.com"),null);
 assert.equal(proPublicUrl("https://127.0.0.1/"),null);
 assert.equal(proPublicUrl("https://user:pass@example.com"),null);
 const token=await proCampaignToken("12345678-1234-1234-1234-123456789abc","secret");
 assert.equal(await verifyProCampaignToken(token,"secret"),"12345678-1234-1234-1234-123456789abc");
 assert.equal(await verifyProCampaignToken(token,"wrong"),null);
});
test("paid organization access is isolated and requires verified status",async()=>{
 const db=database();seed(db);
 db.sqlite.exec("UPDATE pro_orders SET organization_id='org'; UPDATE pro_products SET service='business'");
 await recordProPayment(db,{id:"o",amount_minor:1000,currency:"EUR"},{id:"cap",amount:1000,eventId:"e",eventType:"capture",endsAt:new Date(Date.now()+86400000).toISOString()});
 const entitlement=db.sqlite.prepare("SELECT id FROM pro_entitlements").get().id;
 db.sqlite.prepare("INSERT INTO pro_seats VALUES(?,?,?,NULL)").run(entitlement,"b",stamp);
 assert.equal(await proHasService(db,"b","premium"),true);
 assert.equal(await proHasService(db,"a","premium"),false);
 db.sqlite.exec("UPDATE pro_organizations SET verification='suspended'");
 assert.equal(await proHasService(db,"b","premium"),false);
 assert.equal(await proCampaignEligible(db,"o","org"),null);
});
