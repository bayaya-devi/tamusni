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

La veille utilise les flux HTTPS institutionnels NIST, NASA Science et ONU Info. Les résultats conservent les liens, dates et langues des sources. Les flux ne garantissent pas une couverture historique exhaustive. En cas de source indisponible pour une langue demandée, le contrôle reste dû et est repris après une heure. Les rapports sont imprimables en PDF depuis le navigateur.

Les ressources initiales françaises sont protégées par les droits Pro. Les migrations 0054 et 0055 ajoutent les ressources et les conditions de devis. Les devis affichent montant, nombre de licences et durée avant acceptation. Une modification du devis impose un nouveau contrôle de ses conditions.

## Limites avant commercialisation

Valider le compte marchand et les conditions PayPal, créer et tester les plans et webhooks sandbox, puis valider séparément le mode réel. Vérifier les obligations fiscales, les conditions de vente, de remboursement, de confidentialité et de protection des données. Les ressources initiales sont en français. Les rapports Intelligence reposent sur les flux institutionnels indiqués. L’envoi automatique de rapports PDF joints, les factures fiscales et les rapprochements financiers doivent être validés avant toute mise en vente. Voir TAMUSNI_PRO_LAUNCH_REVIEW.md.
