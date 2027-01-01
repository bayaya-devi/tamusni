(() => {
 const box=document.querySelector("[data-pro-campaign]");if(!box)return;
 const send=kind=>fetch("/api/pro/campaign-event",{method:"POST",headers:{"Content-Type":"application/json"},body:JSON.stringify({token:box.dataset.proCampaign,kind}),keepalive:true}).catch(()=>{});
 if("IntersectionObserver" in window){const observer=new IntersectionObserver(entries=>{if(entries.some(e=>e.isIntersecting&&e.intersectionRatio>=.5)){send("impression");observer.disconnect();}},{threshold:.5});observer.observe(box);}
 box.querySelector("[data-pro-click]")?.addEventListener("click",()=>send("click"));
})();
