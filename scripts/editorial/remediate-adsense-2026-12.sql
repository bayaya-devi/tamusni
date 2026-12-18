-- One-off, reversible editorial remediation. The first statement records the
-- prior public fields in content_revisions before any production update.
INSERT INTO content_revisions(id,content_id,editor_user_id,snapshot_json,created_at)
SELECT lower(hex(randomblob(16))),id,NULL,json_object(
  'slug',slug,'type',type,'editorial_format',editorial_format,'status',status,
  'title',title,'excerpt',excerpt,'body',body,'summary',summary,'category',category,
  'author_name',author_name,'cover_url',cover_url,'published_at',published_at,'updated_at',updated_at
),datetime('now')
FROM content_items WHERE slug IN (
  'google-atlas-usage-ia-recherche-scientifique',
  'nasa-blue-origin-reseau-telecommunications-mars',
  'ai-act-transparence-2026','stockage-batteries-2025','debris-orbitaux-fin-de-mission',
  'nouveau-controle-de-formation-de-modeles-pour-l-historique-des-services-de-recherche',
  'un-apprenant-collabore-avec-des-pairs-du-mit-pour-developper-un-livre-d-insights-sur-l-ia',
  'rever-construire-detruire-repeter','discours-de-la-commissaire-lahbib-a-la-conference-resilient-europe',
  'la-nasa-revoit-ses-atterrisseurs-lunaires-pour-viser-2028'
);

UPDATE content_items SET
  type='article', editorial_format='article',
  title='AI Act : ce que les obligations de transparence changent depuis août 2026',
  excerpt='Depuis le 2 août 2026, l’article 50 de l’AI Act impose des obligations de transparence à certains fournisseurs et déployeurs. Voici ce que ces règles visent, et ce qu’elles ne disent pas.',
  summary='Les obligations de transparence de l’AI Act s’appliquent depuis le 2 août 2026 à certains systèmes et contenus. Leur portée dépend du rôle de l’organisation et de l’usage du système.',
  body='## Une règle ciblée, pas une étiquette universelle

Le règlement européen sur l’intelligence artificielle est entré en vigueur en 2024, mais ses dispositions s’appliquent suivant un calendrier progressif. Depuis le 2 août 2026, l’article 50 fixe des obligations de transparence pour certaines situations précises. Il ne crée pas une obligation identique pour tous les logiciels qui utilisent une composante d’IA.

## Informer lorsqu’une interaction ou un contenu peut prêter à confusion

La Commission européenne indique notamment que les personnes doivent pouvoir savoir lorsqu’elles interagissent avec certains systèmes d’IA. Les contenus audio, image ou vidéo générés ou modifiés peuvent aussi devoir être signalés. L’objectif est de réduire les risques de tromperie, sans assimiler toute automatisation à un deepfake.

## Des responsabilités qui dépendent du rôle

Les obligations ne reposent pas toutes sur le même acteur. Un fournisseur qui met un système sur le marché, une organisation qui le déploie et une plateforme qui l’intègre n’occupent pas nécessairement la même place au regard du texte. Les lignes directrices européennes consacrées à l’article 50 insistent sur cette distinction.

## Une mise en conformité concrète

Pour les organisations concernées, le premier travail consiste à cartographier les usages : assistant conversationnel, image synthétique, outil de génération de texte ou système qui modifie un média. Il faut ensuite documenter les informations données à l’utilisateur et les mécanismes de marquage appropriés. Les autorités nationales de surveillance restent centrales pour l’application des règles dans les États membres.

## Ce qui reste à vérifier

Le calendrier et les détails pratiques peuvent varier selon la date de mise sur le marché d’un système et selon son usage. La Commission prévoit notamment une période limitée pour certaines obligations de marquage concernant des systèmes antérieurs au 2 août 2026. Cette page ne remplace pas une analyse juridique au cas par cas.',
  updated_at=datetime('now')
WHERE slug='ai-act-transparence-2026';

UPDATE content_items SET
  type='article', editorial_format='article',
  title='Stockage par batteries : pourquoi la capacité ne suffit pas à transformer un réseau électrique',
  excerpt='La progression du stockage par batteries est réelle, mais son utilité dépend autant de la durée, du raccordement et des règles de marché que du nombre de mégawattheures installés.',
  summary='Les batteries facilitent l’intégration des renouvelables et la flexibilité des réseaux, mais leurs effets varient selon la durée de stockage, le réseau et les usages retenus.',
  body='## Un outil de flexibilité, pas une source d’électricité

