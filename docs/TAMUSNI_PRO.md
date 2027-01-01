# TAMUSNI Pro

## Périmètre

Le portail `/{lang}/pro/` utilise des comptes, sessions, droits et mots de passe distincts du compte de lecture. Les adresses peuvent être identiques. Les responsables et administrateurs doivent activer le TOTP. Le rapprochement administratif explicite exige une session TAMUSNI ADMIN récente, un compte Pro confirmé de même adresse et le MFA Pro.

Les rôles institutionnels sont limités à leur organisation. Les données individuelles de lecture ne sont pas exposées. Les droits de production ne proviennent jamais des paiements sandbox. Les ressources publiées sont réservées aux droits actifs. Les campagnes exigent paiement réel, organisation vérifiée et approbation administrative. Les publications sponsorisées sont identifiées et accessibles depuis le portail.

## Déploiement et retour arrière

La migration additive `0053_tamusni_pro.sql` ne modifie pas les tables historiques. Exporter D1 avant application, vérifier les migrations en attente et conserver le déploiement précédent. En cas de problème, revenir au déploiement Pages précédent. Les tables Pro peuvent rester présentes. Ne pas restaurer globalement D1 sans examiner les écritures intervenues depuis la sauvegarde.

## Paiements

Aucun tarif indicatif n'est activé par défaut. Les ventes nécessitent validation commerciale, vérification du compte marchand et configuration des secrets Cloudflare suivants, séparément pour chaque environnement.

- `PRO_PAYPAL_SANDBOX_CLIENT_ID`, `PRO_PAYPAL_SANDBOX_CLIENT_SECRET`, `PRO_PAYPAL_SANDBOX_MERCHANT_ID`, `PRO_PAYPAL_SANDBOX_WEBHOOK_ID`
- `PRO_PAYPAL_LIVE_CLIENT_ID`, `PRO_PAYPAL_LIVE_CLIENT_SECRET`, `PRO_PAYPAL_LIVE_MERCHANT_ID`, `PRO_PAYPAL_LIVE_WEBHOOK_ID`
- `PRO_LIVE_APPROVED=true` uniquement après approbation explicite des tarifs, de la devise, des conditions et des mentions légales.

Les webhooks sont `/api/pro/paypal-webhook?environment=sandbox` et `?environment=live`. Enregistrer les événements de paiement, abonnement, remboursement et litige sur chaque application correspondante. Les secrets restent dans Cloudflare. Les abonnements exigent un plan PayPal actif dont le prix et la périodicité correspondent au produit. Seul EUR est accepté dans ce catalogue. Aucun paiement réel de test n'est effectué.

## Exploitation

Les liens de confirmation sont à usage unique. Les messages sont chiffrés dans une file D1 et réessayés par le workflow de maintenance existant, avec bail et limite de tentatives. La clé `SESSION_SECRET` et la configuration Brevo existantes sont nécessaires. Le workflow utilise `MAINTENANCE_RUN_TOKEN`. Les rapports Intelligence reposent sur les titres, rubriques et sources des contenus publics TAMUSNI, avec période persistante et verrou. Ils ne constituent pas une recherche externe exhaustive.

Les justificatifs techniques sont des références de commande. Les factures fiscales nécessitent les informations légales et la validation des règles applicables. Les statistiques de campagne sont des observations provisoires, dédupliquées par empreinte horaire, sans valeur de facturation.

## Limites avant commercialisation

Valider le compte marchand et les conditions PayPal, créer et tester les plans et webhooks sandbox, puis valider séparément le mode réel. Vérifier les obligations fiscales, les conditions de vente, de remboursement, de confidentialité et de protection des données. Les contenus Premium/Campus doivent être fournis et validés par la rédaction. Les rapports Intelligence actuels sont limités aux sources déjà présentes dans TAMUSNI. La génération et l'envoi automatique de PDF, les factures fiscales, le traitement complet des remboursements et les rapprochements financiers doivent être validés avant toute mise en vente.
