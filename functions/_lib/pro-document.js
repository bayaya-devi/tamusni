import { PDFDocument, rgb } from "pdf-lib";
import fontkit from "@pdf-lib/fontkit";
import { latin, arabic } from "./pro-document-fonts.js";
import { logo } from "./pro-document-logo.js";

const labels={
 fr:["Devis","Commande","Justificatif de paiement","Remboursement","Abonnement","Rapport de veille","Rapport de campagne","Rapport institutionnel","Présentation","Ce document ne constitue pas une facture fiscale.","Page"],
 en:["Quote","Order","Payment receipt","Refund","Subscription","Intelligence report","Campaign report","Institutional report","Overview","This document is not a tax invoice.","Page"],
 ar:["عرض سعر","طلب","إيصال الدفع","استرداد","اشتراك","تقرير الرصد","تقرير الحملة","تقرير المؤسسة","نبذة","هذه الوثيقة ليست فاتورة ضريبية.","صفحة"],
 es:["Presupuesto","Pedido","Justificante de pago","Reembolso","Suscripción","Informe de inteligencia","Informe de campaña","Informe institucional","Presentación","Este documento no es una factura fiscal.","Página"],
 pt:["Orçamento","Encomenda","Comprovativo de pagamento","Reembolso","Subscrição","Relatório de inteligência","Relatório de campanha","Relatório institucional","Apresentação","Este documento não é uma fatura fiscal.","Página"]
};
const types=["quote","order","receipt","refund","subscription","intelligence","campaign","institutional","brochure"];
const bytes=s=>Uint8Array.from(atob(s),c=>c.charCodeAt(0));
const ink=rgb(.067,.102,.18),blue=rgb(.145,.388,.922),muted=rgb(.32,.37,.45);
export async function proDocumentPdf({type,locale="fr",reference="",date="",lines=[],sandbox=false}) {
 if(!types.includes(type)||!Array.isArray(lines)||lines.length>250)throw new Error("DOCUMENT_INVALID");
 const lang=labels[locale]||labels.fr,rtl=locale==="ar",doc=await PDFDocument.create();
 doc.registerFontkit(fontkit);
 const font=await doc.embedFont(bytes(rtl?arabic:latin),{subset:true});
 const mark=await doc.embedPng(bytes(logo));
 const title=lang[types.indexOf(type)];
 const clean=v=>String(v??"").replace(/[\u0000-\u0008\u000b-\u001f\u007f]/g,"").slice(0,3000);
 const pages=[];let page,y;
 function addPage(){
  page=doc.addPage([595.28,841.89]);pages.push(page);
  page.drawImage(mark,{x:48,y:766,width:115,height:115*mark.height/mark.width});
  page.drawRectangle({x:48,y:752,width:499,height:2,color:blue});
  y=718;
 }
 function width(t,size){try{return font.widthOfTextAtSize(t,size);}catch{return 0;}}
 function drawLine(text,size,color=ink){
  if(y<75)addPage();
  if(rtl){
   // Draw logical words individually so the embedded Arabic font shapes each word.
   let x=547;
   for(const word of text.split(/\s+/).filter(Boolean)){
    const w=width(word,size);x-=w;
    page.drawText(word,{x,y,size,font,color});x-=width(" ",size);
   }
  }else page.drawText(text,{x:48,y,size,font,color});
  y-=size*1.55;
 }
 function paragraph(value,size=11,color=ink){
  for(const part of clean(value).split(/\n/)){
   let line="";
   for(const word of part.split(/\s+/).filter(Boolean)){
    if(width((line?line+" ":"")+word,size)>495&&line){drawLine(line,size,color);line="";}
    // Break very long links to avoid clipping.
    let rest=word;
    while(width(rest,size)>495&&rest.length>1){
     let n=rest.length-1;while(n>1&&width(rest.slice(0,n),size)>495)n--;
     if(line){drawLine(line,size,color);line="";}drawLine(rest.slice(0,n),size,color);rest=rest.slice(n);
    }
    line+=(line?" ":"")+rest;
   }
   if(line)drawLine(line,size,color);
  }
 }
 addPage();paragraph(title,22,ink);y-=8;
 paragraph([sandbox?"SANDBOX":"",clean(reference),clean(date)].filter(Boolean).join(" · "),10,muted);y-=15;
 for(const line of lines){paragraph(line);y-=8;}
 if(type==="receipt"||type==="refund"){y-=8;paragraph(lang[9],9,muted);}
 pages.forEach((p,i)=>{
  p.drawLine({start:{x:48,y:51},end:{x:547,y:51},thickness:.6,color:muted});
  const footer="TAMUSNI Pro · "+(i+1)+" / "+pages.length;
  p.drawText(footer,{x:48,y:32,size:9,font,color:muted});
 });
 return doc.save();
}