Une batterie ne produit pas d’énergie : elle la restitue après l’avoir stockée. Dans un réseau électrique, elle peut absorber une production abondante à un moment donné puis la réinjecter plus tard. Cette capacité est particulièrement utile lorsque l’offre renouvelable et la demande ne coïncident pas dans le temps.

## Ce que mesure réellement la croissance annoncée

Les bilans de l’Agence internationale de l’énergie montrent une progression du stockage par batteries dans de nombreuses régions. Mais comparer les seules capacités installées ne suffit pas. La puissance indique la vitesse à laquelle un système peut charger ou décharger ; l’énergie stockable et la durée indiquent combien de temps il peut soutenir le réseau. Les besoins ne sont donc pas les mêmes pour lisser quelques heures de consommation ou pour couvrir une période prolongée.

## Où les batteries apportent le plus

Elles peuvent contribuer à l’équilibre fréquentiel, limiter certaines congestions locales et décaler une partie de l’électricité solaire vers le soir. Elles peuvent également soutenir des infrastructures critiques pendant une coupure, à condition que leur dimensionnement et leur raccordement aient été prévus pour cet usage.

## Les limites restent structurantes

Le stockage ne remplace ni les lignes électriques, ni la production pilotable, ni les mécanismes de marché. Son efficacité dépend de l’accès au réseau, du prix de l’électricité aux différentes heures, de la sécurité des installations et de la disponibilité des matériaux. Les politiques publiques et les règles de raccordement déterminent donc largement la valeur réelle d’une batterie.

## Lire les chiffres avec prudence

La hausse des installations est un indicateur important de transition énergétique. Elle ne permet toutefois pas, à elle seule, de conclure qu’un pays dispose d’un réseau plus résilient. Pour comprendre l’effet concret, il faut examiner l’emplacement des projets, leur durée, leur usage et leur intégration au système électrique.',
  updated_at=datetime('now')
WHERE slug='stockage-batteries-2025';

UPDATE content_items SET
  type='article', editorial_format='article',
  title='Débris orbitaux : la fin de mission se prépare avant le lancement',
  excerpt='La limitation des débris orbitaux repose sur des choix de conception, des analyses de collision et une stratégie de retrait prévue dès le départ. Elle ne se résume pas à désorbiter un satellite.',
  summary='Les standards de la NASA couvrent la génération de débris, le risque de collision, la rentrée atmosphérique et la planification de fin de mission dès la conception.',
  body='## Un risque construit sur toute la durée d’une mission

Les débris orbitaux ne proviennent pas seulement des satellites arrivés en fin de vie. Ils peuvent être générés lors du déploiement, par une rupture, une explosion accidentelle ou une collision. C’est pourquoi les exigences de la NASA abordent le problème dès la conception, avant que l’engin ne quitte le sol.

## Quatre questions techniques à traiter

La norme NASA-STD-8719.14 demande notamment d’évaluer la génération de débris pendant les opérations normales, le risque de collision avec l’environnement existant, les conséquences d’une rentrée et le devenir du système après la mission. Les analyses doivent aussi prendre en compte les étages de lanceur lorsque cela est applicable.

## Une fin de mission n’est pas toujours une simple désorbitation

Selon l’orbite, la masse et la mission, la solution peut être une rentrée contrôlée, une orbite de rebut ou une autre trajectoire compatible avec la sécurité. Le bon choix dépend de contraintes physiques et opérationnelles. Il doit être accompagné d’une estimation de la durée de vie orbitale et des risques associés.

## Des outils pour rendre l’évaluation vérifiable

La NASA met à disposition un logiciel d’évaluation des débris, le Debris Assessment Software. Son rôle n’est pas de garantir à lui seul la fiabilité d’une mission : il aide les équipes à analyser les exigences relatives aux débris, à la vulnérabilité, à la durée post-mission et à la sécurité de rentrée.

## Pourquoi le sujet dépasse les seules agences spatiales

Les pratiques de limitation concernent aussi les opérateurs commerciaux et les régulateurs. À mesure que le nombre d’objets en orbite augmente, les décisions de conception prises pour une mission peuvent peser sur la sécurité des missions suivantes. Prévoir la fin de mission dès le départ est donc une mesure de sûreté collective, autant qu’une obligation de programme.',
  updated_at=datetime('now')
