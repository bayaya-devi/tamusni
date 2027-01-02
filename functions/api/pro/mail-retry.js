import { refreshProRates } from "../../_lib/pro-fx.js";
import { drainProMail } from "../../_lib/pro-mail.js";
import { runProWatches } from "../../_lib/pro-watch.js";
import { json } from "../../_lib/auth.js";
export async function onRequestPost({request,env}) {
 const supplied=request.headers.get("Authorization")||"";
 if(!env.MAINTENANCE_RUN_TOKEN||supplied!=="Bearer "+env.MAINTENANCE_RUN_TOKEN)return json({error:"Unauthorized"},401);
 try{const mail=await drainProMail(env),watches=await runProWatches(env),fxRefreshed=await refreshProRates(env.DB);return json({ok:true,...mail,watches,fxRefreshed});}
 catch{console.error("pro_mail_drain_failed");return json({error:"Unavailable"},503);}
}
