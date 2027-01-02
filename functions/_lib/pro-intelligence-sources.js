// Fixed, reviewed feeds only. Never fetch a URL supplied by a customer or a feed item.
export const intelligenceFeeds = Object.freeze([
  {id:"nist-it", publisher:"NIST", url:"https://www.nist.gov/news-events/information%20technology/rss.xml", locale:"en", hosts:["www.nist.gov","nist.gov"]},
  {id:"nist-news", publisher:"NIST", url:"https://www.nist.gov/news-events/news/rss.xml", locale:"en", hosts:["www.nist.gov","nist.gov"]},
  {id:"nasa-science", publisher:"NASA Science", url:"https://science.nasa.gov/feed/", locale:"en", hosts:["science.nasa.gov","www.nasa.gov","nasa.gov"]},
  {id:"esa-fr", publisher:"ESA", url:"https://www.esa.int/fr/rss/france.rss", locale:"fr", hosts:["www.esa.int"]},
  {id:"wipo-press", publisher:"OMPI", url:"https://www.wipo.int/pressroom/en/rss.xml", locale:"en", hosts:["www.wipo.int"]},
  {id:"wipo-publications", publisher:"OMPI", url:"https://www.wipo.int/rss/publications.xml", locale:"en", hosts:["www.wipo.int"]},
  ...["fr","ar","es","pt"].map(locale=>({id:"un-"+locale,publisher:"ONU Info",locale,
    url:"https://news.un.org/feed/subscribe/"+locale+"/news/all/rss.xml",hosts:["news.un.org"]}))
]);

function decode(value) {
  return value.replace(/<!\[CDATA\[([\s\S]*?)\]\]>/g,"$1")
    .replace(/&#(x[\da-f]+|\d+);/gi,(_,n)=>{
      const point=n[0].toLowerCase()==="x"?parseInt(n.slice(1),16):Number(n);
      return point>0&&point<=0x10ffff&&!(point>=0xd800&&point<=0xdfff)?String.fromCodePoint(point):"";
    }).replace(/&(amp|lt|gt|quot|apos|nbsp|#39);/g,(_,n)=>({amp:"&",lt:"<",gt:">",quot:'"',apos:"'",nbsp:" ","#39":"'"}[n]));
}
function plain(value) {
  return decode(value).replace(/<[^>]*>/g," ").replace(/[\u0000-\u001f\u007f]/g," ").replace(/\s+/g," ").trim();
}
function field(item,name) {
  return item.match(new RegExp("<"+name+"(?:\\s[^>]*)?>([\\s\\S]*?)</"+name+">","i"))?.[1]||"";
}
export function parseIntelligenceFeed(xml,feed) {
  if(typeof xml!=="string"||xml.length>600000||/<!DOCTYPE|<!ENTITY/i.test(xml))return [];
  const rows=[];
  for(const match of xml.matchAll(/<item(?:\s[^>]*)?>([\s\S]*?)<\/item>/gi)) {
    const item=match[1],title=plain(field(item,"title")).slice(0,240),link=decode(field(item,"link")).trim();
    const date=Date.parse(plain(field(item,"pubDate")));
    let url;try{url=new URL(link);}catch{continue;}
    if(!title||!Number.isFinite(date)||url.protocol!=="https:"||url.username||url.password||!feed.hosts.includes(url.hostname))continue;
    url.hash="";
    rows.push({title,url:url.href,publisher:feed.publisher,sourceId:feed.id,language:feed.locale,
      date:new Date(date).toISOString(),searchText:plain(field(item,"description")).slice(0,3000)});
    if(rows.length===100)break;
  }
  return rows;
}
async function limitedText(response) {
  const reader=response.body?.getReader();if(!reader)throw new Error("EMPTY_FEED");
  const decoder=new TextDecoder(),chunks=[];let size=0;
  try{for(;;){const {value,done}=await reader.read();if(done)break;size+=value.byteLength;
    if(size>600000)throw new Error("FEED_TOO_LARGE");chunks.push(decoder.decode(value,{stream:true}));}
    chunks.push(decoder.decode());return chunks.join("");
  } finally {await reader.cancel().catch(()=>{});}
}
export async function fetchIntelligenceSignals(fetcher=fetch) {
  const results=await Promise.all(intelligenceFeeds.map(async feed=>{
    try{
      const r=await fetcher(feed.url,{redirect:"error",signal:AbortSignal.timeout(12000)});
      if(!r.ok)throw new Error("FEED_HTTP");
      const xml=await limitedText(r);
      if(!/<rss[\s>]/i.test(xml))throw new Error("FEED_FORMAT");
      const rows=parseIntelligenceFeed(xml,feed);
      if(!rows.length)throw new Error("FEED_EMPTY");
      return {ok:true,locale:feed.locale,rows};
    }catch{return {ok:false,locale:feed.locale,rows:[]};}
  }));
  const unique=new Map();
  for(const row of results.flatMap(r=>r.rows))if(!unique.has(row.url))unique.set(row.url,row);
  return {rows:[...unique.values()],available:results.filter(r=>r.ok).length,total:results.length,
    languages:[...new Set(results.filter(r=>r.ok).map(r=>r.locale))]};
}
export function selectIntelligenceSignals(rows,criteria,from,to) {
  const start=Date.parse(from),end=Date.parse(to);
  return rows.flatMap(r=>{
    const date=Date.parse(r.date);
    if(!criteria.languages.includes(r.language)||date<=start||date>end)return [];
    const text=(r.title+" "+r.searchText).toLocaleLowerCase("en");
    const matched=criteria.terms.filter(term=>text.includes(term.toLocaleLowerCase("en")));
    if(!matched.length)return [];
    // Store a link and match rationale, never the publisher's article body.
    return [{title:r.title,source:r.url,publisher:r.publisher,language:r.language,date:r.date,matched}];
  }).sort((a,b)=>b.date.localeCompare(a.date)).slice(0,40);
}
