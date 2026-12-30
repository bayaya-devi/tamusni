(function(){
  const section=document.querySelector('[data-comments-locale]');
  if(!section)return;
  const contentId=document.querySelector('.article-page')?.dataset.itemId;
  const list=section.querySelector('[data-comments-list]');
  const form=section.querySelector('[data-comments-form]');
  const login=section.querySelector('[data-comments-login]');
  const message=section.querySelector('.comments-message');
  if(!contentId||!list)return;
  const labels={
    fr:{reply:'Répondre',like:'J’aime',report:'Signaler',empty:'Aucun commentaire pour le moment.'},
    en:{reply:'Reply',like:'Like',report:'Report',empty:'No comments yet.'},
    ar:{reply:'الرد',like:'إعجاب',report:'إبلاغ',empty:'لا توجد تعليقات بعد.'},
    es:{reply:'Responder',like:'Me gusta',report:'Denunciar',empty:'Aún no hay comentarios.'},
    pt:{reply:'Responder',like:'Gosto',report:'Denunciar',empty:'Ainda não há comentários.'}
  }[section.dataset.commentsLocale]||{};
  const esc=value=>String(value||'').replace(/[&<>"']/g,c=>({'&':'&amp;','<':'&lt;','>':'&gt;','"':'&quot;',"'":'&#39;'}[c]));
  const request=(url,options)=>fetch(url,{credentials:'same-origin',...options}).then(async response=>{const data=await response.json().catch(()=>({}));if(!response.ok)throw Object.assign(new Error(data.error||'Erreur'),{status:response.status});return data;});
  let parentId=null;
  function render(items){
    list.replaceChildren();
    if(!items.length){const empty=document.createElement('p');empty.className='comments-empty';empty.textContent=labels.empty;list.append(empty);return;}
    items.forEach(item=>{
      const article=document.createElement('article'); article.className='comment-item'; article.dataset.commentId=item.id; article.style.marginInlineStart=item.parent_id?'1.5rem':'0';
      article.innerHTML=`<header><strong>${esc(item.name)}</strong><time datetime="${esc(item.created_at)}">${new Date(item.created_at).toLocaleDateString()}</time></header><p>${esc(item.body)}</p><footer><button type="button" data-reply>${esc(labels.reply)}</button><button type="button" data-like>${esc(labels.like)} <span>${Number(item.likes||0)}</span></button><button type="button" data-report>${esc(labels.report)}</button></footer>`;
      article.querySelector('[data-reply]').onclick=()=>{parentId=item.id;form?.querySelector('textarea')?.focus();message.textContent=`${labels.reply} : ${item.name}`;};
      article.querySelector('[data-like]').onclick=async()=>{try{const data=await request('/api/comments',{method:'POST',headers:{'Content-Type':'application/json'},body:JSON.stringify({action:'like',commentId:item.id})});article.querySelector('[data-like] span').textContent=data.likes;}catch(error){message.textContent=error.message;}};
      article.querySelector('[data-report]').onclick=async()=>{const reason=window.prompt(labels.report);if(!reason)return;try{await request('/api/reports',{method:'POST',headers:{'Content-Type':'application/json'},body:JSON.stringify({targetType:'comment',targetId:item.id,reason})});message.textContent='OK';}catch(error){message.textContent=error.message;}};
      list.append(article);
    });
  }
  request('/api/comments?contentId='+encodeURIComponent(contentId)).then(data=>render(data.items||[])).catch(()=>{});
  form?.addEventListener('submit',async event=>{event.preventDefault();const textarea=form.elements.body;if(!textarea.value.trim())return;try{const data=await request('/api/comments',{method:'POST',headers:{'Content-Type':'application/json'},body:JSON.stringify({contentId,body:textarea.value,parentId,language:section.dataset.commentsLocale})});textarea.value='';parentId=null;message.textContent=data.message||'';}catch(error){if(error.status===401){login.hidden=false;form.hidden=true;}message.textContent=error.message;}});
  request('/api/account').catch(error=>{if(error.status===401){login.hidden=false;form.hidden=true;}});
})();
