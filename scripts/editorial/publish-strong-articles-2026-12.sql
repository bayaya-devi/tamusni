-- Three source-led explainers, published only in French. Other locales remain
-- explicitly pending and therefore stay out of public indexes until translated.

INSERT INTO content_items(id,slug,type,editorial_format,status,title,excerpt,body,summary,category,author_name,cover_url,fact_check_status,published_at,created_at,updated_at,automated,image_disclosure,source_language)
VALUES
('editorial-nist-deepfake-2026','nist-cadre-evaluation-deepfakes-preuves','article','article','published','Deepfakes : pourquoi le NIST veut d’abord mesurer les outils de détection','Le NIST lance une consultation et des ressources d’évaluation pour les laboratoires de criminalistique. L’objectif n’est pas de promettre un détecteur infaillible, mais de construire des méthodes comparables et vérifiables.','## Un problème de preuve plus que de simple image

Les images, voix et vidéos synthétiques deviennent plus convaincantes, mais aucune technique unique ne permet de les distinguer systématiquement d’un contenu authentique. Pour les laboratoires de criminalistique, l’enjeu n’est donc pas seulement de repérer un artefact : il faut pouvoir expliquer comment un outil a été évalué, dans quelles conditions il fonctionne et où se situent ses limites.

## Ce que le NIST met en chantier

Le National Institute of Standards and Technology a annoncé le 17 décembre 2026 une initiative destinée à recueillir les méthodes employées par les examinateurs et à préparer un cadre d’évaluation. L’agence sollicite les praticiens au moyen d’une demande d’informations et publie des ressources pédagogiques pour aider les laboratoires à valider leurs propres outils et procédures.

## Évaluer plutôt que décréter

Le projet vise à aboutir à un ensemble de tests et de lignes directrices. Cette approche est importante : un modèle de détection peut donner de bons résultats sur des contenus connus et échouer sur une nouvelle technique de génération, sur une compression vidéo ou sur un enregistrement dégradé. Une évaluation utile doit donc préciser les jeux de données, les métriques et les scénarios testés.

## Un cadre volontaire, mais concret

Le projet s’inscrit dans les travaux du NIST sur la gestion des risques des systèmes avancés. Ces documents ne remplacent ni une expertise judiciaire ni les règles de procédure applicables dans chaque pays. Ils peuvent en revanche aider les organisations à comparer les performances de leurs outils avant de les employer sur des éléments de preuve.

## Ce que le public peut en retenir

La détection des deepfakes ne sera pas résolue par un bouton universel. La démarche du NIST met l’accent sur la méthode : documenter les tests, connaître les taux d’erreur et conserver une vérification humaine qualifiée lorsque l’enjeu est élevé.','Le NIST prépare un cadre d’évaluation des outils de détection de deepfakes afin d’aider les laboratoires à mesurer leurs performances et leurs limites.','Cybersécurité','Rédaction TAMUSNI avec assistance IA','/images/editorial/nist-deepfake-framework.svg','verified',strftime('%Y-%m-%dT%H:%M:%fZ','now'),strftime('%Y-%m-%dT%H:%M:%fZ','now'),strftime('%Y-%m-%dT%H:%M:%fZ','now'),0,'Illustration graphique originale TAMUSNI ; elle ne constitue pas une photographie documentaire.','fr'),
('editorial-imap-heliosphere-2026','imap-cartographie-bord-systeme-solaire','article','article','published','IMAP : les premières cartes du bord du Système solaire révèlent une frontière plus mouvante','Les six premiers mois de données de la mission IMAP apportent de nouveaux indices sur l’héliosphère, la vaste bulle formée par le vent solaire autour du Système solaire.','## Cartographier une frontière invisible

L’héliosphère est la région dominée par le vent solaire et le champ magnétique du Soleil. Elle forme une vaste bulle autour du Système solaire et interagit avec le milieu interstellaire. Sa forme ne peut pas être photographiée directement comme une planète : les scientifiques la déduisent de particules énergétiques et de champs mesurés à distance.

## Les premiers résultats d’IMAP

La NASA indique que les six premiers mois d’observations d’IMAP ont mis en évidence de nouvelles structures à la limite de cette région. Parmi elles, un filament suggère que le bord de l’héliosphère n’est pas une enveloppe lisse et immobile. Les données apportent aussi des précisions sur la queue de l’héliosphère et sur les champs magnétiques interstellaires voisins.

## Pourquoi cette cartographie compte

L’héliosphère contribue à moduler une partie des particules énergétiques venant de l’espace interstellaire. Comprendre sa forme et ses variations aide à mieux décrire l’environnement dans lequel évoluent les sondes lointaines, mais aussi le voisinage galactique immédiat du Soleil. Le sujet relève de la physique des plasmas autant que de l’astronomie.

## Une mission conçue pour accumuler les données

Lancée en 2025, IMAP observe depuis le point de Lagrange L1, entre la Terre et le Soleil. Les premières cartes constituent un début de mission, pas une description définitive. Les structures détectées doivent être suivies dans le temps et confrontées à des modèles physiques pour distinguer les effets durables des variations temporaires.

## Une science de la patience

La valeur d’IMAP tient moins à une image spectaculaire qu’à la continuité de ses mesures. Chaque nouvelle période d’observation peut préciser la géométrie de l’héliosphère et les conditions du milieu interstellaire local.','Les premières données d’IMAP suggèrent que l’héliosphère présente des structures complexes et évolutives, dont l’interprétation demandera des observations continues.','Espace','Rédaction TAMUSNI avec assistance IA','/images/editorial/imap-heliosphere.svg','verified',strftime('%Y-%m-%dT%H:%M:%fZ','now'),strftime('%Y-%m-%dT%H:%M:%fZ','now'),strftime('%Y-%m-%dT%H:%M:%fZ','now'),0,'Illustration graphique originale TAMUSNI ; elle ne constitue pas une photographie documentaire.','fr'),
('editorial-esa-casas-2026','esa-casas-reseau-satellites-ia','article','article','published','ESA : ce que le projet CASAS cherche à tester avant de parler d’essaims de satellites IA','L’ESA ouvre une première phase de recherche pour optimiser le routage dans de futurs réseaux spatiaux. Il s’agit d’un démonstrateur et d’une feuille de route technologique, non d’un essaim opérationnel.','## Un problème de réseau avant un problème d’intelligence artificielle

Les réseaux de satellites futurs devront acheminer des données entre plateformes, terminaux et stations au sol dans des conditions variables. Lorsqu’un lien est indisponible ou qu’une charge augmente, le réseau doit pouvoir choisir un autre chemin sans perdre les contraintes de sécurité et de délai. C’est ce problème de coordination que le projet CASAS de l’Agence spatiale européenne entend explorer.

## Une première phase, pas une constellation déployée

L’ESA travaille avec l’entreprise allemande NeuralAgent sur la première phase du programme Cognitive Artificial Intelligence-Swarm Satellites. L’objectif annoncé est de produire un jumeau numérique spatial capable de démontrer l’optimisation du routage des signaux dans de possibles futurs réseaux européens de communications optiques.

## Ce que signifie un jumeau numérique dans ce contexte

Le démonstrateur doit reproduire, dans un environnement de simulation, le comportement de plateformes, de terminaux et de processeurs distribués. Il permet de tester des règles de routage et des charges de calcul avant de les embarquer sur des systèmes réels. Les résultats d’une simulation ne valent pas encore validation en orbite, mais ils peuvent réduire les risques d’architecture.

## Des promesses à encadrer

L’expression essaim de satellites évoque une autonomie généralisée. Le communiqué de l’ESA décrit pourtant une feuille de route progressive : coordination de systèmes développés séparément, calcul partagé et démonstrations technologiques. Les questions de cybersécurité, de contrôle au sol, de compatibilité entre opérateurs et de résilience restent déterminantes.

## Pourquoi suivre ce projet

Les communications spatiales deviennent une infrastructure critique pour l’observation, la navigation et les services de connectivité. CASAS est intéressant parce qu’il traite l’IA comme un moyen d’optimiser un système distribué, et non comme une promesse abstraite d’autonomie.','CASAS est une phase de recherche de l’ESA sur le routage et le calcul distribués dans de futurs réseaux spatiaux ; aucune constellation autonome n’est encore annoncée comme opérationnelle.','Innovation','Rédaction TAMUSNI avec assistance IA','/images/editorial/esa-orbital-network.svg','verified',strftime('%Y-%m-%dT%H:%M:%fZ','now'),strftime('%Y-%m-%dT%H:%M:%fZ','now'),strftime('%Y-%m-%dT%H:%M:%fZ','now'),0,'Illustration graphique originale TAMUSNI ; elle ne constitue pas une photographie documentaire.','fr');

INSERT INTO content_sources(id,content_id,label,url,publisher,created_at) VALUES
(lower(hex(randomblob(16))),'editorial-nist-deepfake-2026','NIST — initiative sur l’évaluation des deepfakes','https://www.nist.gov/news-events/news/2026/12/nist-initiates-effort-help-distinguish-deepfakes-real-evidence','NIST',strftime('%Y-%m-%dT%H:%M:%fZ','now')),
(lower(hex(randomblob(16))),'editorial-nist-deepfake-2026','NIST SP 2400-101 — projet de cadre de gestion des risques','https://nvlpubs.nist.gov/nistpubs/SpecialPublications/NIST.SP.2400-101.ipd.pdf','NIST',strftime('%Y-%m-%dT%H:%M:%fZ','now')),
(lower(hex(randomblob(16))),'editorial-imap-heliosphere-2026','NASA — premiers résultats d’IMAP','https://science.nasa.gov/science-research/heliophysics/nasas-imap-reveals-new-structures-at-solar-systems-edge/','NASA',strftime('%Y-%m-%dT%H:%M:%fZ','now')),
(lower(hex(randomblob(16))),'editorial-esa-casas-2026','ESA RNC — programme CASAS','https://resilience.esa.int/news','Agence spatiale européenne',strftime('%Y-%m-%dT%H:%M:%fZ','now'));

INSERT INTO content_translation_status(content_id,locale,status,error_code,updated_at) VALUES
('editorial-nist-deepfake-2026','fr','ready',NULL,strftime('%Y-%m-%dT%H:%M:%fZ','now')),('editorial-nist-deepfake-2026','ar','pending',NULL,strftime('%Y-%m-%dT%H:%M:%fZ','now')),('editorial-nist-deepfake-2026','en','pending',NULL,strftime('%Y-%m-%dT%H:%M:%fZ','now')),('editorial-nist-deepfake-2026','es','pending',NULL,strftime('%Y-%m-%dT%H:%M:%fZ','now')),('editorial-nist-deepfake-2026','pt','pending',NULL,strftime('%Y-%m-%dT%H:%M:%fZ','now')),
('editorial-imap-heliosphere-2026','fr','ready',NULL,strftime('%Y-%m-%dT%H:%M:%fZ','now')),('editorial-imap-heliosphere-2026','ar','pending',NULL,strftime('%Y-%m-%dT%H:%M:%fZ','now')),('editorial-imap-heliosphere-2026','en','pending',NULL,strftime('%Y-%m-%dT%H:%M:%fZ','now')),('editorial-imap-heliosphere-2026','es','pending',NULL,strftime('%Y-%m-%dT%H:%M:%fZ','now')),('editorial-imap-heliosphere-2026','pt','pending',NULL,strftime('%Y-%m-%dT%H:%M:%fZ','now')),
('editorial-esa-casas-2026','fr','ready',NULL,strftime('%Y-%m-%dT%H:%M:%fZ','now')),('editorial-esa-casas-2026','ar','pending',NULL,strftime('%Y-%m-%dT%H:%M:%fZ','now')),('editorial-esa-casas-2026','en','pending',NULL,strftime('%Y-%m-%dT%H:%M:%fZ','now')),('editorial-esa-casas-2026','es','pending',NULL,strftime('%Y-%m-%dT%H:%M:%fZ','now')),('editorial-esa-casas-2026','pt','pending',NULL,strftime('%Y-%m-%dT%H:%M:%fZ','now'));
