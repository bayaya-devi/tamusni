// Never share account, API, or authenticated responses.
export function publicPageCacheEligible(request,locale,path) {
  if(request.method!=="GET"||request.headers.has("cookie")||request.headers.has("authorization")||new URL(request.url).search)return false;
  return path===""||/^(?:intelligence-artificielle|innovation|robotique|cybersecurite|espace)\/$/.test(path)||
    /^articles\/[a-z0-9][a-z0-9-]*\/$/.test(path);
}
export async function cachedPublicPage(context,locale,path,render,cache=globalThis.caches?.default) {
  if(!cache||!publicPageCacheEligible(context.request,locale,path))return render();
  const url=new URL(context.request.url);url.pathname="/__tamusni_public_cache/v1"+url.pathname;
  const key=new Request(url.toString());
  try {
    const hit=await cache.match(key);
    if(hit){const headers=new Headers(hit.headers);headers.set("Cache-Control","private, no-store");return new Response(hit.body,{status:hit.status,headers});}
  } catch {}
  const response=await render();
  if(response?.status===200&&response.headers.get("content-type")?.includes("text/html")&&!response.headers.has("set-cookie")&&context.waitUntil) {
    const copy=response.clone(),headers=new Headers(copy.headers);headers.set("Cache-Control","public, max-age=120");
    context.waitUntil(cache.put(key,new Response(copy.body,{status:200,headers})).catch(()=>{}));
  }
  return response;
}
