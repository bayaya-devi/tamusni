// Original TAMUSNI geometric illustrations. No external image or font assets.
import { mkdirSync, writeFileSync } from "node:fs";
import { join } from "node:path";

const destination = "Site web/images/editorial/original";
mkdirSync(destination, { recursive: true });
const line=(x1,y1,x2,y2,stroke="#69a8eb",width=2,opacity=1)=>`<path d="M${x1} ${y1}L${x2} ${y2}" stroke="${stroke}" stroke-width="${width}" opacity="${opacity}" fill="none"/>`;
const rect=(x,y,w,h,fill="url(#metal)",r=12,stroke="#6d9ac4")=>`<rect x="${x}" y="${y}" width="${w}" height="${h}" rx="${r}" fill="${fill}" stroke="${stroke}" stroke-width="2"/>`;
const circle=(x,y,r,fill="none",stroke="#76b5ef",w=2)=>`<circle cx="${x}" cy="${y}" r="${r}" fill="${fill}" stroke="${stroke}" stroke-width="${w}"/>`;
const ellipse=(x,y,a,b,rot=0,stroke="#68b6f5",w=2)=>`<ellipse cx="${x}" cy="${y}" rx="${a}" ry="${b}" transform="rotate(${rot} ${x} ${y})" fill="none" stroke="${stroke}" stroke-width="${w}"/>`;
const repeat=(n,fn)=>Array.from({length:n},(_,i)=>fn(i)).join("");
const satellite=(x,y,s=1)=>`<g transform="translate(${x} ${y}) scale(${s})">
  ${rect(-60,-44,120,88)}${rect(-225,-32,140,64,"url(#solar)",5)}${rect(85,-32,140,64,"url(#solar)",5)}
  ${repeat(6,i=>line(-216+i*23,-30,-216+i*23,30,"#719bc7",1)+line(94+i*23,-30,94+i*23,30,"#719bc7",1))}
  ${line(-85,0,-60,0)}${line(60,0,85,0)}${ellipse(0,-49,37,11)}${line(0,-49,0,-79)}
</g>`;
const chip=(x,y,s=1)=>`<g transform="translate(${x} ${y}) scale(${s})">
 ${repeat(9,i=>line(-94+i*23,-115,-94+i*23,-85)+line(-94+i*23,85,-94+i*23,115)+line(-115,-94+i*23,-85,-94+i*23)+line(85,-94+i*23,115,-94+i*23))}
 ${rect(-85,-85,170,170,"url(#metal)",14)}${rect(-60,-60,120,120,"url(#solar)",7)}
</g>`;
const waves=(x,y)=>repeat(5,i=>`<path d="M${x} ${y-35-i*28}q${35+i*23} ${35+i*12} 0 ${70+i*56}" fill="none" stroke="#72c9ff" stroke-width="3" opacity="${1-i*.13}"/>`);
const globe=(x,y,r)=>circle(x,y,r,"url(#planet)")+repeat(5,i=>ellipse(x,y,r*.94,r*(.18+i*.17),0,"#528bb3",1))+repeat(4,i=>ellipse(x,y,r*(.18+i*.23),r*.96,0,"#528bb3",1));
const scenes={
  "ai-act": chip(750,430,1.75)+repeat(4,i=>rect(1050,245+i*105,245,70,"url(#glass)",12)+line(1080,270+i*105,1245,270+i*105,"#7db8ee",3))+repeat(4,i=>line(930,330+i*65,1050,280+i*105,"#65a8e8",2,.7)),
  "sarsat": globe(690,920,370)+satellite(820,290,1.05)+waves(780,440)+rect(515,570,70,36,"url(#metal)",8)+line(555,570,555,535,"#bce1ff",4)+circle(555,533,6,"#d3eeff"),
  "cern": repeat(8,i=>ellipse(810,435,395-i*39,300-i*29,0,i%2?"#5a92bd":"#87d3ff",3))+repeat(10,i=>line(410+i*80,435,410+i*80,500,"#5b98c7",2,.5)),
  "debris": globe(710,950,420)+ellipse(730,460,430,160,-18)+ellipse(730,460,350,125,-18,"#a3d4ff",1)+repeat(14,i=>{let a=i*.43;return circle(730+350*Math.cos(a),460+125*Math.sin(a)-80*Math.cos(a),4+i%3,"#bfe2ff","#bfe2ff",1)}),
  "observation": globe(760,820,365)+satellite(800,250,.9)+`<path d="M730 310L555 612Q740 550 925 612L860 310" fill="#6ab8ff" opacity=".13" stroke="#75c5ff" stroke-width="2"/>`,
  "esa-ai": satellite(670,380,1.15)+chip(1050,400,.85)+line(870,380,945,400,"#88caff",4)+waves(860,390),
  "cisa": satellite(600,345,.85)+chip(1030,475,.9)+line(745,345,930,455,"#86caff",3)+waves(800,370),
  "orbital": globe(800,920,360)+satellite(470,300,.55)+satellite(800,230,.55)+satellite(1120,310,.55)+line(580,300,690,240)+line(910,240,1010,300),
  "heliosphere": circle(540,440,55,"url(#metal)")+repeat(7,i=>ellipse(660,440,115+i*68,80+i*40,-8,i%2?"#598fbc":"#8ac8f8",2))+line(540,440,1250,345,"#c0e7ff",3),
  "lunar": circle(800,1020,400,"url(#metal)")+rect(685,330,230,130,"url(#metal)",20)+rect(725,292,150,42,"url(#solar)",8)+line(715,460,640,590,"#aacde5",8)+line(885,460,960,590,"#aacde5",8)+line(610,590,665,590,"#aacde5",7)+line(935,590,990,590,"#aacde5",7),
  "raise": repeat(5,i=>rect(470+i*105,260+i*21,83,320-i*24,"url(#solar)",8))+chip(800,400,.7)+repeat(4,i=>circle(500+i*170,650,7,"#9bd8ff","#9bd8ff",1)+line(500+i*170,650,670+i*170,650)),
  "mars": circle(800,855,335,"url(#mars)")+satellite(600,300,.75)+satellite(990,315,.65)+line(750,300,850,315,"#87d3ff",3)+waves(750,420),
  "battery": repeat(4,i=>rect(485+i*155,280,125,310,"url(#metal)",18)+rect(520+i*155,256,55,25,"url(#metal)",5)+rect(500+i*155,340,95,185,"url(#solar)",10)+repeat(4,j=>line(511+i*155,370+j*38,583+i*155,370+j*38,"#9ad9ff",3))),
};
for (const [name, scene] of Object.entries(scenes)) {
  const grid=repeat(25,i=>line(200+i*50,130,200+i*50,770,"#81b4dd",1,.08))+repeat(14,i=>line(200,130+i*50,1400,130+i*50,"#81b4dd",1,.08));
  const svg=`<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 1600 900" width="1600" height="900">
  <defs>
    <linearGradient id="bg" x2="1" y2="1"><stop stop-color="#101a2e"/><stop offset=".55" stop-color="#18334e"/><stop offset="1" stop-color="#0a1425"/></linearGradient>
    <radialGradient id="halo"><stop stop-color="#387fc3" stop-opacity=".48"/><stop offset="1" stop-color="#387fc3" stop-opacity="0"/></radialGradient>
    <linearGradient id="metal" x2=".8" y2="1"><stop stop-color="#c2d8e9"/><stop offset=".42" stop-color="#597e9e"/><stop offset="1" stop-color="#263e58"/></linearGradient>
    <linearGradient id="solar" x2="1" y2="1"><stop stop-color="#143656"/><stop offset=".5" stop-color="#2877b5"/><stop offset="1" stop-color="#102f50"/></linearGradient>
    <linearGradient id="glass" x2="1" y2="1"><stop stop-color="#345e82"/><stop offset="1" stop-color="#10243b"/></linearGradient>
    <radialGradient id="planet" cx=".35" cy=".25"><stop stop-color="#3986bb"/><stop offset="1" stop-color="#102c49"/></radialGradient>
    <radialGradient id="mars" cx=".35" cy=".25"><stop stop-color="#b47c61"/><stop offset="1" stop-color="#492f35"/></radialGradient>
  </defs>
  <path fill="url(#bg)" d="M0 0h1600v900H0z"/><ellipse cx="800" cy="420" rx="650" ry="400" fill="url(#halo)"/>
  ${grid}<g>${scene}</g>
  <path d="M100 790h1400" stroke="#76a9d4" stroke-opacity=".2" stroke-width="2"/>
  </svg>`;
  writeFileSync(join(destination, name+".svg"),svg);
}