WHERE slug='debris-orbitaux-fin-de-mission';

UPDATE content_items SET
  type='article', editorial_format='article',
  title='Google ATLAS : ce que les données déclarées disent — et ne disent pas — de l’usage de l’IA dans la recherche',
  excerpt='Le programme AI & Economy ATLAS décrit une diffusion rapide de l’IA dans les tâches scientifiques. Ses résultats éclairent les usages, mais ne mesurent pas automatiquement des découvertes ou des gains de productivité généralisables.',
  summary='Les données associées à AI & Economy ATLAS montrent une adoption de l’IA dans les activités de recherche, tout en rappelant que les mesures publiées reposent sur des corpus et déclarations qui ont leurs limites.',
  body='## Mesurer les usages plutôt que promettre des découvertes

Le projet AI & Economy ATLAS de Google propose des données sur les usages de systèmes d’IA dans le travail et la recherche. Dans son volet consacré aux scientifiques, Google décrit une enquête et une analyse de modèles spécialisés. Le résultat le plus utile n’est pas une promesse de découverte automatique : il montre surtout que les outils de langage et les modèles de domaine ne sont pas utilisés pour les mêmes tâches.

## Des outils généralistes et spécialisés

Les modèles de langage peuvent aider à rédiger, rechercher ou organiser des informations dans des disciplines diverses. Les modèles spécialisés sont davantage associés à des activités comme la santé, les sciences de la vie, la prédiction ou la simulation. Cette distinction compte : une adoption élevée d’outils généralistes ne signifie pas qu’une discipline a automatisé ses méthodes expérimentales.

## Le temps gagné reste une donnée déclarative

Les scientifiques interrogés par Google déclarent des gains de temps. Ces réponses sont intéressantes pour comprendre les pratiques, mais elles ne démontrent pas à elles seules une hausse de la qualité scientifique ou de la reproductibilité. La validation expérimentale, l’accès aux équipements et l’examen par les pairs restent des étapes qui ne se réduisent pas à une interaction avec un modèle.

## Pourquoi les ensembles de données doivent être lus avec méthode

ATLAS repose sur des données agrégées et désidentifiées issues de produits Google, ainsi que sur des enquêtes ou études associées. Cela donne une vision utile d’une partie des usages, pas une photographie exhaustive de tous les laboratoires ni de toutes les régions. Les résultats doivent donc être interprétés dans leur périmètre de collecte.

## L’enjeu pour la recherche

L’intérêt de ces travaux est d’identifier les tâches où l’IA devient un outil courant et celles où elle reste limitée par les données, la vérification ou les contraintes matérielles. Pour les institutions scientifiques, la question centrale n’est pas seulement d’adopter un outil : il faut pouvoir évaluer ses résultats, conserver la traçabilité des analyses et protéger les données utilisées.',
  updated_at=datetime('now')
WHERE slug='google-atlas-usage-ia-recherche-scientifique';

UPDATE content_items SET
  title='La NASA confie à Blue Origin un futur relais de télécommunications pour Mars',
  excerpt='La NASA a attribué à Blue Origin un contrat plafonné à environ 700 millions de dollars pour développer un orbiteur de relais. La livraison est visée fin 2028, pour une mise en service envisagée autour de Mars en 2030.',
  summary='Le contrat de la NASA porte sur le développement d’un relais de télécommunications martien. Il ne correspond ni à un atterrisseur lunaire ni à un réseau déjà opérationnel.',
  body='## Un relais autour de Mars, pas un atterrisseur

La NASA a annoncé le 1er septembre 2026 avoir sélectionné Blue Origin pour développer le Mars Telecommunications Network. Le projet concerne un engin placé en orbite autour de Mars afin de relayer des données, des images, des informations de navigation et des communications critiques. Il ne s’agit pas d’un atterrisseur, ni d’un élément du système d’alunissage Artemis.

## Ce que couvre le contrat

Le contrat est à prix ferme et sa valeur potentielle maximale est d’environ 700 millions de dollars. Selon la NASA, Blue Origin doit concevoir, développer, intégrer, lancer puis exploiter l’orbiteur. La livraison à l’agence est attendue au plus tard le 31 décembre 2028 ; cette étape ne signifie pas encore une exploitation autour de Mars.

## Pourquoi un réseau dédié

