-- Original learning material. Published resources remain behind Pro entitlements.
INSERT OR IGNORE INTO pro_resources(id,service,kind,locale,title,body,status,created_at,updated_at) VALUES
('campus-fr-glossaire-ia','campus','glossary','fr','Glossaire de l’intelligence artificielle',
'Apprentissage automatique — Méthode qui ajuste un modèle à partir d’exemples. Les performances dépendent des données et de la tâche choisie.

Jeu de test — Ensemble réservé à l’évaluation finale. Le consulter pendant l’entraînement peut donner une estimation trop optimiste.

Biais — Écart systématique pouvant affecter les résultats pour certains groupes ou situations. Il faut préciser le contexte avant de conclure.

Source : https://www.nist.gov/itl/ai-risk-management-framework','published','2027-01-01T00:00:00Z','2027-01-01T00:00:00Z'),
('campus-fr-atelier-evaluation','campus','worksheet','fr','Atelier — Évaluer une réponse générée',
'Choisissez une question factuelle et une source primaire accessible. Demandez une réponse à un outil de génération, puis relevez séparément chaque affirmation vérifiable.

Pour chaque affirmation, indiquez la source, la date et si elle confirme réellement la réponse. Notez les éléments absents ou incertains. Comparez les résultats de deux formulations de la même question.

En classe, discutez des limites de cet exercice. Une réponse bien rédigée peut contenir une erreur et une source unique ne suffit pas toujours.

Source : https://www.unesco.org/en/digital-education/artificial-intelligence','published','2027-01-01T00:00:00Z','2027-01-01T00:00:00Z'),
('campus-fr-quiz-accessibilite','campus','quiz','fr','Quiz — Accessibilité numérique',
'{"question":"Quel choix aide une personne qui navigue au clavier ?","options":["Un indicateur de focus visible","Une image décorative plus grande","Un texte plus pâle"],"answer":0,"explanation":"Un focus visible permet de repérer le composant actif au clavier. Il faut aussi que les commandes soient utilisables au clavier.","source":"https://www.w3.org/TR/WCAG22/"}',
'published','2027-01-01T00:00:00Z','2027-01-01T00:00:00Z'),
('premium-fr-dossier-risque-ia','premium','dossier','fr','Dossier — Évaluer les risques d’un système d’IA',
'Un modèle peut être performant sur un jeu de test et rester inadapté à son usage réel. Avant de choisir un outil, décrivez la décision qu’il assiste, les personnes concernées et les conséquences d’une erreur.

Constituez un ensemble d’exemples représentatifs et mesurez les erreurs par situation. Documentez les limites connues, les données utilisées et les conditions dans lesquelles un humain peut reprendre la main.

À retenir — Le cadre du NIST aide à organiser la gouvernance, la compréhension, la mesure et la gestion des risques. Le choix des contrôles dépend du contexte et doit être réexaminé après déploiement.

Source : https://www.nist.gov/itl/ai-risk-management-framework','published','2027-01-01T00:00:00Z','2027-01-01T00:00:00Z'),
('premium-fr-analyse-education','premium','analysis','fr','Analyse — IA générative et travail pédagogique',
'Un assistant peut proposer des pistes de plan ou des exercices. Sa réponse doit être confrontée aux objectifs pédagogiques, aux connaissances du cours et à des sources fiables.

Une pratique utile consiste à demander aux élèves de justifier leurs choix et d’identifier les passages qui nécessitent une vérification. Évitez de transmettre des données personnelles dans les outils sans cadre adapté.

La question centrale reste celle de l’apprentissage observé. Comparez les travaux produits avec et sans assistance et examinez ce que les élèves savent expliquer ensuite.

Source : https://www.unesco.org/en/digital-education/artificial-intelligence','published','2027-01-01T00:00:00Z','2027-01-01T00:00:00Z'),
('premium-fr-bibliotheque-web','premium','library','fr','Bibliothèque — Lire les critères d’accessibilité du Web',
'Les critères WCAG sont organisés autour de quatre principes : perceptible, utilisable, compréhensible et robuste. Ils fournissent des critères vérifiables pour évaluer un contenu Web.

Pour une première revue, parcourez une page au clavier, observez le focus, vérifiez les libellés des champs et examinez les alternatives textuelles. Les outils automatiques ne remplacent pas les essais avec des utilisateurs.

La recommandation complète précise les niveaux de conformité et les exceptions. Consignez les problèmes rencontrés et leur contexte avant de choisir une correction.

Source : https://www.w3.org/TR/WCAG22/','published','2027-01-01T00:00:00Z','2027-01-01T00:00:00Z');
