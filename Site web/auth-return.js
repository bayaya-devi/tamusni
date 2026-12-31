(function(){
  const key='tamusni:auth-return';
  const match=location.pathname.match(/^\/(fr|ar|en|es|pt)\/(connexion|inscription)\//);
  if(match){
    const next=new URLSearchParams(location.search).get('next');
    if(next&&/^\/(fr|ar|en|es|pt)\/articles\/[a-z0-9-]+\/#comments-title$/.test(next)){
      try{sessionStorage.setItem(key,JSON.stringify({path:next,time:Date.now()}));}catch{}
    }
  }
  if(/^\/(fr|ar|en|es|pt)\/(mon-espace|admin|contributeur|business\/espace)\//.test(location.pathname)){
    (async()=>{try{
      const saved=JSON.parse(sessionStorage.getItem(key)||'null');
      if(!saved||Date.now()-saved.time>=3600000||!/^\/(fr|ar|en|es|pt)\/articles\/[a-z0-9-]+\/#comments-title$/.test(saved.path)){sessionStorage.removeItem(key);return;}
      const response=await fetch('/api/auth/session',{credentials:'same-origin'});
      if(response.ok){sessionStorage.removeItem(key);location.replace(saved.path);}
    }catch{}})();
  }
})();
