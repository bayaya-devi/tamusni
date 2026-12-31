window.TamusniModeration = async function(root, layout, api, escape, fmt, locale) {
  const words={fr:['Commentaires','Rechercher','Tous','Signalés','Masquer','Supprimer','Restaurer','Suite','Confirmer cette action ?'],en:['Comments','Search','All','Reported','Hide','Delete','Restore','Next','Confirm this action?'],ar:['التعليقات','بحث','الكل','المبلغ عنها','إخفاء','حذف','استعادة','التالي','تأكيد الإجراء؟'],es:['Comentarios','Buscar','Todos','Denunciados','Ocultar','Eliminar','Restaurar','Siguiente','¿Confirmar esta acción?'],pt:['Comentários','Pesquisar','Todos','Denunciados','Ocultar','Eliminar','Restaurar','Seguinte','Confirmar esta ação?']}[locale];
  async function show(page=1,query='',filter='all') {
    const data=await api('/api/admin/comments?status='+encodeURIComponent(filter)+'&page='+page+'&q='+encodeURIComponent(query));
    layout(words[0],'',`<section class="admin-table"><form id="moderation-filter"><input name="q" aria-label="${words[1]}" placeholder="${words[1]}" value="${escape(query)}"><select name="status" aria-label="${words[0]}"><option value="all">${words[2]}</option><option value="reported">${words[3]}</option></select><button>${words[1]}</button></form><div>${data.items.map(c=>`<article class="admin-row"><div><strong>${escape(c.name)} · ${escape(c.title)}</strong><p>${escape(c.body)}</p><small>${fmt(c.created_at)} · ${escape(c.visibility)} · ${Number(c.report_count||0)}</small></div><div class="row-controls">${['hide','delete','restore'].map((a,i)=>`<button data-moderate="${a}" data-id="${escape(c.id)}">${words[i+4]}</button>`).join('')}</div></article>`).join('')}</div>${data.hasMore?`<button id="moderation-next">${words[7]}</button>`:''}</section>`);
    const form=root.querySelector('#moderation-filter');form.elements.status.value=filter;
    const run=(...args)=>show(...args).catch(err=>alert(err.message));
    form.onsubmit=e=>{e.preventDefault();run(1,form.elements.q.value,form.elements.status.value);};
    root.querySelector('#moderation-next')?.addEventListener('click',()=>run(page+1,query,filter));
    root.querySelectorAll('[data-moderate]').forEach(b=>b.onclick=async()=>{if(!confirm(words[8]))return;try{await api('/api/admin/comments',{method:'PATCH',body:JSON.stringify({id:b.dataset.id,action:b.dataset.moderate})});await show(page,query,filter);}catch(err){alert(err.message);}});
  }
  await show();
};
