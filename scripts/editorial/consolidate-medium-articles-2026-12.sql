-- Reversible, targeted consolidation. It records the prior public fields
-- before strengthening three source-led articles; identifiers, slugs and dates stay unchanged.
INSERT INTO content_revisions(id,content_id,editor_user_id,snapshot_json,created_at)
SELECT lower(hex(randomblob(16))),id,NULL,json_object(
  'slug',slug,'type',type,'editorial_format',editorial_format,'status',status,
  'title',title,'excerpt',excerpt,'body',body,'summary',summary,'category',category,
  'author_name',author_name,'cover_url',cover_url,'published_at',published_at,'updated_at',updated_at
),datetime('now')
FROM content_items WHERE slug IN (
  'lithium-ion-marche-150-milliards-aie',
  'nasa-terran-r-contrat-lancements',
  'webb-ic348-naines-brunes-deux-jupiter'
);

UPDATE content_items SET
  body='## Un marché devenu infrastructure

Dans son bilan de 2026, l’Agence internationale de l’énergie estime que le marché mondial des batteries lithium-ion a dépassé 150 milliards de dollars en 2025. Le chiffre ne décrit pas seulement l’électronique grand public : ces batteries sont devenues importantes pour les véhicules électriques, la flexibilité des réseaux, les centres de données, les drones et la robotique.

## Une chaîne d’innovations internationales

L’AIE rappelle que le lithium-ion n’est pas né d’un seul laboratoire. Les bases scientifiques ont été établies dans plusieurs pays après le choc pétrolier de 1973-1974, avant une commercialisation dans l’électronique portable japonaise au début des années 1990. La production à grande échelle, l’apprentissage industriel et la demande des véhicules électriques ont ensuite changé l’échelle du marché.

## Pourquoi le coût ne suffit pas

La baisse du prix des cellules a rendu de nouveaux usages possibles, mais une batterie reste un système : matériaux, fabrication, électronique de puissance, logiciel, raccordement et sécurité comptent ensemble. Dans les réseaux, sa valeur dépend aussi de sa puissance, de sa durée de décharge et du moment où l’électricité est disponible. Une capacité annoncée en gigawattheures ne répond donc pas, à elle seule, à une question de résilience.

## Une concentration qui devient stratégique

La montée du marché s’accompagne de chaînes d’approvisionnement concentrées. L’AIE signale notamment le poids de la Chine dans la fabrication des batteries et des véhicules électriques. Cette concentration peut améliorer les coûts par effet d’échelle, mais elle expose aussi les acheteurs aux dépendances industrielles, aux matières premières et aux choix de politique commerciale.

## Ce que le chiffre de 150 milliards ne dit pas

La valeur du marché ne mesure ni la durée de vie des produits, ni leur recyclage, ni l’impact de chaque chimie. Pour lire les annonces industrielles, il faut regarder à la fois la technologie, la localisation de la production, l’usage prévu et la capacité à récupérer les matériaux. C’est à cette condition que l’histoire du lithium-ion devient une lecture utile de la transition énergétique, plutôt qu’un simple indicateur de marché.',
  excerpt='Le lithium-ion a dépassé le stade de l’électronique grand public : l’AIE le décrit comme une infrastructure clé, dont la valeur dépend aussi des chaînes d’approvisionnement, du réseau et du recyclage.',
  summary='L’AIE retrace le passage du lithium-ion du laboratoire à un marché de plus de 150 milliards de dollars, tout en soulignant les dépendances industrielles et les limites des seuls chiffres de capacité.',
  updated_at=datetime('now')
WHERE slug='lithium-ion-marche-150-milliards-aie';

UPDATE content_items SET
  body='## Une entrée dans un contrat, pas une mission

La NASA a annoncé le 9 septembre 2026 l’ajout de Terran R, le lanceur de Relativity Space, au contrat NASA Launch Services II. Cette décision rend le service éligible à de futures commandes de l’agence. Elle ne désigne toutefois ni une charge utile précise, ni une date de lancement NASA, ni le financement d’une mission particulière.

## Comment fonctionne le dispositif NLS II

NLS II est un contrat à fournisseurs multiples et à commandes successives. Son mécanisme d’intégration permet à de nouveaux prestataires de concourir régulièrement, et à des prestataires déjà retenus d’ajouter un véhicule. La période de commande court jusqu’en juin 2030 ; la période globale d’exécution va jusqu’en décembre 2032. L’objectif est de préserver plusieurs options de lancement plutôt que de lier toutes les missions à un seul lanceur.

## Ce que la NASA peut acheter ensuite

Le Launch Services Program peut associer des missions scientifiques, technologiques ou de vol habité aux services disponibles au contrat. L’agence peut aussi fournir ce type de service à d’autres organismes publics américains. Le statut contractuel de Terran R ouvre donc une possibilité de concurrence future : il ne vaut pas certification d’un lancement précis.

## Un véhicule encore attendu en vol

La page de planification de la NASA mentionne un premier vol de Terran R prévu en 2027 depuis la Floride pour des satellites du programme R5. Ce calendrier reste un objectif de programme. Le fait qu’un lanceur soit ajouté à NLS II ne remplace ni ses essais, ni ses démonstrations de vol, ni l’évaluation de la mission qui pourrait un jour lui être confiée.

## La distinction importante pour le lecteur

