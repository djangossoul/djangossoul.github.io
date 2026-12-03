# Auto-évaluation CNIL : mesure d'audience avec GoatCounter (2026-12-03)

Question : la mesure d'audience de dontbe.cool par GoatCounter peut-elle se passer du consentement des visiteurs (pas de bandeau) ?

Réponse : oui, au vu des pages lues le 2026-12-03, les conditions d'exemption de la CNIL sont remplies. Une recommandation n'est pas suivie automatiquement : la durée de conservation des données (voir la fin du document).

Cette évaluation n'est pas un avis juridique. La CNIL précise que son outil d'auto-évaluation "ne préjuge pas" de son analyse en cas de contrôle.

## Sources

- CNIL, "Cookies : solutions pour les outils de mesure d'audience" (page du 04 juillet 2025) : https://www.cnil.fr/fr/cookies-et-autres-traceurs/regles/cookies-solutions-pour-les-outils-de-mesure-daudience
- GoatCounter, politique de confidentialité (8 juin 2025) : https://www.goatcounter.com/help/privacy
- GoatCounter, sessions : https://www.goatcounter.com/help/sessions
- GoatCounter, RGPD : https://www.goatcounter.com/help/gdpr (avis de l'auteur de GoatCounter, qui précise ne pas être juriste)

## Conditions d'exemption (obligatoires)

| Condition CNIL | Situation de dontbe.cool | Conforme |
|---|---|---|
| Finalité "strictement limitée à la seule mesure de l'audience", "pour le compte exclusif de l'éditeur" | GoatCounter ne sert qu'à compter les visites du site. GoatCounter : "No information is shared with third parties." | Oui |
| Produire "des données statistiques anonymes uniquement" | GoatCounter stocke des données agrégées par heure ou par jour (pages, référents, navigateurs, systèmes, pays, langues, largeurs d'écran). GoatCounter : "doesn't store IP addresses, the full User-Agent header, or any tracker ID." L'option des pages vues individuelles est désactivée par défaut. | Oui |
| Pas de "recoupement des données avec d'autres traitements", pas de transmission à des tiers | Aucun autre outil de mesure ni traceur publicitaire sur le site. Les données GoatCounter ne sont pas partagées. | Oui |
| Pas de "suivi global de la navigation", pas d'identifiant commun à plusieurs sites | Le visiteur unique est calculé à partir du site, du navigateur et de l'adresse IP, gardé en mémoire 8 heures, avec un identifiant aléatoire propre au site. Aucun cookie ni stockage dans le navigateur ("doesn't store any information in the browser with cookies, localStorage"). | Oui |

## Recommandations de la CNIL

| Recommandation | Situation | Statut |
|---|---|---|
| Informer les utilisateurs | Bloc "Mesure d'audience" des mentions légales : outil, finalité, absence de cookie, hébergement dans l'Union européenne, absence de partage avec des tiers (phrase ajoutée le 2026-12-03). | Fait |
| Durée de vie des traceurs de 13 mois au plus | Aucun traceur déposé dans le navigateur. | Sans objet |
| Conservation des données de 25 mois au plus | GoatCounter n'a pas de réglage de durée : les statistiques agrégées restent jusqu'à leur suppression manuelle (vérifié par Guillaume le 2026-12-03). | Non suivie automatiquement |
| Attention aux transferts hors de l'Union européenne | Serveurs chez Hetzner en Finlande et en Allemagne ; exploitant situé en Irlande. | Oui |

## Point d'attention

GoatCounter fonde son analyse sur l'absence de donnée personnelle et sur l'intérêt légitime, pas sur l'exemption française de l'article 82. Pour un site français, c'est l'exemption de la CNIL qui compte : le tableau ci-dessus la vérifie directement.

## À faire par Guillaume

- Conservation : la CNIL recommande 25 mois au plus. C'est une recommandation, pas une condition de l'exemption. Les statistiques de GoatCounter sont agrégées et ne contiennent pas de donnée personnelle, ce qui limite l'enjeu. Pour suivre quand même la recommandation, supprimer à la main, une fois par an, les statistiques de plus de 25 mois, si GoatCounter le permet. Sinon, noter ici l'écart accepté.
  - Décision de Guillaume (2026-12-03) : écart accepté. Les statistiques agrégées sont gardées sans suppression annuelle.
- Les mentions légales n'indiquent pas de durée de conservation : n'en ajouter une que si elle est réellement appliquée.
- Laisser désactivée l'option qui enregistre chaque page vue individuellement, sauf besoin précis.
- Revoir cette évaluation une fois par an, ou si GoatCounter change sa politique de confidentialité (la CNIL recommande un "réexamen périodique").