(() => {
 const root=document.getElementById("pro-portal"); if(!root)return;
 const t=JSON.parse(document.getElementById("pro-copy").textContent), locale=document.documentElement.lang;
 const ui=document.getElementById("pro-ui"), catalog=document.getElementById("pro-catalog"), status=document.getElementById("pro-status");
 const node=(tag,text)=>{const e=document.createElement(tag);if(text!==undefined)e.textContent=text;return e;};
 const button=(label,fn)=>{const b=node("button",label);b.type="button";b.onclick=()=>run(fn);return b;};
 const message=m=>{status.textContent=m;};
 async function api(path,data) {
  const r=await fetch("/api/pro/"+path,{method:data===undefined?"GET":"POST",credentials:"same-origin",headers:data===undefined?{}:{"Content-Type":"application/json"},...(data===undefined?{}:{body:JSON.stringify({...data,locale})})});
  const v=await r.json().catch(()=>({})); if(!r.ok)throw Object.assign(new Error("request"),{response:v});return v;
 }
 async function run(fn){try{await fn();}catch{message(t[26]);}}
 let account=null,siteKey="",widget=null,turnstilePromise=null;
 const auth=async(action,data)=>api("auth/"+action,data);
 const field=(form,label,name,type="text",options=null)=>{
  const l=node("label",label), input=node(options?"select":"input");input.name=name;input.required=true;
  if(options)for(const [value,title] of options){const o=node("option",title);o.value=value;input.append(o);}
  else {input.type=type;if(type==="password"){input.minLength=12;input.maxLength=128;input.autocomplete="current-password";} if(type==="email")input.autocomplete="email";}
  l.append(input);form.append(l);return input;
 };
 const form=(title,handler)=>{const f=node("form");f.append(node("h3",title));f.onsubmit=e=>{e.preventDefault();const b=f.querySelector('[type=submit]');if(b)b.disabled=true;run(async()=>{try{await handler(Object.fromEntries(new FormData(f)),f);}finally{if(b)b.disabled=false;}});};return f;};
 const submit=(f,label=t[14])=>{const b=node("button",label);b.type="submit";f.append(b);};
 const clear=()=>{if(widget!==null&&window.turnstile){try{window.turnstile.remove(widget);}catch{}widget=null;}ui.replaceChildren();message("");};
 async function captcha(f){
  if(!siteKey)return;
  const box=node("div");f.append(box);
  if(!turnstilePromise)turnstilePromise=new Promise((resolve,reject)=>{const s=node("script");s.src="https://challenges.cloudflare.com/turnstile/v0/api.js?render=explicit";s.onload=resolve;s.onerror=reject;document.head.append(s);});
  await turnstilePromise;if(box.isConnected)widget=window.turnstile.render(box,{sitekey:siteKey});
 }
 function token(){return widget!==null?window.turnstile?.getResponse(widget)||"":"";}
 function authPage(mode){
  clear();const actions=node("div");actions.className="pro-actions";
  for(const [key,label] of [["login",t[3]],["register",t[2]],["forgot",t[23]]])if(key!==mode)actions.append(button(label,()=>authPage(key)));
  ui.append(actions);
  const f=form(mode==="login"?t[3]:mode==="register"?t[2]:t[23],async(data)=>{
   if(mode!=="login")data.turnstileToken=token();
   if(mode==="register")data.termsAccepted=data.termsAccepted==="on";
   try{await auth(mode,data);}catch(e){if(mode==="login"&&e.response?.mfaRequired){if(!f.elements.code){const code=field(f,t[22],"code");code.inputMode="numeric";code.pattern="[0-9]{6}";}message(t[21]);return;}throw e;}
   if(mode==="login"){await initialize();return;} authPage("login");message(t[28]);
  });
  if(mode==="register"){field(f,t[7],"name");field(f,t[8],"profileType","text",[["individual",t[9]],["company",t[10]],["education",t[11]],["institution",t[12]],["advertiser",t[13]]]);}
  field(f,t[5],"email","email");if(mode!=="forgot"){const p=field(f,t[6],"password","password");if(mode==="register")p.autocomplete="new-password";}
  if(mode==="register"){const l=node("label");l.className="pro-check";const c=node("input");c.type="checkbox";c.name="termsAccepted";c.required=true;l.append(c,node("span",t[30]));f.append(l);const a=node("a",t[29]);a.href="/"+locale+"/conditions-utilisation/";f.append(a);}
  ui.append(f);if(mode!=="login")run(()=>captcha(f));submit(f,mode==="forgot"?t[24]:t[14]);
 }
 function linkPage(purpose,secret){
  clear();const f=form(t[40],async d=>{
   if(purpose==="invite")await api("accept-invite",{token:secret});
   else if(purpose==="reset")await auth("reset",{token:secret,password:d.password});
   else if(purpose==="change")await auth("change-confirm",{token:secret});
   else if(purpose==="verify")await auth("verify",{token:secret,password:d.password});
   else throw new Error();
   await initialize();message(t[25]);
  });
  if(purpose==="reset"||purpose==="verify"){const p=field(f,t[6],"password","password");p.autocomplete="new-password";}
  if(purpose==="invite"&&!account){authPage("login");message(t[48]);sessionStorage.setItem("pro-invite",secret);return;}
  submit(f,t[25]);ui.append(f);
 }
 const terms={
 fr:{pending:"En attente",verified:"Vérifiée",suspended:"Suspendue",active:"Actif",paid:"Payé",cancelled:"Annulé",created:"Créé",submitted:"Soumis",quoted:"Devis disponible",accepted:"Accepté",review:"À vérifier",approved:"Approuvé",rejected:"Refusé",owner:"Responsable",manager:"Gestionnaire",member:"Membre",student:"Étudiant",teacher:"Enseignant"},
 en:{pending:"Pending",verified:"Verified",suspended:"Suspended",active:"Active",paid:"Paid",cancelled:"Cancelled",created:"Created",submitted:"Submitted",quoted:"Quoted",accepted:"Accepted",review:"In review",approved:"Approved",rejected:"Rejected",owner:"Owner",manager:"Manager",member:"Member",student:"Student",teacher:"Teacher"},
 ar:{pending:"قيد الانتظار",verified:"تم التحقق",suspended:"موقوف",active:"نشط",paid:"مدفوع",cancelled:"ملغى",created:"تم الإنشاء",submitted:"مُرسل",quoted:"عرض سعر",accepted:"مقبول",review:"قيد المراجعة",approved:"موافق عليه",rejected:"مرفوض",owner:"مسؤول",manager:"مدير",member:"عضو",student:"طالب",teacher:"أستاذ"},
 es:{pending:"Pendiente",verified:"Verificada",suspended:"Suspendida",active:"Activo",paid:"Pagado",cancelled:"Cancelado",created:"Creado",submitted:"Enviado",quoted:"Presupuestado",accepted:"Aceptado",review:"En revisión",approved:"Aprobado",rejected:"Rechazado",owner:"Responsable",manager:"Gestor",member:"Miembro",student:"Estudiante",teacher:"Docente"},
 pt:{pending:"Pendente",verified:"Verificada",suspended:"Suspensa",active:"Ativo",paid:"Pago",cancelled:"Cancelado",created:"Criado",submitted:"Enviado",quoted:"Orçamentado",accepted:"Aceite",review:"Em revisão",approved:"Aprovado",rejected:"Recusado",owner:"Responsável",manager:"Gestor",member:"Membro",student:"Estudante",teacher:"Docente"}
 };
 const local=v=>terms[locale][v]||v;
 const serviceNames={premium:"TAMUSNI Premium",business:"TAMUSNI Business",campus:"TAMUSNI Campus",intelligence:"TAMUSNI Intelligence",advertising:{fr:"Publicité directe",en:"Direct advertising",ar:"الإعلانات المباشرة",es:"Publicidad directa",pt:"Publicidade direta"}[locale],sponsored:{fr:"Article sponsorisé",en:"Sponsored article",ar:"مقال برعاية",es:"Artículo patrocinado",pt:"Artigo patrocinado"}[locale]};
 const quoteLabels={fr:["Montant en centimes EUR","Licences","Durée en jours"],en:["Amount in EUR cents","Licences","Duration in days"],ar:["المبلغ بالسنت الأوروبي","التراخيص","المدة بالأيام"],es:["Importe en céntimos EUR","Licencias","Duración en días"],pt:["Valor em cêntimos EUR","Licenças","Duração em dias"]}[locale];
 const currencyLabels={fr:["Devise d’affichage","Prix de référence","Proposé · non disponible à l’achat","Facturation","Taux indisponible","Mois","Année","Étudiant"],en:["Display currency","Reference price","Proposed · not available to purchase","Billed in","Rate unavailable","Month","Year","Student"],ar:["عملة العرض","السعر المرجعي","مقترح · غير متاح للشراء","عملة الفوترة","السعر غير متاح","شهر","سنة","طالب"],es:["Moneda de visualización","Precio de referencia","Propuesto · no disponible para compra","Facturación","Tipo no disponible","Mes","Año","Estudiante"],pt:["Moeda de apresentação","Preço de referência","Proposto · indisponível para compra","Faturação","Taxa indisponível","Mês","Ano","Estudante"]}[locale];
 const money=(n,c)=>new Intl.NumberFormat(locale,{style:"currency",currency:c}).format(n/100);
 const documentLabel=({fr:"Télécharger le PDF",en:"Download PDF",ar:"تنزيل PDF",es:"Descargar PDF",pt:"Descarregar PDF"})[locale];
 function documentLink(type,id){const a=node("a",documentLabel);a.href="/api/pro/document?"+new URLSearchParams({type,id,locale});return a;}
 let displayCurrency=localStorage.getItem("tamusni-pro-currency")||"";
 async function loadCatalog(){
  const params=displayCurrency?"?currency="+encodeURIComponent(displayCurrency):"";
  const [data,pricing]=await Promise.all([api("catalog"),api("pricing"+params)]);
  displayCurrency=pricing.currency;catalog.replaceChildren();
  const label=node("label",currencyLabels[0]),select=node("select");
  for(const code of ["MAD","EUR","USD","GBP","CAD","CHF","AED","SAR"]){const option=node("option",code);option.value=code;select.append(option);}
  select.value=displayCurrency;label.append(select);catalog.append(label);
  select.onchange=()=>run(async()=>{displayCurrency=select.value;localStorage.setItem("tamusni-pro-currency",displayCurrency);
   if(account)await api("pricing",{action:"preference",currency:displayCurrency});await loadCatalog();});
  for(const ref of pricing.products){
   const card=node("div");card.className="pro-item";
   const title=serviceNames[ref.service]+(ref.id==="premium-student"?" · "+currencyLabels[7]:ref.seats>1?" · "+ref.seats:"");
   const referenceRange=money(ref.amount_mad_minor,"MAD")+(ref.max_mad_minor?" – "+money(ref.max_mad_minor,"MAD"):"");
   card.append(node("h3",title),node("p",currencyLabels[1]+" · "+referenceRange+(ref.interval_unit==="once"?"":" / "+currencyLabels[ref.interval_unit==="month"?5:6])));
   if(pricing.currency!=="MAD")card.append(node("p",ref.display_minor===null?currencyLabels[4]:"≈ "+money(ref.display_minor,pricing.currency)+(ref.display_max_minor?" – "+money(ref.display_max_minor,pricing.currency):"")));
   const p=data.products.find(x=>x.reference_price_id===ref.id&&x.reference_mad_minor===ref.amount_mad_minor);
   if(ref.approval==="proposed")card.append(node("p",currencyLabels[2]));
   if(!p&&!ref.quote_only)card.append(node("p",({fr:"Achat temporairement indisponible",en:"Purchase temporarily unavailable",ar:"الشراء غير متاح مؤقتًا",es:"Compra temporalmente no disponible",pt:"Compra temporariamente indisponível"})[locale]));
   if(ref.id==="premium-student")card.append(button(({fr:"Demander la vérification étudiante",en:"Request student verification",ar:"طلب التحقق من صفة الطالب",es:"Solicitar verificación de estudiante",pt:"Pedir verificação de estudante"})[locale],async()=>{
    if(!account){authPage("login");message(t[48]);return;}
    await api("student-request",{});message(t[27]);
   }));
   if(ref.quote_only)card.append(button(t[18],()=>{if(!account){authPage("login");message(t[48]);return;}return requestForm(ref.service);}));
   if(p&&!ref.quote_only){
    card.append(node("p",currencyLabels[3]+" "+money(p.amount_minor,p.currency)+" / "+currencyLabels[p.interval_unit==="month"?5:6]));
    card.append(button(t[49],async()=>{
     if(!account){authPage("login");message(t[48]);return;}
     const f=form(t[49],async d=>{const result=await api("checkout",{productId:p.id,organizationId:d.organizationId||"",nonce:crypto.randomUUID()});location.assign(result.approvalUrl);});
     if(p.service!=="premium")field(f,t[20],"organizationId");submit(f,t[49]);ui.prepend(f);
    }));
   }
   catalog.append(card);
  }
  if(pricing.rate?.rate_date)catalog.append(node("small","Frankfurter · "+pricing.rate.rate_date));
  const sponsored=await api("sponsored-list");
  for(const item of sponsored.items){const a=node("a",item.title);a.href="/"+locale+"/pro/sponsorise/"+encodeURIComponent(item.id)+"/";const p=node("p");p.append(a);catalog.append(p);}
  catalog.append(button(t[18],()=>{if(!account){authPage("login");message(t[48]);return;}requestForm();}));
 }
 async function requestForm(service){
  const f=form(t[18],async d=>{await api("request",d);message(t[27]);f.remove();});
  const serviceField=field(f,t[16],"service","text",Object.entries(serviceNames));if(typeof service==="string"&&service in serviceNames)serviceField.value=service;
  const data=await api("dashboard"),orgs=data.organizations.filter(o=>["owner","manager"].includes(o.role));
  const org=field(f,t[20],"organizationId","text",[["","—"],...orgs.map(o=>[o.id,o.name])]);org.required=false;
  const l=node("label",t[19]),v=node("textarea");v.name="brief";v.required=true;v.minLength=30;v.maxLength=5000;l.append(v);f.append(l);submit(f,t[14]);ui.prepend(f);
 }
 function section(title){const d=node("details");d.append(node("summary",title));ui.append(d);return d;}
 function actionForm(parent,title,fields,action,transform=d=>d){
  const f=form(title,async d=>{await action(transform(d));message(t[27]);await dashboard();});for(const [label,name,type,options] of fields)field(f,label,name,type,options);submit(f,t[14]);parent.append(f);
 }
 async function dashboard(){
  clear();ui.append(node("p",account.name));
  const actions=node("div");actions.className="pro-actions";actions.append(button(t[15],async()=>{await auth("logout",{});account=null;authPage("login");}),button(t[53],async()=>{await auth("logout-all",{password:prompt(t[39])||""});account=null;authPage("login");}));ui.append(actions);
  if(!account.mfaEnabled){
   const f=form(t[21],async d=>{const r=await auth("mfa-start",d);const g=form(t[25],async v=>{await auth("mfa-confirm",{...v,token:r.token,password:d.password});await initialize();});g.append(node("code",r.secret));field(g,t[22],"code").inputMode="numeric";submit(g,t[25]);f.replaceWith(g);});
   field(f,t[39],"password","password");submit(f,t[38]);ui.append(f);
  }
  if(!account.platformAdmin&&account.mfaVerified){
   const availability=await api("admin-available");
   if(availability.available)ui.append(button(({fr:"Activer l’accès administrateur Pro",en:"Enable Pro administrator access",ar:"تفعيل إدارة برو",es:"Activar acceso de administrador Pro",pt:"Ativar acesso de administrador Pro"})[locale],async()=>{
     if(confirm(t[25])){await api("admin-link",{});await initialize();}
   }));
  }
  const data=await api("dashboard");
  const org=section(t[20]);for(const o of data.organizations){
   const row=node("div");row.className="pro-item";row.append(node("strong",o.name+" · "+local(o.verification)));
   row.append(button(t[32],async()=>{
    const detail=await api("members?organizationId="+encodeURIComponent(o.id));
    const list=node("div");for(const m of detail.members)list.append(node("p",m.name+" · "+local(m.role)));row.append(list);
    for(const op of ["seat","revoke-seat"]){
     const f=form(op==="seat"?t[34]:t[35],async d=>{await api(op,{...d,organizationId:o.id});await dashboard();});
     field(f,t[32],"entitlementId","text",Array.from(new Map(detail.licenses.map(x=>[x.id,[x.id,x.id]])).values()));
     field(f,t[7],"accountId","text",detail.members.map(m=>[m.id,m.name]));submit(f);row.append(f);
    }
   }));
   const f=form(t[33],async d=>{await api("invite",{...d,organizationId:o.id});message(t[27]);f.reset();});field(f,t[5],"email","email");field(f,t[8],"role","text",[["member",t[9]],["manager",t[12]],["student",({fr:"Étudiant",ar:"طالب",en:"Student",es:"Estudiante",pt:"Estudante"})[locale]],["teacher",({fr:"Enseignant",ar:"أستاذ",en:"Teacher",es:"Docente",pt:"Docente"})[locale]]]);submit(f,t[33]);row.append(f);
   row.append(button(({fr:"Campagnes",en:"Campaigns",ar:"الحملات",es:"Campañas",pt:"Campanhas"})[locale],async()=>{
    const info=await api("campaigns?organizationId="+encodeURIComponent(o.id)),block=node("div");row.append(block);
    for(const c of info.campaigns)block.append(node("p",c.title+" · "+local(c.status)+" · "+c.impressions+" / "+c.clicks));
    const paid=data.orders.filter(x=>x.organization_id===o.id&&x.status==="paid"&&x.environment==="live");
    if(!paid.length)return;
    const f=form(({fr:"Soumettre une campagne",en:"Submit campaign",ar:"إرسال حملة",es:"Enviar campaña",pt:"Enviar campanha"})[locale],async d=>{
      await api("campaign",{...d,organizationId:o.id,startsAt:new Date(d.start).toISOString(),endsAt:new Date(d.end).toISOString()});message(t[27]);await dashboard();
    });
    field(f,t[44],"orderId","text",paid.map(x=>[x.id,x.label]));field(f,t[7],"title");
    field(f,"HTTPS URL","destinationUrl","url");field(f,"HTTPS URL (image)","imageUrl","url").required=false;
    field(f,({fr:"Début",en:"Start",ar:"البداية",es:"Inicio",pt:"Início"})[locale],"start","datetime-local");
    field(f,({fr:"Fin",en:"End",ar:"النهاية",es:"Fin",pt:"Fim"})[locale],"end","datetime-local");
    const label=node("label",t[19]),body=node("textarea");body.name="description";body.minLength=30;body.maxLength=12000;body.required=true;label.append(body);f.append(label);submit(f);block.append(f);
   }));
   row.append(button("TAMUSNI Intelligence",async()=>{
    const info=await api("reports?organizationId="+encodeURIComponent(o.id));
    const block=node("div");row.append(block);
    for(const r of info.reports){const data=JSON.parse(r.body),details=node("details");details.append(node("summary",new Intl.DateTimeFormat(locale).format(new Date(r.created_at))),documentLink("intelligence",r.id));
     for(const item of data.matches){const p=node("p");if(/^https:\/\//i.test(item.source)){const source=node("a",item.title);source.href=item.source;source.rel="noopener noreferrer";p.append(source,document.createTextNode(" · "+item.publisher+" · "+item.date.slice(0,10)));}details.append(p);}
     if(!data.matches.length)details.append(node("p",({fr:"Aucun signal correspondant dans les flux disponibles.",en:"No matching signals in available feeds.",ar:"لا توجد نتائج مطابقة في المصادر المتاحة.",es:"No hay resultados coincidentes en las fuentes disponibles.",pt:"Sem resultados nas fontes disponíveis."})[locale]));
     details.append(button(({fr:"Imprimer / enregistrer en PDF",en:"Print / save as PDF",ar:"طباعة / حفظ PDF",es:"Imprimir / guardar PDF",pt:"Imprimir / guardar PDF"})[locale],()=>{
      const w=window.open("","_blank");if(!w)return;
      w.opener=null;w.document.title="TAMUSNI Intelligence";w.document.documentElement.lang=locale;w.document.documentElement.dir=locale==="ar"?"rtl":"ltr";
      const h=w.document.createElement("h1");h.textContent="TAMUSNI Intelligence";w.document.body.append(h);
      const period=w.document.createElement("p");period.textContent=data.from+" — "+data.to;w.document.body.append(period);
      for(const item of data.matches){const p=w.document.createElement("p");p.textContent=item.title+" · "+item.publisher+" · "+item.date.slice(0,10)+" · "+item.source;w.document.body.append(p);}
      const note=w.document.createElement("p");note.textContent=({fr:"Couverture limitée aux flux disponibles.",en:"Coverage limited to available feeds.",ar:"التغطية محدودة بالمصادر المتاحة.",es:"Cobertura limitada a las fuentes disponibles.",pt:"Cobertura limitada às fontes disponíveis."})[locale];w.document.body.append(note);w.focus();w.print();
     }));block.append(details);}
    const wf=form("TAMUSNI Intelligence",async d=>{await api("watch",{organizationId:o.id,criteria:{terms:d.terms.split(","),languages:d.languages.split(","),frequency:d.frequency},notifyEmail:d.notifyEmail==="on"});message(t[27]);wf.reset();});
    field(wf,({fr:"Mots-clés séparés par des virgules",en:"Comma-separated keywords",ar:"كلمات مفتاحية مفصولة بفواصل",es:"Palabras clave separadas por comas",pt:"Palavras-chave separadas por vírgulas"})[locale],"terms");
    field(wf,"FR, AR, EN, ES, PT","languages");field(wf,({fr:"Fréquence",en:"Frequency",ar:"التكرار",es:"Frecuencia",pt:"Frequência"})[locale],"frequency","text",[["daily","24 h"],["weekly","7 d"],["monthly","30 d"]]);
    const notify=node("label");notify.className="pro-check";const checkbox=node("input");checkbox.type="checkbox";checkbox.name="notifyEmail";notify.append(checkbox,node("span",({fr:"Recevoir une notification par e-mail",en:"Email me when ready",ar:"إرسال إشعار بالبريد",es:"Recibir aviso por correo",pt:"Receber aviso por e-mail"})[locale]));wf.append(notify);submit(wf);block.append(wf);
    for(const c of info.configs)block.append(button(c.frequency+" · "+t[35],async()=>{await api("watch-pause",{organizationId:o.id,id:c.id});await dashboard();}));
   }));org.append(row);
  }
  actionForm(org,t[36],[[t[37],"name"],[t[8],"kind","text",[["company",t[10]],["education",t[11]],["institution",t[12]],["advertiser",t[13]]]]],d=>api("organization",d));
  const orders=section(t[44]);for(const o of data.orders){const r=node("p",o.label+" · "+local(o.status)+" · "+money(o.amount_minor,o.currency));orders.append(r,documentLink("order",o.id));if(o.receipt_payment)orders.append(documentLink("receipt",o.receipt_payment));if(o.status==="paid"&&o.interval_unit!=="once")orders.append(button(t[42],async()=>{if(confirm(t[42])){await api("cancel",{orderId:o.id});await dashboard();}}));}
  const rights=section(t[46]);for(const x of data.entitlements)rights.append(node("p",(serviceNames[x.service]||x.service)+" · "+local(x.status)+" · "+(x.ends_at?new Intl.DateTimeFormat(locale).format(new Date(x.ends_at)):"")));
  const resourceSection=section(t[31]);
  resourceSection.append(button(t[31],async()=>{const d=await api("resources?locale="+locale);
   for(const r of d.resources){const details=node("details");details.append(node("summary",r.title));
    if(r.kind==="quiz"){
     let q;try{q=JSON.parse(r.body);}catch{}
     if(q&&Array.isArray(q.options)&&Number.isInteger(q.answer)&&q.answer>=0&&q.answer<q.options.length){
      details.append(node("p",q.question));const feedback=node("p");feedback.setAttribute("role","status");
      for(const [i,option] of q.options.entries())details.append(button(option,()=>{feedback.textContent=(i===q.answer?"✓ ":"× ")+q.explanation;}));
      details.append(feedback);if(/^https:\/\//i.test(q.source||"")){const source=node("a","Source");source.href=q.source;source.rel="noopener noreferrer";details.append(source);}
     }else details.append(node("p",r.body));
    }else for(const paragraph of r.body.split(/\n\s*\n/)){
     const match=paragraph.match(/^(Source\s*:\s*)(https:\/\/[^\s]+)$/i);
     if(match){const p=node("p"),a=node("a",match[2]);a.href=match[2];a.rel="noopener noreferrer";p.append(document.createTextNode(match[1]),a);details.append(p);}
     else details.append(node("p",paragraph));
    }
    resourceSection.append(details);}
   if(!d.resources.length)resourceSection.append(node("p",t[47]));
  }));
  const requests=section(t[45]);for(const x of data.requests){
   const row=node("div");row.append(node("p",(serviceNames[x.service]||x.service)+" · "+local(x.status)));
   if(x.status==="quoted"&&x.quote_seats&&x.quote_duration_days){
    row.append(documentLink("quote",x.id));
    row.append(node("p",(x.quote_mad_minor?money(x.quote_mad_minor,"MAD")+" · ":"")+money(x.quote_minor,x.currency)+" · "+x.quote_seats+" "+quoteLabels[1]+" · "+x.quote_duration_days+" "+quoteLabels[2]));
    row.append(button(t[25],async()=>{await api("accept-quote",{id:x.id,amountMinor:x.quote_minor,seats:x.quote_seats,durationDays:x.quote_duration_days});await dashboard();}));
   }
   if(x.status==="accepted"&&x.product_id)row.append(button(t[49],async()=>{
     const r=await api("checkout",{productId:x.product_id,organizationId:x.organization_id||"",nonce:crypto.randomUUID()});location.assign(r.approvalUrl);
   }));requests.append(row);
  }
  const settings=section(t[52]);const change=form(t[52],async d=>{await auth("change-email",d);message(t[28]);});
  field(change,t[5],"email","email");field(change,t[39],"password","password");submit(change);settings.append(change);
  ui.append(button(t[18],requestForm));
  if(account.platformAdmin){const a=section(t[43]);a.append(button(t[43],async()=>{const d=await api("admin");a.append(node("p",t[44]+": "+d.orders.length),node("p",t[45]+": "+d.requests.length));
  const refundLabel=({fr:"Rembourser intégralement",en:"Refund in full",ar:"استرداد المبلغ بالكامل",es:"Reembolsar íntegramente",pt:"Reembolsar integralmente"})[locale];
  for(const tx of d.transactions.filter(x=>x.status==="paid")){const order=d.orders.find(o=>o.id===tx.order_id);if(!order)continue;
   a.append(button(refundLabel+" · "+order.environment+" · "+tx.provider_id+" · "+(tx.gross_minor/100).toFixed(2)+" EUR",async()=>{
    if(confirm(refundLabel+" · "+order.environment+" · "+(tx.gross_minor/100).toFixed(2)+" EUR ?")){await api("admin-refund",{id:tx.id});message(t[27]);await dashboard();}
   }));}
  for(const r of d.requests){a.append(node("p",r.id+" · "+r.status));if(["submitted","quoted"].includes(r.status)){const f=form(t[18],async v=>{await api("admin-quote",{id:r.id,amountMadMinor:Number(v.amount),seats:Number(v.seats),durationDays:Number(v.days)});message(t[27]);});field(f,"MAD × 100","amount","number");field(f,quoteLabels[1],"seats","number");field(f,quoteLabels[2],"days","number");submit(f);a.append(f);}}for(const c of d.campaigns){
   const f=form(c.title+" · "+local(c.status),async v=>{await api("admin-campaign",{id:c.id,status:v.status});message(t[27]);});
   f.append(node("p",c.description));field(f,t[8],"status","text",[["approved",t[25]],["suspended",t[35]],["rejected",t[26]]]);submit(f);a.append(f);
  }
  const resource=form(t[31],async v=>{await api("admin-resource",{...v,locale:v.resourceLocale});message(t[27]);});
  field(resource,t[7],"title");field(resource,t[16],"service","text",Object.entries(serviceNames).filter(([k])=>["premium","business","campus","intelligence"].includes(k)));
  field(resource,({fr:"Type de ressource",en:"Resource type",ar:"نوع المورد",es:"Tipo de recurso",pt:"Tipo de recurso"})[locale],"kind","text",["dossier","analysis","comparison","library","worksheet","glossary","quiz","newsletter","alert"].map(k=>[k,k]));
  field(resource,"FR / AR / EN / ES / PT","resourceLocale","text",[["fr","FR"],["ar","AR"],["en","EN"],["es","ES"],["pt","PT"]]);
  const body=node("label",t[31]),text=node("textarea");text.name="body";text.required=true;text.maxLength=12000;body.append(text);resource.append(body);
  field(resource,t[8],"status","text",[["draft",({fr:"Brouillon",en:"Draft",ar:"مسودة",es:"Borrador",pt:"Rascunho"})[locale]],["published",({fr:"Publié",en:"Published",ar:"منشور",es:"Publicado",pt:"Publicado"})[locale]]]);submit(resource);a.append(resource);
  const referencePrices=(await api("pricing?currency=MAD")).products;
  const priceSection=node("div");
  for(const ref of referencePrices){
   const f=form(ref.id,async v=>{await api("pricing",{action:"price",id:ref.id,amountMadMinor:Number(v.amount),approval:v.approval});message(t[27]);});
   const amount=field(f,"MAD × 100","amount","number");amount.value=ref.amount_mad_minor;amount.min="100";
   field(f,"Approval","approval","text",[["proposed","Proposed"],["validated","Validated"],["archived","Archived"]]).value=ref.approval;
   submit(f);priceSection.append(f);
  }
  a.append(priceSection);
  const studentRows=(await api("admin-students")).students;
  for(const student of studentRows){
   if(student.status!=="requested")continue;
   const f=form(({fr:"Vérification étudiante",en:"Student verification",ar:"التحقق من صفة الطالب",es:"Verificación de estudiante",pt:"Verificação de estudante"})[locale]+" · "+student.email,async v=>{
    await api("admin-student",{accountId:student.account_id,status:v.status,expiresAt:v.expiresAt});message(t[27]);f.remove();
   });
   field(f,t[8],"status","text",[["verified",local("verified")],["declined",({fr:"Refusée",en:"Declined",ar:"مرفوض",es:"Rechazada",pt:"Recusada"})[locale]]]);
   field(f,({fr:"Fin de validité après contrôle",en:"Expiry after verification",ar:"انتهاء الصلاحية بعد التحقق",es:"Vencimiento tras verificar",pt:"Validade após verificação"})[locale],"expiresAt","datetime-local").required=false;
   submit(f,t[14]);a.append(f);
  }
  const product=form(t[16],async v=>{
   await api("admin-product",{...v,amountMinor:Number(v.amountMinor),seats:Number(v.seats),durationDays:Number(v.durationDays),approved:v.approved==="on"});
   message(t[27]);
  });
  field(product,t[7],"label");field(product,t[16],"service","text",Object.entries(serviceNames));
  const reference=field(product,"MAD reference","referencePriceId","text",[["","—"],...referencePrices.filter(r=>r.approval==="validated").map(r=>[r.id,r.id])]);reference.required=false;
  field(product,"EUR × 100","amountMinor","number");field(product,t[32],"seats","number");
  field(product,({fr:"Durée en jours",en:"Duration in days",ar:"المدة بالأيام",es:"Duración en días",pt:"Duração em dias"})[locale],"durationDays","number");
  field(product,t[8],"interval","text",[["once",({fr:"Unique",en:"One-time",ar:"مرة واحدة",es:"Único",pt:"Único"})[locale]],["month","Monthly"],["year","Yearly"]]);
  field(product,t[8],"environment","text",[["sandbox","Sandbox"],["live","Live"]]);
  const plan=field(product,"PayPal Plan ID","paypalPlanId");plan.required=false;
  const sandboxLabels={fr:["Créer le plan Sandbox","Plan Sandbox créé","Tester la commande Sandbox"],en:["Create Sandbox plan","Sandbox plan created","Test Sandbox order"],ar:["إنشاء خطة الاختبار","تم إنشاء خطة الاختبار","اختبار الطلب"],es:["Crear plan Sandbox","Plan Sandbox creado","Probar pedido Sandbox"],pt:["Criar plano Sandbox","Plano Sandbox criado","Testar pedido Sandbox"]}[locale];
  let planNonce=crypto.randomUUID();product.addEventListener("input",()=>{planNonce=crypto.randomUUID();});
  product.append(button(sandboxLabels[0],async()=>{
   if(product.elements.environment.value!=="sandbox"){message(sandboxLabels[0]+" · Sandbox");return;}
   const result=await api("admin-sandbox-plan",{label:product.elements.label.value,amountMinor:Number(product.elements.amountMinor.value),interval:product.elements.interval.value,nonce:planNonce});
   plan.value=result.planId;message(sandboxLabels[1]);
  }));
  for(const p of d.products.filter(p=>p.environment==="sandbox"&&p.enabled&&p.approved_at)){
   const f=form(p.label+" · Sandbox",async v=>{
    const result=await api("checkout",{productId:p.id,organizationId:v.organizationId||"",nonce:crypto.randomUUID()});location.assign(result.approvalUrl);
   });
   if(p.service!=="premium")field(f,t[20],"organizationId");submit(f,sandboxLabels[2]);a.append(f);
  }
  const approval=node("label");approval.className="pro-check";const check=node("input");check.type="checkbox";check.name="approved";approval.append(check,node("span",({fr:"Approuver et activer cette offre",en:"Approve and enable this offer",ar:"الموافقة على العرض وتفعيله",es:"Aprobar y activar esta oferta",pt:"Aprovar e ativar esta oferta"})[locale]));product.append(approval);submit(product);a.append(product);
  for(const o of d.organizations){const f=form(o.name,async v=>{await api("admin-verify",{organizationId:o.id,status:v.status});message(t[27]);});field(f,t[20],"status","text",[["verified",t[25]],["suspended",t[35]],["pending",t[17]]]);submit(f);a.append(f);}}));}
 }
 async function initialize(){
  const s=await auth("session");account=s.account;siteKey=s.turnstileSiteKey;
  const q=new URLSearchParams(location.search),purpose=q.get("purpose"),secret=q.get("token");
  if(q.has("receipt")&&account){const payment=q.get("receipt");history.replaceState(null,"",location.pathname);if(/^[A-Za-z0-9-]{5,80}$/.test(payment))location.assign("/api/pro/receipt?payment="+encodeURIComponent(payment));}
  if(purpose&&secret){history.replaceState(null,"",location.pathname);linkPage(purpose,secret);return;}
  if(q.has("return")&&account){const id=q.get("return");history.replaceState(null,"",location.pathname);await api("capture",{orderId:id});}
  if(account){const invite=sessionStorage.getItem("pro-invite");if(invite){sessionStorage.removeItem("pro-invite");linkPage("invite",invite);}else await dashboard();}
  else authPage("login");
 }
 run(async()=>{await initialize();await loadCatalog();});
})();
