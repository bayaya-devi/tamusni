-- Preserve revisions before adding source-backed explanatory context.
INSERT OR IGNORE INTO content_revisions(id,content_id,editor_user_id,snapshot_json,created_at)
 SELECT 'nasa-context-2027-'||id,id,NULL,json_object('kind','content','title',title,'body',body,'summary',summary),strftime('%Y-%m-%dT%H:%M:%fZ','now')
 FROM content_items WHERE id IN ('c0ff2f41-6c18-48f6-935b-2a1670c4b24b','844c9695-d46e-47ec-bae7-0ed8bb8a7183');
INSERT OR IGNORE INTO content_revisions(id,content_id,editor_user_id,snapshot_json,created_at)
 SELECT 'nasa-context-2027-'||content_id||'-'||locale,content_id,NULL,json_object('kind','translation','locale',locale,'title',title,'body',body,'summary',summary,'excerpt',excerpt),strftime('%Y-%m-%dT%H:%M:%fZ','now')
 FROM content_translations WHERE content_id IN ('c0ff2f41-6c18-48f6-935b-2a1670c4b24b','844c9695-d46e-47ec-bae7-0ed8bb8a7183') AND locale IN ('fr','en','ar');
UPDATE content_items SET body=body||char(10)||char(10)||'## Pourquoi Swift pouvait réagir si vite' ||char(10)||char(10)||
 'Le détecteur de sursauts gamma repérait un événement et transmettait sa position. Le satellite orientait ensuite ses télescopes à rayons X et ultraviolet-visible vers la zone pour suivre l’évolution du phénomène. Ces observations à plusieurs longueurs d’onde permettent de comparer le signal initial et ses suites.',updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now')
 WHERE id='c0ff2f41-6c18-48f6-935b-2a1670c4b24b' AND instr(body,'## Pourquoi Swift pouvait réagir si vite')=0;
UPDATE content_items SET body=body||char(10)||char(10)||'## Ce que change l’orbite de rendez-vous'||char(10)||char(10)||
 'La NASA prévoit des trajectoires de rendez-vous différentes selon le fournisseur. Pour Starship, un rendez-vous en orbite lunaire basse réduirait la quantité de propergol à transférer en espace. Cette modification concerne la logistique du vol et ne vaut pas certification de l’atterrisseur.',updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now')
 WHERE id='844c9695-d46e-47ec-bae7-0ed8bb8a7183' AND instr(body,'## Ce que change l’orbite de rendez-vous')=0;
UPDATE content_translations SET body=body||char(10)||char(10)||CASE locale
 WHEN 'en' THEN '## How Swift responded quickly'||char(10)||char(10)||'The gamma-ray detector located an event and relayed its position. Swift then pointed its X-ray and ultraviolet/optical telescopes toward the area to follow its evolution. Observations at several wavelengths allow researchers to compare the initial signal with its aftermath.'
 WHEN 'ar' THEN '## كيف استجاب سويفت بسرعة؟'||char(10)||char(10)||'كان كاشف أشعة غاما يحدد موقع الحدث ويرسل إحداثياته. ثم يوجه القمر تلسكوبي الأشعة السينية والأشعة فوق البنفسجية والضوء المرئي نحو المنطقة لمتابعة تطورها. وتتيح الرصدات بأطوال موجية متعددة مقارنة الإشارة الأولى بما يليها.' END,
 updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now')
 WHERE content_id='c0ff2f41-6c18-48f6-935b-2a1670c4b24b' AND locale IN ('en','ar') AND instr(body,CASE locale WHEN 'en' THEN '## How Swift responded quickly' ELSE '## كيف استجاب سويفت بسرعة؟' END)=0;
UPDATE content_translations SET body=body||char(10)||char(10)||CASE locale
 WHEN 'en' THEN '## Why the rendezvous orbit matters'||char(10)||char(10)||'NASA plans different rendezvous trajectories for the two providers. For Starship, rendezvous in low lunar orbit would reduce the amount of propellant that must be transferred in space. This logistical change does not itself certify the lander.'
 WHEN 'ar' THEN '## أهمية مدار الالتقاء'||char(10)||char(10)||'تخطط ناسا لمسارات التقاء مختلفة بحسب الشركة المطورة. وبالنسبة إلى ستارشيب، من شأن الالتقاء في مدار قمري منخفض أن يقلل كمية الوقود التي يلزم نقلها في الفضاء. ولا يعني هذا التغيير اللوجستي اعتماد المركبة للهبوط.' END,
 updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now')
 WHERE content_id='844c9695-d46e-47ec-bae7-0ed8bb8a7183' AND locale IN ('en','ar') AND instr(body,CASE locale WHEN 'en' THEN '## Why the rendezvous orbit matters' ELSE '## أهمية مدار الالتقاء' END)=0;
