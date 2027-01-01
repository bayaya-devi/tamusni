// A small, dependency-free payment receipt. This is not a tax invoice.
export function proReceiptPdf({provider_id,gross_minor,currency,created_at,service,reference,environment}) {
  if(!Number.isSafeInteger(gross_minor)||gross_minor<0||currency!=="EUR")throw new Error("RECEIPT_INVALID");
  const ascii=value=>String(value||"").normalize("NFKD").replace(/[\u0300-\u036f]/g,"").replace(/[^\x20-\x7e]/g,"?").slice(0,120);
  const escape=value=>ascii(value).replace(/([\\()])/g,"\\$1");
  const lines=["TAMUSNI Pro - Payment receipt"+(environment==="sandbox"?" - SANDBOX TEST":""),"Reference: "+reference,"Payment ID: "+provider_id,
    "Service: "+service,"Amount: "+(gross_minor/100).toFixed(2)+" "+currency,"Recorded at: "+created_at,
    "Payment confirmation only. Not a tax invoice."];
  const stream="BT /F1 12 Tf 50 790 Td 22 TL "+lines.map((line,i)=>(i?"T* ":"")+"("+escape(line)+") Tj").join(" ")+" ET";
  const objects=["<< /Type /Catalog /Pages 2 0 R >>","<< /Type /Pages /Kids [3 0 R] /Count 1 >>",
    "<< /Type /Page /Parent 2 0 R /MediaBox [0 0 595 842] /Resources << /Font << /F1 4 0 R >> >> /Contents 5 0 R >>",
    "<< /Type /Font /Subtype /Type1 /BaseFont /Helvetica >>","<< /Length "+stream.length+" >>\nstream\n"+stream+"\nendstream"];
  let pdf="%PDF-1.4\n",offsets=[0];
  objects.forEach((obj,i)=>{offsets.push(pdf.length);pdf+=(i+1)+" 0 obj\n"+obj+"\nendobj\n";});
  const xref=pdf.length;pdf+="xref\n0 6\n0000000000 65535 f \n"+offsets.slice(1).map(n=>String(n).padStart(10,"0")+" 00000 n \n").join("")+
    "trailer\n<< /Size 6 /Root 1 0 R >>\nstartxref\n"+xref+"\n%%EOF\n";
  return new TextEncoder().encode(pdf);
}