L’annonce signale que la NASA élargit son portefeuille de lanceurs commerciaux potentiels. Elle ne permet pas d’affirmer que Terran R a déjà une mission NASA attribuée ou qu’il a été validé en vol par l’agence. Cette nuance est essentielle dans un secteur où contrats-cadres, démonstrations et commandes opérationnelles correspondent à des étapes différentes.',
  excerpt='Terran R rejoint le cadre contractuel NLS II de la NASA. Le lanceur devient éligible à de futures missions, sans qu’une commande NASA ni une validation en vol soient annoncées.',
  summary='L’ajout de Terran R à NLS II ouvre l’accès à de futures commandes NASA, mais ne constitue ni l’attribution d’une mission ni une certification opérationnelle.',
  updated_at=datetime('now')
WHERE slug='nasa-terran-r-contrat-lancements';

UPDATE content_items SET
  body='## Une région où naissent étoiles et objets très légers

La région IC 348, située à environ 1 000 années-lumière dans la constellation de Persée, abrite de jeunes étoiles, du gaz et de la poussière. Les observations du télescope spatial James Webb y servent aussi à rechercher des naines brunes : des objets formés comme des étoiles, mais trop peu massifs pour entretenir durablement la fusion de l’hydrogène.

## Des masses proches de la limite étudiée

La NASA rapporte que les observations récentes de Webb dans IC 348 ont identifié des naines brunes dont la masse atteint environ deux fois celle de Jupiter. Une étude précédente de cette même région avait déjà descendu le seuil observé vers trois à quatre masses de Jupiter. La nouvelle campagne combine l’imagerie NIRCam et des observations spectroscopiques NIRSpec pour caractériser les candidats.

## Pourquoi la spectroscopie compte

Une image ne suffit pas à déterminer la nature d’un objet faible. Les couleurs et la luminosité permettent de sélectionner des candidats ; les spectres aident ensuite à contraindre leurs propriétés et leur masse. Cette méthode ne transforme pas ces objets en planètes errantes : elle teste au contraire la limite basse des objets produits par les mécanismes de formation stellaire.

## Ce que le résultat met à l’épreuve

Les modèles cherchent à comprendre jusqu’où la fragmentation des nuages peut créer des objets isolés de faible masse. Les sources NASA présentent ces objets comme un défi pour les scénarios de formation : ils sont moins massifs que beaucoup d’objets étudiés auparavant, mais leur interprétation dépend encore des modèles, de l’âge supposé du groupe et des données supplémentaires.

## Une question plus large que la photographie

La valeur scientifique d’IC 348 tient à la comparaison avec d’autres régions de formation d’étoiles. En accumulant des observations homogènes, les équipes peuvent déterminer si ces objets très légers sont rares, liés à un environnement particulier ou représentatifs d’une limite plus générale. Webb apporte une mesure plus fine ; il ne clôt pas à lui seul le débat sur l’origine des naines brunes.',
  excerpt='Dans IC 348, Webb détecte des naines brunes très peu massives. La combinaison d’imagerie et de spectroscopie aide à explorer la limite basse de la formation stellaire.',
  summary='Les données de Webb dans IC 348 étendent l’étude des naines brunes vers des masses proches de deux fois celle de Jupiter et interrogent les modèles de formation stellaire.',
  updated_at=datetime('now')
WHERE slug='webb-ic348-naines-brunes-deux-jupiter';

INSERT INTO content_sources(id,content_id,label,url,publisher,created_at)
SELECT lower(hex(randomblob(16))),id,'Global battery markets are growing strongly — and so are the supply risks','https://www.iea.org/commentaries/global-battery-markets-are-growing-strongly-and-so-are-the-supply-risks','Agence internationale de l’énergie',datetime('now')
FROM content_items WHERE slug='lithium-ion-marche-150-milliards-aie';

INSERT INTO content_sources(id,content_id,label,url,publisher,created_at)
SELECT lower(hex(randomblob(16))),id,'Launch Services Program — Terran R','https://www.nasa.gov/kennedy/launch-services-program/','NASA',datetime('now')
FROM content_items WHERE slug='nasa-terran-r-contrat-lancements';

INSERT INTO content_sources(id,content_id,label,url,publisher,created_at)
SELECT lower(hex(randomblob(16))),id,'NASA’s Webb Reveals Dynamic Panorama of Star Formation','https://science.nasa.gov/missions/webb/nasas-webb-reveals-dynamic-panorama-of-star-formation/','NASA',datetime('now')
FROM content_items WHERE slug='webb-ic348-naines-brunes-deux-jupiter';

-- Close only stale jobs whose editorial run proves the deadline already
-- published or ended with no eligible material. Other recoverable jobs remain due.
UPDATE automation_jobs
SET status='completed',finished_at=datetime('now'),last_error=NULL,next_attempt_at=NULL,
    waiting_reason=NULL,lock_token=NULL,lock_expires_at=NULL,updated_at=datetime('now'),
    result_json=json_object('outcome','completed_no_content','reason','NO_ELIGIBLE_CONTENT')
WHERE job_type='editorial_publication' AND idempotency_key IN (
  'editorial:2026-11-01','editorial:2026-11-23','editorial:2026-11-29','editorial:2026-12-03'
) AND status='retry_pending';

UPDATE automation_jobs
SET status='completed',finished_at=datetime('now'),last_error=NULL,next_attempt_at=NULL,
    waiting_reason=NULL,lock_token=NULL,lock_expires_at=NULL,updated_at=datetime('now'),
    result_json=json_object('outcome','already_published')
WHERE job_type='editorial_publication' AND idempotency_key IN (
  'editorial:2026-11-25','editorial:2026-12-01','editorial:2026-12-05'
) AND status='retry_pending';
