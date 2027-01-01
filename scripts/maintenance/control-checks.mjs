import { lookup } from "node:dns/promises";
import { isIP } from "node:net";

export function textIssues(record) {
  const text=record.text;
  if (!text || !String(text.title||"").trim() || !String(text.body||"").trim()) return ["missing_translation_or_text"];
  const value=[text.title,text.excerpt,text.summary,text.body].join("\n"), issues=[];
  if (/[\uFFFD\u0000-\u0008\u000B\u000C\u000E-\u001F]/u.test(value)) issues.push("encoding");
  if (/(?:^|\n)\s*#{1,6}\s|\*\*[^*\n]+\*\*|&nbsp;|&amp;(?:amp|nbsp);/u.test(value)) issues.push("markup_review");
  const letters=value.replace(/https?:\/\/\S+|`[^`]*`/gu,"");
  const scripts={ar:/[\u0600-\u06ff]/u,fr:/[A-Za-zÀ-ÿ]/u,en:/[A-Za-z]/u,es:/[A-Za-zÁ-ü]/u,pt:/[A-Za-zÀ-ÿ]/u};
  if (!scripts[record.locale].test(text.title+" "+text.body)) issues.push("language_review");
  if (record.locale==="ar" && /\b(?:the|with|from)\s+(?:the|a|an)\s+[a-z]{3,}/i.test(letters)) issues.push("arabic_review");
  const numbers=s=>[...String(s||"").matchAll(/\b\d+(?:[.,]\d+)*\b/g)].map(m=>m[0]);
  if (record.locale!==record.sourceLanguage && numbers(record.source.body).some(n=>!numbers(text.body).includes(n))) issues.push("numbers_review");
  return issues;
}
function publicAddress(address) {
  if (isIP(address)===6) return /^[23][0-9a-f]{3}:/i.test(address);
  if (isIP(address)!==4) return false;
  const [a,b]=address.split(".").map(Number);
  return a!==0&&a!==10&&a!==127&&a<224&&!(a===169&&b===254)&&!(a===172&&b>=16&&b<=31)&&!(a===192&&b===168)&&!(a===100&&b>=64&&b<=127)&&!(a===198&&(b===18||b===19));
}
export async function checkPublicLink(input) {
  let url;
  try {
    url=new URL(input,"https://tamusni.science");
    for (let i=0;i<4;i++) {
      if(url.protocol!=="https:"||url.username||url.password||url.port) return "unsafe_url";
      const addresses=await lookup(url.hostname,{all:true});
      if(!addresses.length||addresses.some(a=>!publicAddress(a.address))) return "unsafe_url";
      const r=await fetch(url,{method:"HEAD",redirect:"manual",signal:AbortSignal.timeout(12000)});
      if(r.status>=300&&r.status<400&&r.headers.get("location")) {url=new URL(r.headers.get("location"),url);continue;}
      if(r.status===405) return "head_unsupported";
      return r.ok?null:"http_"+r.status;
    }
    return "redirect_limit";
  } catch {return "unavailable";}
}