Les missions martiennes produisent des images, données scientifiques et informations de navigation qui doivent être relayées vers la Terre. À mesure que les missions robotiques se multiplient, la capacité et la souplesse du réseau deviennent un enjeu d’infrastructure. La NASA présente ce projet comme une composante de son architecture Space Communications and Navigation.

## Un calendrier qui reste à exécuter

La NASA vise une mise en service autour de Mars en 2030. Blue Origin décrit son Mars Telecommunications Orbiter comme un projet de relais à haut débit ; le système doit encore passer par les phases de développement, d’intégration, de lancement et de mise en service. Ces échéances sont des objectifs de programme, non la description d’un service déjà disponible.

## Ce que cela prépare

L’initiative s’inscrit dans la stratégie Moon to Mars de la NASA, qui associe missions robotiques, communications et préparation de l’exploration humaine. Sa valeur immédiate est surtout de planifier une capacité de relais dédiée avant que les besoins de données ne dépassent les moyens existants.',
  updated_at=datetime('now')
WHERE slug='nasa-blue-origin-reseau-telecommunications-mars';

UPDATE content_items SET
  title='Google sépare l’historique de recherche du choix d’entraîner ses modèles d’IA',
  excerpt='Google annonce un réglage permettant de conserver l’historique de certains services de recherche tout en refusant l’usage des activités futures pour l’entraînement de modèles génératifs.',
  summary='Le nouveau réglage dissocie la conservation de l’historique de recherche et le choix concernant l’usage futur de certaines activités pour l’entraînement de modèles génératifs.',
  body='Google déploie un nouveau réglage pour Search Services History. Selon l’entreprise, il permettra de conserver l’historique de services tels que Google Search, Maps ou Shopping tout en refusant que les activités futures concernées servent à entraîner ses modèles génératifs.

Le changement porte sur le choix d’entraînement, pas sur une suppression automatique de l’historique. Les utilisateurs doivent donc distinguer la conservation de leurs activités, les préférences de personnalisation et l’usage futur éventuel pour l’entraînement.

Google indique que le déploiement sera progressif. Tant que le nouveau réglage n’apparaît pas dans un compte, les contrôles existants peuvent rester applicables. La page d’aide de Google précise aussi que la portée concerne les activités futures relevant de ce paramètre.

Pour les utilisateurs, l’intérêt est de pouvoir dissocier deux décisions qui étaient plus étroitement liées : garder un historique utile à certains services et refuser, lorsque l’option est disponible, son emploi pour l’amélioration de modèles génératifs.',
  updated_at=datetime('now')
WHERE slug='nouveau-controle-de-formation-de-modeles-pour-l-historique-des-services-de-recherche';

UPDATE content_items SET
  title='Robotique de combat au MIT : apprendre la conception par des machines mises à l’épreuve',
  excerpt='Le MIT Combat Robotics Club utilise des compétitions de robots pour former ses membres à la conception, l’électronique, la fabrication et l’itération technique.',
  summary='Le club de robotique de combat du MIT illustre une formation pratique où conception, fabrication, essais et amélioration se succèdent sur des robots réels.',
  body='Le MIT Combat Robotics Club est une équipe étudiante consacrée à la conception et à la compétition de robots de combat. Derrière la formule spectaculaire, son intérêt technologique tient au cycle de travail : imaginer une architecture, fabriquer des pièces, mesurer les défaillances, puis améliorer le système.

Selon MIT News et le club, les étudiants travaillent notamment la conception assistée par ordinateur, l’analyse de structures, l’usinage, le soudage, l’électronique et les systèmes d’entraînement. Les compétitions servent de test en conditions réelles : une panne ou une rupture fournit un retour direct sur les choix de matériaux, de transmission et de protection.

Cette approche ne transforme pas la robotique de combat en modèle pour tous les robots. Elle montre toutefois pourquoi les projets matériels demandent des boucles d’essai courtes et documentées. Pour les nouveaux membres, la construction de petits robots permet de participer avant de rejoindre les sous-équipes qui travaillent sur des machines plus complexes.

Le sujet relève donc moins du spectacle que de l’apprentissage par prototypage : une discipline où la fiabilité, la sécurité et la capacité à réparer comptent autant que la performance.',
  updated_at=datetime('now')
WHERE slug='rever-construire-detruire-repeter';

UPDATE content_items SET status='archived',updated_at=datetime('now')
WHERE slug IN (
  'un-apprenant-collabore-avec-des-pairs-du-mit-pour-developper-un-livre-d-insights-sur-l-ia',
  'discours-de-la-commissaire-lahbib-a-la-conference-resilient-europe'
);

