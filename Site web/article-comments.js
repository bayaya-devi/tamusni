(function(){
  const section=document.querySelector('[data-comments-locale]'), contentId=document.querySelector('.article-page')?.dataset.itemId;
  if(!section||!contentId)return;
  const locale=section.dataset.commentsLocale;
  const labels={
    fr:['Voir plus de commentaires','Voir les réponses','Masquer les réponses','Répondre','J’aime','Signaler','Connectez-vous pour pouvoir envoyer votre commentaire.','Plus tard','Se connecter','Créer un compte','Charger la suite','Commentaire publié.'],
    en:['More comments','Show replies','Hide replies','Reply','Like','Report','Sign in to send your comment.','Later','Sign in','Create account','Load more','Comment published.'],
    ar:['المزيد من التعليقات','عرض الردود','إخفاء الردود','الرد','إعجاب','إبلاغ','سجّل الدخول لإرسال تعليقك.','لاحقاً','تسجيل الدخول','إنشاء حساب','تحميل المزيد','تم نشر التعليق.'],
    es:['Más comentarios','Ver respuestas','Ocultar respuestas','Responder','Me gusta','Denunciar','Inicia sesión para enviar tu comentario.','Más tarde','Iniciar sesión','Crear cuenta','Cargar más','Comentario publicado.'],
    pt:['Mais comentários','Ver respostas','Ocultar respostas','Responder','Gosto','Denunciar','Inicie sessão para enviar o comentário.','Mais tarde','Iniciar sessão','Criar conta','Carregar mais','Comentário publicado.']
  }[locale]||[];
  const ownerLabels={
    fr:['Modifier','Supprimer','Enregistrer','Annuler','Supprimer ce commentaire ?'],
    en:['Edit','Delete','Save','Cancel','Delete this comment?'],
    ar:['تعديل','حذف','حفظ','إلغاء','هل تريد حذف هذا التعليق؟'],
    es:['Editar','Eliminar','Guardar','Cancelar','¿Eliminar este comentario?'],
    pt:['Editar','Eliminar','Guardar','Cancelar','Eliminar este comentário?']
  }[locale]||[];
  const list=section.querySelector('[data-comments-list]'), form=section.querySelector('form'), message=section.querySelector('.comments-message'), input=form.elements.body;
  const key='tamusni:comment-draft:'+contentId;
  const esc=v=>String(v??'').replace(/[&<>"']/g,c=>({'&':'&amp;','<':'&lt;','>':'&gt;','"':'&quot;',"'":'&#39;'}[c]));
  const request=(url,options)=>fetch(url,{credentials:'same-origin',...options}).then(async r=>{const data=await r.json();if(!r.ok)throw Object.assign(new Error(data.error||'Erreur'),{status:r.status});return data;});
  const send=(url,body)=>request(url,{method:'POST',headers:{'Content-Type':'application/json'},body:JSON.stringify(body)});
  let parentId=null, page=1;
  try{const draft=JSON.parse(sessionStorage.getItem(key)||'null');if(draft&&Date.now()-draft.time<3600000){input.value=draft.text;parentId=draft.parentId;}}catch{}
  section.querySelector('[data-comments-login]')?.remove();
  list.replaceChildren();
  function login(){
    try{sessionStorage.setItem(key,JSON.stringify({text:input.value,parentId,time:Date.now()}));}catch{}
    const dialog=document.createElement('dialog');dialog.className='comment-login-dialog';
    const next=location.pathname+'#comments-title';
    dialog.innerHTML='<p>'+esc(labels[6])+'</p><div><button type="button">'+esc(labels[7])+'</button> <a class="primary-button" href="/'+locale+'/connexion/?next='+encodeURIComponent(next)+'">'+esc(labels[8])+'</a> <a href="/'+locale+'/inscription/?next='+encodeURIComponent(next)+'">'+esc(labels[9])+'</a></div>';
    section.append(dialog);dialog.querySelector('button').onclick=()=>dialog.close();dialog.addEventListener('close',()=>{dialog.remove();input.focus();},{once:true});dialog.showModal();
  }
  function editComment(item){
    const dialog=document.createElement('dialog');dialog.className='comment-login-dialog';
    const editor=document.createElement('form');editor.className='comments-form';
    const label=document.createElement('label');label.textContent=ownerLabels[0];
    const field=document.createElement('textarea');field.value=item.body;field.minLength=3;field.maxLength=2000;field.required=true;label.append(field);
    const save=document.createElement('button');save.type='submit';save.textContent=ownerLabels[2];save.className='primary-button';
    const cancel=document.createElement('button');cancel.type='button';cancel.textContent=ownerLabels[3];cancel.onclick=()=>dialog.close();
    const error=document.createElement('p');error.setAttribute('role','status');
    editor.append(label,save,cancel,error);dialog.append(editor);section.append(dialog);
    editor.onsubmit=async e=>{e.preventDefault();save.disabled=true;try{
      await request('/api/comments',{method:'PATCH',headers:{'Content-Type':'application/json'},body:JSON.stringify({id:item.id,body:field.value})});
      dialog.close();list.replaceChildren();load(list,null,1);
    }catch(err){error.textContent=err.message;}finally{save.disabled=false;}};
    dialog.addEventListener('close',()=>dialog.remove(),{once:true});dialog.showModal();field.focus();
  }
  async function deleteComment(item){
    if(!confirm(ownerLabels[4]))return;
    try{
      await request('/api/comments',{method:'DELETE',headers:{'Content-Type':'application/json'},body:JSON.stringify({id:item.id})});
      list.replaceChildren();load(list,null,1);
    }catch(err){message.textContent=err.message;}
  }
  function renderItem(item,container){
    const el=document.createElement('article');el.className='comment-item';
    el.innerHTML='<header><strong>'+esc(item.name)+'</strong><time>'+esc(new Date(item.created_at).toLocaleDateString(locale))+'</time></header><p>'+esc(item.body)+'</p><footer><button data-reply>'+esc(labels[3])+'</button><button data-like>'+esc(labels[4])+' '+Number(item.likes||0)+'</button><button data-report>'+esc(labels[5])+'</button></footer><div data-replies></div>';
    el.querySelector('[data-reply]').onclick=()=>{parentId=item.id;message.textContent=labels[3]+' · '+item.name;input.focus();};
    const like=el.querySelector('[data-like]');
    like.onclick=async()=>{try{const r=await send('/api/comments',{action:'like',commentId:item.id});like.textContent=labels[4]+' '+r.likes;like.setAttribute('aria-pressed',String(r.liked));}catch(error){if(error.status===401)login();else message.textContent=error.message;}};
    el.querySelector('[data-report]').onclick=async()=>{const reason=prompt(labels[5]);if(!reason)return;try{await send('/api/reports',{targetType:'comment',targetId:item.id,reason});message.textContent='OK';}catch(error){if(error.status===401)login();else message.textContent=error.message;}};
    if(item.owned){
      const footer=el.querySelector('footer');
      const edit=document.createElement('button');edit.type='button';edit.textContent=ownerLabels[0];edit.onclick=()=>editComment(item);
      const remove=document.createElement('button');remove.type='button';remove.textContent=ownerLabels[1];remove.onclick=()=>deleteComment(item);
      footer.append(edit,remove);
    }
    if(item.replies){
      const button=document.createElement('button'), replies=el.querySelector('[data-replies]');let loaded=false,replyPage=1;
      button.textContent=labels[1]+' ('+item.replies+')';el.append(button);replies.hidden=true;
      button.onclick=async()=>{if(!replies.hidden){replies.hidden=true;button.textContent=labels[1]+' ('+item.replies+')';return;}replies.hidden=false;button.textContent=labels[2];if(!loaded){loaded=true;await load(replies,item.id,replyPage);}};
    }
    container.append(el);
  }
  async function load(container,parent,number){
    try{
      const url='/api/comments?contentId='+encodeURIComponent(contentId)+'&page='+number+(parent?'&parentId='+encodeURIComponent(parent):'');
      const data=await request(url);
      (data.items||[]).forEach(item=>renderItem(item,container));
      if(number*data.limit<data.total){
        const more=document.createElement('button');more.type='button';more.textContent=parent?labels[10]:labels[0];container.append(more);
        more.onclick=async()=>{more.remove();await load(container,parent,number+1);};
      }
    }catch(error){message.textContent=error.message;}
  }
  load(list,null,page);
  form.onsubmit=async e=>{e.preventDefault();if(!input.value.trim())return;try{await send('/api/comments',{contentId,body:input.value,parentId,language:locale});input.value='';parentId=null;sessionStorage.removeItem(key);message.textContent=labels[11];list.replaceChildren();load(list,null,1);}catch(error){if(error.status===401)login();else message.textContent=error.message;}};
})();
