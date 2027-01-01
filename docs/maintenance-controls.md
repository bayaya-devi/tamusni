# Contrôles TAMUSNI

Le workflow `weekly-maintenance.yml` remplace l’ancien réveil hebdomadaire.
GitHub Actions se réveille de 02 à 08 UTC chaque jour. D1 calcule les échéances
à 03 h (technique) et le dimanche à 04 h (éditorial), avec
`Africa/Casablanca` via Intl. Le premier jour autorisé est le 3 janvier 2027.
Les réveils sont indicatifs et peuvent être retardés par GitHub. Les échéances
manquées sont matérialisées séparément au prochain réveil disponible.
Le traitement ne dépend pas de l’ordinateur personnel.

Le bouton manuel du workflow vérifie uniquement la connexion au planificateur.
Il ne lance aucun contrôle ni envoi. Les autres automatismes gardent leurs
propres planifications.

## Suivi et reprise

`maintenance_controls` conserve les échéances, les baux, les tentatives et
les résultats. Un bail expiré est repris. Un envoi dont l’issue est inconnue
est marqué `delivery_uncertain` et exige de vérifier le journal Brevo avant
un éventuel renvoi. Un PDF est produit sur GitHub et envoyé via la passerelle
e-mail existante à l’adresse de maintenance configurée, par défaut
`aetbconseil@gmail.com`. Une configuration e-mail absente est retentée après
30 minutes. Les rapports PDF sont aussi conservés 30 jours dans les artefacts.

Le premier contrôle éditorial couvre tous les contenus publics. Les suivants
comparent une empreinte des textes, sources et couvertures à
`maintenance_editorial_checks`. Les anomalies sont revérifiées. Chaque
version contrôlée est enregistrée séparément, ce qui permet une reprise sans
perdre les versions restantes. Les traductions absentes rejoignent la file
existante, traitée par le Worker éditorial et son quota disponible. Les anciens
jobs de maintenance sont signalés sans renvoi automatique de leurs rapports.

Les contrôles linguistiques sont heuristiques. Une image accessible ou dotée
d’une mention de provenance n’est pas une preuve de pertinence ou de droit
de réutilisation. Les cas douteux restent à examiner. Les tests de rôle utilisent
uniquement les comptes de recette configurés dans GitHub. Les écritures de
commentaires, paiements et abonnements ne sont pas exécutées en production.
Les changements de code et remplacements d’images nécessitant un jugement
éditorial restent à valider et déployer par un responsable. Le système ne
soumet rien à AdSense.

## Configuration

La migration D1 0052 est additive. Les secrets existants
`MAINTENANCE_RUN_TOKEN` et Brevo restent côté serveur. Le secret GitHub
`MAINTENANCE_RUN_TOKEN` doit correspondre au secret Cloudflare. Les secrets
des comptes de recette sont facultatifs et leur absence est signalée comme
contrôle non effectué. Aucun secret ne doit être ajouté au dépôt.