UPDATE content_items SET
  cover_url='/images/editorial/nasa-lunar-landers-2028.svg',
  image_disclosure='Illustration graphique originale TAMUSNI ; elle ne constitue pas une photographie documentaire.',
  body='La NASA a présenté une révision des opérations prévues pour les atterrisseurs habités développés par SpaceX et Blue Origin. Artemis III doit désormais servir à tester, en orbite terrestre basse, le rendez-vous et l’amarrage entre Orion et des versions d’essai des deux systèmes.

Pour les missions lunaires suivantes, chaque fournisseur devra démontrer son atterrisseur sans équipage avant certification par la NASA. L’agence vise un retour d’astronautes sur la surface lunaire en 2028, sans désigner à ce stade le fournisseur du premier alunissage.

Ce calendrier décrit une cible de programme. Les démonstrations, les essais en vol et la certification restent des étapes nécessaires avant une mission habitée vers la surface lunaire.',
  updated_at=datetime('now')
WHERE slug='la-nasa-revoit-ses-atterrisseurs-lunaires-pour-viser-2028';

INSERT INTO content_sources(id,content_id,label,url,publisher,created_at)
SELECT lower(hex(randomblob(16))),id,'Article 50 — obligations de transparence','https://digital-strategy.ec.europa.eu/en/faqs/transparency-obligations-under-article-50-ai-act','Commission européenne',datetime('now') FROM content_items WHERE slug='ai-act-transparence-2026';
INSERT INTO content_sources(id,content_id,label,url,publisher,created_at)
SELECT lower(hex(randomblob(16))),id,'Lignes directrices relatives aux obligations de transparence','https://digital-strategy.ec.europa.eu/en/library/guidelines-transparency-obligations-providers-and-deployers-ai-systems','Commission européenne',datetime('now') FROM content_items WHERE slug='ai-act-transparence-2026';
INSERT INTO content_sources(id,content_id,label,url,publisher,created_at)
SELECT lower(hex(randomblob(16))),id,'Global Energy Review 2026','https://www.iea.org/reports/global-energy-review-2026','Agence internationale de l’énergie',datetime('now') FROM content_items WHERE slug='stockage-batteries-2025';
INSERT INTO content_sources(id,content_id,label,url,publisher,created_at)
SELECT lower(hex(randomblob(16))),id,'Orbital Debris Program Office — mitigation','https://www.orbitaldebris.jsc.nasa.gov/mitigation/','NASA',datetime('now') FROM content_items WHERE slug='debris-orbitaux-fin-de-mission';
INSERT INTO content_sources(id,content_id,label,url,publisher,created_at)
SELECT lower(hex(randomblob(16))),id,'Debris Assessment Software','https://www.nasa.gov/odpo/debris-assessment-software/','NASA',datetime('now') FROM content_items WHERE slug='debris-orbitaux-fin-de-mission';
INSERT INTO content_sources(id,content_id,label,url,publisher,created_at)
SELECT lower(hex(randomblob(16))),id,'AI & Economy ATLAS 2.0','https://ai.google/static/documents/GoogleATLAS2.0.pdf','Google',datetime('now') FROM content_items WHERE slug='google-atlas-usage-ia-recherche-scientifique';
INSERT INTO content_sources(id,content_id,label,url,publisher,created_at)
SELECT lower(hex(randomblob(16))),id,'Mars Telecommunications Orbiter','https://www.blueorigin.com/mars-telecommunications-orbiter','Blue Origin',datetime('now') FROM content_items WHERE slug='nasa-blue-origin-reseau-telecommunications-mars';
INSERT INTO content_sources(id,content_id,label,url,publisher,created_at)
SELECT lower(hex(randomblob(16))),id,'Aide Google — réglage Search Services History','https://support.google.com/websearch/answer/18989250','Google',datetime('now') FROM content_items WHERE slug='nouveau-controle-de-formation-de-modeles-pour-l-historique-des-services-de-recherche';
INSERT INTO content_sources(id,content_id,label,url,publisher,created_at)
SELECT lower(hex(randomblob(16))),id,'MIT Combat Robotics Club','https://web.mit.edu/combatrobotics/www/index.html','MIT',datetime('now') FROM content_items WHERE slug='rever-construire-detruire-repeter';

