import { proCopy } from "./pro-copy.js";
export function proPage(locale) {
 const labels=JSON.stringify(proCopy[locale]||proCopy.fr).replace(/</g,"\\u003c");
 const t=proCopy[locale]||proCopy.fr;
 return `<section class="pro-shell section-wrap" id="pro-portal"><header class="pro-hero"><span class="eyebrow">TAMUSNI Pro</span><h1>${t[0]}</h1><p>${t[1]}</p></header>
 <div class="pro-grid"><section class="pro-panel"><h2>${t[16]}</h2><div id="pro-catalog"></div></section>
 <section class="pro-panel" id="pro-account"><h2>${t[4]}</h2><p>${t[31]}</p><div id="pro-ui"></div><p id="pro-status" role="status" aria-live="polite"></p></section></div>
 <script type="application/json" id="pro-copy">${labels}</script></section>`;
}

const escape=v=>String(v??"").replace(/[&<>"']/g,c=>({"&":"&amp;","<":"&lt;",">":"&gt;",'"':"&quot;","'":"&#39;"}[c]));
export function proSponsoredPage(item,locale) {
 const labels={fr:"Contenu sponsorisé",ar:"محتوى برعاية",en:"Sponsored content",es:"Contenido patrocinado",pt:"Conteúdo patrocinado"};
 return `<article class="legal-page section-wrap pro-sponsored"><p class="eyebrow">${labels[locale]}</p><h1>${escape(item.title)}</h1>
 ${item.image_url?`<img src="${escape(item.image_url)}" alt="" style="max-width:100%;height:auto" loading="lazy">`:""}
 <div style="white-space:pre-line;max-width:70ch">${escape(item.description)}</div>
 <p><a href="${escape(item.destination_url)}" rel="sponsored noopener noreferrer">TAMUSNI Pro ↗</a></p></article>`;
}
