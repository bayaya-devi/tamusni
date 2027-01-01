import { requireAdmin, requireContributor } from "./_lib/auth.js";
import { locales, publicResponse, roleResponse } from "./_lib/public-frontend.js";

const preferredLocale=request=>{
  const language=(request.headers.get('accept-language')||'fr').split(',')[0].split('-')[0].toLowerCase();
  return locales.includes(language)?language:'fr';
};

export async function onRequest(context){
  const requestUrl=new URL(context.request.url);
  const pathname=requestUrl.pathname;
  const readable=context.request.method==='GET'||context.request.method==='HEAD';
  const canonicalOrigin=(context.env.PUBLIC_SITE_URL||'').replace(/\/$/,'');
  const canonicalHost=canonicalOrigin?new URL(canonicalOrigin).host:'';

  // Preserve every public legacy URL while keeping it out of duplicate indexes.
  // API writes intentionally stay on their original host during a cutover.
  if(readable&&canonicalHost&&requestUrl.host!==canonicalHost){
    return Response.redirect(new URL(`${pathname}${requestUrl.search}`,canonicalOrigin),308);
  }

  if(readable&&pathname.endsWith('/index.html'))return Response.redirect(new URL(pathname.slice(0,-10)||'/',requestUrl.origin),308);
  if(readable&&(pathname==='/'||pathname==='/index.html'))return Response.redirect(new URL(`/${preferredLocale(context.request)}/`,requestUrl.origin),302);

  const localizedRole=pathname.match(/^\/(fr|ar|en|es|pt)\/(admin|contributeur)\/?$/);
  if(readable&&localizedRole){
    const [,locale,area]=localizedRole;
    if(!pathname.endsWith('/'))return Response.redirect(new URL(`${pathname}/${requestUrl.search}`,requestUrl.origin),308);
    const session=area==='admin'?await requireAdmin(context):await requireContributor(context);
    if(!session)return Response.redirect(new URL(`/${locale}/connexion/?next=${encodeURIComponent(pathname)}`,requestUrl.origin),302);
    return roleResponse(locale,area==='admin'?'ADMIN':'CONTRIBUTOR',session,requestUrl.origin);
  }

  if(readable&&(pathname==='/admin/'||pathname==='/admin')){
    const session=await requireAdmin(context);
    const locale=preferredLocale(context.request);
    if(!session)return Response.redirect(new URL(`/${locale}/connexion/?next=${encodeURIComponent(`/${locale}/admin/`)}`,requestUrl.origin),302);
    return Response.redirect(new URL(`/${locale}/admin/${requestUrl.search}`,requestUrl.origin),308);
  }
  if(readable&&(pathname==='/contributeur/'||pathname==='/contributeur')){
    const session=await requireContributor(context);
    const locale=preferredLocale(context.request);
    if(!session)return Response.redirect(new URL(`/${locale}/connexion/?next=${encodeURIComponent(`/${locale}/contributeur/`)}`,requestUrl.origin),302);
    return Response.redirect(new URL(`/${locale}/contributeur/${requestUrl.search}`,requestUrl.origin),308);
  }

  if(readable){
    const match=pathname.match(/^\/(fr|ar|en|es|pt)(?:\/(.*))?$/);
    if(match){
      const locale=match[1];const rest=match[2]||'';
      const path=rest&&!rest.endsWith('/')?`${rest}/`:rest;
      if(rest&&!rest.endsWith('/')&&!rest.includes('.'))return Response.redirect(new URL(`/${locale}/${path}${requestUrl.search}`,requestUrl.origin),308);
      let rendered;
      try {rendered=await cachedPublicPage(context,locale,path,()=>publicResponse(context,locale,path));}
      catch(error) {
        if(!String(error?.message||error).includes('D1_'))throw error;
        const message={fr:'Service temporairement indisponible. Réessayez dans quelques instants.',en:'Service temporarily unavailable. Please try again shortly.',ar:'الخدمة غير متاحة مؤقتًا. يرجى المحاولة مرة أخرى قريبًا.',es:'Servicio temporalmente no disponible. Inténtalo de nuevo en unos instantes.',pt:'Serviço temporariamente indisponível. Tente novamente em breve.'}[locale];
        return new Response('TAMUSNI — '+message,{
          status:503,headers:{'Content-Type':'text/plain; charset=utf-8','Cache-Control':'no-store','Retry-After':'60'}});
      }
      if(rendered)return rendered;
    }
    const legacy=pathname.match(/^\/(intelligence-artificielle|innovation|robotique|cybersecurite|espace|articles\/[^/]+|a-propos|contact|methodologie-editoriale|politique-ia|politique-corrections|mentions-legales|confidentialite|cookies|conditions-utilisation|mon-espace|business(?:\/espace)?)\/?$/);
    if(legacy){
      const requestedLocale=requestUrl.searchParams.get('lang');
      const locale=locales.includes(requestedLocale)?requestedLocale:'fr';
      const target=new URL(`/${locale}/${legacy[1]}/`,requestUrl.origin);
      for(const [key,value] of requestUrl.searchParams)if(key!=='lang')target.searchParams.set(key,value);
      return Response.redirect(target,308);
    }
    if(pathname==='/connexion/'||pathname==='/inscription/')return publicResponse(context,'fr',pathname.slice(1));
    if(pathname==='/compte/')return Response.redirect(new URL('/fr/mon-espace/',requestUrl.origin),308);
    if(pathname==='/mot-de-passe-oublie/')return Response.redirect(new URL('/fr/connexion/',requestUrl.origin),308);
    if(pathname==='/reinitialiser-mot-de-passe/'||pathname==='/verifier-email/')return Response.redirect(new URL(`/fr${pathname}${requestUrl.search}`,requestUrl.origin),308);
    if(pathname==='/forums/'||pathname==='/recherche/'||pathname==='/404.html'||pathname==='/500.html')return publicResponse(context,'fr',pathname.slice(1));
  }

  const response=await context.next();
  if(!response.headers.get('content-type')?.includes('text/html'))return response;
  const headers=new Headers(response.headers);
  headers.set('Strict-Transport-Security','max-age=31536000');
  return new Response(response.body,{status:response.status,statusText:response.statusText,headers});
}
import { cachedPublicPage } from "./_lib/public-page-cache.js";
