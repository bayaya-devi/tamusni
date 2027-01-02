export const currencies=["MAD","EUR","USD","GBP","CAD","CHF","AED","SAR"];
const countryCurrency={MA:"MAD",FR:"EUR",DE:"EUR",ES:"EUR",IT:"EUR",BE:"EUR",NL:"EUR",PT:"EUR",AT:"EUR",IE:"EUR",FI:"EUR",GR:"EUR",LU:"EUR",SK:"EUR",SI:"EUR",EE:"EUR",LV:"EUR",LT:"EUR",HR:"EUR",US:"USD",GB:"GBP",CA:"CAD",CH:"CHF",AE:"AED",SA:"SAR"};
export const suggestedCurrency=country=>countryCurrency[String(country||"").toUpperCase()]||"MAD";
export const validCurrency=c=>currencies.includes(c);
const SCALE=100000000n, MAX_AGE=7*86400000;
export function rateScaled(value) {
 const s=String(value);
 if(!/^\d{1,3}(?:\.\d{1,8})?$/.test(s))return null;
 const [a,b=""]=s.split("."), n=BigInt(a)*SCALE+BigInt(b.padEnd(8,"0"));
 return n>0n&&n<=1000n*SCALE?Number(n):null;
}
export function convertMadMinor(amount,scaled) {
 if(!Number.isSafeInteger(amount)||amount<0||!Number.isSafeInteger(scaled)||scaled<=0)throw new Error("FX_INVALID");
 const result=(BigInt(amount)*BigInt(scaled)+SCALE/2n)/SCALE;
 if(result>BigInt(Number.MAX_SAFE_INTEGER))throw new Error("FX_OVERFLOW");
 return Number(result);
}
export function validRateDate(date,now=Date.now()) {
 if(!/^\d{4}-\d{2}-\d{2}$/.test(date||""))return false;
 const time=Date.parse(date+"T00:00:00Z");
 return Number.isFinite(time)&&time<=now+86400000&&now-time<=MAX_AGE;
}
export async function refreshProRates(db,fetcher=fetch,now=Date.now()) {
 const stamp=new Date(now).toISOString();
 const lease=new Date(now+6*3600000).toISOString();
 const claim=await db.prepare("UPDATE pro_fx_refresh SET next_at=? WHERE id=1 AND next_at<=? RETURNING id").bind(lease,stamp).first();
 if(!claim)return false;
 try {
  const r=await fetcher("https://api.frankfurter.dev/v2/rates?base=MAD&quotes=EUR,USD,GBP,CAD,CHF,AED,SAR",{signal:AbortSignal.timeout(12000)});
  if(!r.ok)throw new Error("FX_SOURCE");
  const rows=await r.json();
  if(!Array.isArray(rows))throw new Error("FX_FORMAT");
  const valid=rows.filter(x=>x.base==="MAD"&&currencies.includes(x.quote)&&x.quote!=="MAD"&&validRateDate(x.date,now)&&rateScaled(x.rate)!==null);
  if(new Set(valid.map(x=>x.quote)).size!==currencies.length-1)throw new Error("FX_INCOMPLETE");
  await db.batch(valid.map(x=>db.prepare("INSERT OR IGNORE INTO pro_fx_rates(base,quote,rate_scaled,rate_date,source,fetched_at) VALUES('MAD',?,?,?,?,?)")
    .bind(x.quote,rateScaled(x.rate),x.date,"Frankfurter / official reference rates",stamp)));
  return true;
 } catch {
  await db.prepare("UPDATE pro_fx_refresh SET next_at=? WHERE id=1 AND next_at=?").bind(new Date(now+15*60000).toISOString(),lease).run();
  return false;
 }
}
export async function proPrices(db,currency,now=Date.now()) {
 if(!validCurrency(currency))throw new Error("FX_CURRENCY");
 const products=(await db.prepare("SELECT * FROM pro_price_reference WHERE approval!='archived' ORDER BY rowid").all()).results;
 const rate=currency==="MAD"?{rate_scaled:100000000,rate_date:null,source:"MAD"}:
  await db.prepare("SELECT rate_scaled,rate_date,source FROM pro_fx_rates WHERE base='MAD' AND quote=? ORDER BY rate_date DESC LIMIT 1").bind(currency).first();
 const usable=rate&&(currency==="MAD"||validRateDate(rate.rate_date,now));
 return {currency,rate:usable?rate:null,products:products.map(p=>({...p,
  display_minor:usable?convertMadMinor(p.amount_mad_minor,rate.rate_scaled):null,
  display_max_minor:usable&&p.max_mad_minor?convertMadMinor(p.max_mad_minor,rate.rate_scaled):null}))};
}
