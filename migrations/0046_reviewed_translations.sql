-- Reviewed translations. Import only when the French source still matches and the target is not ready.
CREATE TABLE editorial_translation_import_46(id TEXT,locale TEXT,title TEXT,excerpt TEXT,body TEXT,summary TEXT,source_title TEXT,source_body TEXT,PRIMARY KEY(id,locale));
INSERT INTO editorial_translation_import_46 VALUES('news-nasa-terran-r','pt','NASA adiciona Terran R ao seu catálogo de lançadores, mas ainda não lhe atribui nenhuma missão','O Terran R passa a integrar o acordo contratual NLS II da NASA. O lançador torna-se elegível para futuras missões, sem que tenha sido anunciada uma encomenda da NASA ou uma validação em voo.','## Inclusão num contrato, sem atribuição de missão

A NASA anunciou em 9 de setembro de 2026 a inclusão do Terran R, o lançador da Relativity Space, no contrato NASA Launch Services II. A decisão torna o serviço elegível para futuras encomendas da agência. Contudo, não identifica uma carga útil específica, uma data de lançamento da NASA ou o financiamento de uma missão em particular.

## Como funciona o sistema NLS II

O NLS II é um contrato com múltiplos fornecedores e encomendas sucessivas. O seu mecanismo de integração permite que novos prestadores de serviços concorram regularmente e que prestadores já selecionados acrescentem um veículo. O período de encomendas decorre até junho de 2030, e o período global de execução estende-se até dezembro de 2032. O objetivo é preservar várias opções de lançamento, em vez de vincular todas as missões a um único lançador.

## O que a NASA pode contratar a seguir

O Launch Services Program pode associar missões científicas, tecnológicas ou de voo tripulado aos serviços disponíveis no contrato. A agência também pode prestar esse tipo de serviço a outros organismos públicos norte-americanos. O estatuto contratual do Terran R abre, assim, a possibilidade de concorrência futura, sem equivaler à certificação de um lançamento específico.

## Um veículo cujo voo ainda é aguardado

A página de planeamento da NASA menciona um primeiro voo do Terran R previsto para 2027, a partir da Florida, para satélites do programa R5. Esse calendário continua a ser uma meta do programa. A inclusão de um lançador no NLS II não substitui os seus testes, as suas demonstrações de voo ou a avaliação da missão que um dia lhe poderá ser confiada.

## A distinção importante para o leitor

O anúncio indica que a NASA está a alargar o seu portefólio de potenciais lançadores comerciais. Não permite afirmar que o Terran R já tem uma missão da NASA atribuída ou que foi validado em voo pela agência. Esta nuance é essencial num setor em que contratos-quadro, demonstrações e encomendas operacionais correspondem a etapas distintas.','A inclusão do Terran R no NLS II abre o acesso a futuras encomendas da NASA, mas não constitui nem a atribuição de uma missão nem uma certificação operacional.','La NASA ajoute Terran R à son catalogue de lanceurs, sans lui attribuer encore de mission','## Une entrée dans un contrat, pas une mission

La NASA a annoncé le 9 septembre 2026 l’ajout de Terran R, le lanceur de Relativity Space, au contrat NASA Launch Services II. Cette décision rend le service éligible à de futures commandes de l’agence. Elle ne désigne toutefois ni une charge utile précise, ni une date de lancement NASA, ni le financement d’une mission particulière.

## Comment fonctionne le dispositif NLS II

NLS II est un contrat à fournisseurs multiples et à commandes successives. Son mécanisme d’intégration permet à de nouveaux prestataires de concourir régulièrement, et à des prestataires déjà retenus d’ajouter un véhicule. La période de commande court jusqu’en juin 2030 ; la période globale d’exécution va jusqu’en décembre 2032. L’objectif est de préserver plusieurs options de lancement plutôt que de lier toutes les missions à un seul lanceur.

## Ce que la NASA peut acheter ensuite

Le Launch Services Program peut associer des missions scientifiques, technologiques ou de vol habité aux services disponibles au contrat. L’agence peut aussi fournir ce type de service à d’autres organismes publics américains. Le statut contractuel de Terran R ouvre donc une possibilité de concurrence future : il ne vaut pas certification d’un lancement précis.

## Un véhicule encore attendu en vol

La page de planification de la NASA mentionne un premier vol de Terran R prévu en 2027 depuis la Floride pour des satellites du programme R5. Ce calendrier reste un objectif de programme. Le fait qu’un lanceur soit ajouté à NLS II ne remplace ni ses essais, ni ses démonstrations de vol, ni l’évaluation de la mission qui pourrait un jour lui être confiée.

## La distinction importante pour le lecteur

L’annonce signale que la NASA élargit son portefeuille de lanceurs commerciaux potentiels. Elle ne permet pas d’affirmer que Terran R a déjà une mission NASA attribuée ou qu’il a été validé en vol par l’agence. Cette nuance est essentielle dans un secteur où contrats-cadres, démonstrations et commandes opérationnelles correspondent à des étapes différentes.');
INSERT INTO editorial_translation_import_46 VALUES('news-sarsat-rescue-2026','ar','تحليل — لماذا تظل منارات الاستغاثة المتصلة بالأقمار الصناعية حيوية خارج نطاق تغطية شبكات الهاتف المحمول','توضح عملية إنقاذ خمسة أشخاص قبالة سواحل ميسيسيبي سلسلة الاستجابة في نظام SARSAT، بدءًا من منارة الاستغاثة، مرورًا بالأقمار الصناعية ومحطة أرضية، وصولًا إلى فرق الإنقاذ.','في عام 2024، وجد خمسة مشاركين في مسابقة لصيد الأسماك أنفسهم في الماء بعد غرق قاربهم على بُعد نحو 40 ميلًا من سواحل ميسيسيبي. وفي غياب تغطية شبكات الهاتف المحمول، أدى تفعيل منارة تحديد موقع شخصية إلى بدء عملية إنقاذهم.

تتيح الرواية التي نشرتها وكالة ناسا في 10 سبتمبر 2026 فهم سلسلة الاستجابة التقنية. ترسل منارة مسجّلة إشارة استغاثة على التردد المخصص لها، البالغ 406 ميغاهرتز. وتستقبل أقمار صناعية مجهّزة للعمل ضمن نظام SARSAT هذه الإشارة وتنقل بيانات الموقع إلى محطة أرضية. ثم ينبّه مركز مراقبة الهيئات المعنية بتنسيق عمليات الإنقاذ.

في هذه الحالة تحديدًا، أنقذ خفر السواحل الأمريكي الأشخاص الخمسة بعد أن أمضوا أكثر من أربع ساعات في الماء. ولم يكن الهاتف الموجود على متن القارب قادرًا على إجراء مكالمة لعدم توافر تغطية شبكة الهاتف المحمول.

يعمل نظام SARSAT في الولايات المتحدة منذ عام 1982، وعلى الصعيد الدولي منذ عام 1985. وتشير ناسا إلى أن 62 قمرًا صناعيًا قيد التشغيل، وأن 45 دولة تسهم في المنظومة، وأن أكثر من 63,000 حياة أُنقذت. وهذا الرقم الأخير هو الحصيلة التي أعلنتها الوكالة، ولم تتحقق TAMUSNI منه بصورة مستقلة.

الدرس العملي بسيط، فالهاتف لا يغني عن منارة استغاثة ملائمة عند الابتعاد عن نطاق تغطية الشبكات الأرضية. كما أن المنارة لا تغني عن سترات النجاة، والاستعداد، وتسجيل المعدات، ووضع خطة للسلامة.','يمكن لمنارة تعمل بتردد 406 ميغاهرتز إرسال إنذار وبيانات الموقع عبر الأقمار الصناعية عند غياب تغطية شبكة الهاتف المحمول. وتُظهر عملية الإنقاذ التي روتها ناسا الدور العملي لنظام SARSAT.','ANALYSE — Pourquoi les balises satellitaires restent vitales hors couverture mobile','En 2024, cinq participants à une compétition de pêche se sont retrouvés à l’eau après le naufrage de leur bateau, à environ 40 miles des côtes du Mississippi. Sans réseau mobile, l’activation d’une balise de localisation personnelle a déclenché leur prise en charge par les secours.

Le récit publié par la NASA le 10 septembre 2026 permet de comprendre la chaîne technique. Une balise enregistrée émet un signal de détresse sur la fréquence dédiée de 406 MHz. Des satellites équipés pour le système SARSAT reçoivent ce signal et transmettent la position à une station au sol. Un centre de contrôle alerte ensuite les organismes de coordination des secours.

Dans ce cas précis, les cinq personnes ont été secourues par les garde-côtes américains après plus de quatre heures dans l’eau. Le téléphone présent à bord ne pouvait pas appeler faute de couverture cellulaire.

SARSAT fonctionne aux États-Unis depuis 1982 et dans un cadre international depuis 1985. La NASA indique que 62 satellites sont opérationnels, que 45 pays contribuent au dispositif et que plus de 63 000 vies ont été sauvées. Ce dernier nombre est le bilan communiqué par l’agence ; il ne s’agit pas d’un décompte vérifié indépendamment par TAMUSNI.

La leçon pratique est simple : un téléphone ne remplace pas une balise de détresse adaptée lorsque l’on s’éloigne des réseaux terrestres. Une balise ne remplace pas non plus les gilets, la préparation, l’enregistrement du matériel et un plan de sécurité.');
DELETE FROM editorial_translation_import_46 WHERE NOT EXISTS(SELECT 1 FROM content_items c WHERE c.id=editorial_translation_import_46.id AND c.status='published' AND c.source_language='fr' AND c.title=editorial_translation_import_46.source_title AND replace(c.body,char(13),'')=replace(editorial_translation_import_46.source_body,char(13),'')) OR EXISTS(SELECT 1 FROM content_translation_status s WHERE s.content_id=editorial_translation_import_46.id AND s.locale=editorial_translation_import_46.locale AND s.status='ready');
INSERT OR IGNORE INTO content_revisions(id,content_id,editor_user_id,snapshot_json,created_at)
 SELECT 'translation-review-2026-'||i.id||'-'||i.locale,i.id,NULL,json_object('kind','translation','locale',i.locale,'previous',json_object('title',t.title,'excerpt',t.excerpt,'body',t.body,'summary',t.summary)),strftime('%Y-%m-%dT%H:%M:%fZ','now')
 FROM editorial_translation_import_46 i JOIN (SELECT content_id,locale,title,excerpt,body,summary FROM content_translations UNION ALL SELECT content_id,locale,title,excerpt,body,summary FROM content_translations_extra) t ON t.content_id=i.id AND t.locale=i.locale;
INSERT INTO content_translations(content_id,locale,title,excerpt,body,summary,created_at,updated_at,ai_disclosure)
   SELECT id,locale,title,excerpt,body,summary,strftime('%Y-%m-%dT%H:%M:%fZ','now'),strftime('%Y-%m-%dT%H:%M:%fZ','now'),CASE WHEN locale='ar' THEN 'ترجمة بمساعدة الذكاء الاصطناعي.' ELSE 'Translation assisted by AI.' END FROM editorial_translation_import_46 WHERE locale IN ('en','ar')
   ON CONFLICT(content_id,locale) DO UPDATE SET title=excluded.title,excerpt=excluded.excerpt,body=excluded.body,summary=excluded.summary,updated_at=excluded.updated_at;
INSERT INTO content_translations_extra(content_id,locale,title,excerpt,body,summary,created_at,updated_at)
   SELECT id,locale,title,excerpt,body,summary,strftime('%Y-%m-%dT%H:%M:%fZ','now'),strftime('%Y-%m-%dT%H:%M:%fZ','now') FROM editorial_translation_import_46 WHERE locale IN ('es','pt')
   ON CONFLICT(content_id,locale) DO UPDATE SET title=excluded.title,excerpt=excluded.excerpt,body=excluded.body,summary=excluded.summary,updated_at=excluded.updated_at;
INSERT INTO content_translation_status(content_id,locale,status,error_code,updated_at)
 SELECT id,locale,'ready',NULL,strftime('%Y-%m-%dT%H:%M:%fZ','now') FROM editorial_translation_import_46 WHERE 1
 ON CONFLICT(content_id,locale) DO UPDATE SET status='ready',error_code=NULL,updated_at=excluded.updated_at;
UPDATE translation_queue SET status='ready',last_error=NULL,claimed_by=NULL,lease_expires_at=NULL,next_retry_at=NULL,updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now') WHERE EXISTS(SELECT 1 FROM editorial_translation_import_46 i WHERE i.id=translation_queue.content_id AND i.locale=translation_queue.locale);
DELETE FROM translation_work WHERE EXISTS(SELECT 1 FROM editorial_translation_import_46 i WHERE i.id=translation_work.content_id AND i.locale=translation_work.locale);
DROP TABLE editorial_translation_import_46;
