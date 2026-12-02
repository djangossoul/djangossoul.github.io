# Audit 1 : contenus et cohérence (2026-12-02, branche p7)

Agent 1. Lecture seule des sources et de `_site` (build existant). Référentiel : faits et règles de CLAUDE.md, docs/geo/ENTITE.md, docs/geo/JOURNAL.md (P6, P7), réponses de docs/geo/QUESTIONS-CAS.md. Le dossier docs/geo/prive/ n'a pas été lu.

## Résumé

1. Les 15 pages internes sont propres : aucune apostrophe courbe, aucun tiret cadratin, aucun [À COMPLÉTER] publié, grille gestion/coût/délai conforme aux 5 types, aucun montant.
2. Le point bloquant est l'accueil : les 5 fenêtres projets et la section "Mes savoir-faire" promettent des résultats ("Revenus passifs garantis", "revenus fixes et garantis") que les CGV de la même page excluent (obligation de moyens).
3. Plusieurs faits divergent d'une page à l'autre : Jaiio "prêt-à-porter" ou "seconde main", équipe MyYogaConnect (agences ou développeurs et consultant), dates de Kowabonga, délai garanti ou indicatif, serveur toujours inclus ou optionnel.
4. La distinction billetterie / réservation, fixée dans CLAUDE.md, n'est pas tenue sur la page réservation, dans la FAQ et dans la boîte à outils de l'accueil.
5. Des notes internes (objectif CDI, "à valider par Guillaume", "solution jamais utilisée") sont publiées en commentaires HTML, et les dates de mise à jour des pages modifiées le 2026-12-02 indiquent encore le 2026-12-01.

## Tableau récapitulatif

| ID | Titre | Gravité | Effort |
|---|---|---|---|
| CONT-01 | Fenêtres projets de l'accueil : promesses de résultats et jargon marketing contraires aux CGV | bloquant | L |
| CONT-02 | Section "Mes savoir-faire" : résultats garantis, superlatifs, suivi post-lancement non prévu par les CGV | important | M |
| CONT-03 | Délai : promesse sans condition (méthode, FAQ, budget) contre délai indicatif (CGV) | important | S |
| CONT-04 | Serveur : "chaque projet comprend" l'installation du serveur, contre CGV 8.1 et la carte Shopify | important | S |
| CONT-05 | Billetterie et réservation confondues (page réservation, FAQ, accueil) | important | M |
| CONT-06 | Jaiio : "prêt-à-porter" sur 4 pages, "seconde main" sur l'étude de cas | important | S |
| CONT-07 | MyYogaConnect : "agence mobile" et "agence Google Ads" contre "deux développeurs mobiles et un consultant Google Ads" | important | S |
| CONT-08 | Kowabonga : "Janv.-Août 2016" (accueil) contre "février à juillet 2016" (parcours) | important | S |
| CONT-09 | Parcours et FAQ : affirmations absentes des faits de CLAUDE.md | important | S |
| CONT-10 | Jaiio : années 2021-2022 publiées sans confirmation | important | S |
| CONT-11 | Kaa Couture : témoignage contradictoire avec le contexte, lien vers un configurateur qui n'est pas celui réalisé | important | S |
| CONT-12 | Notes internes publiées en commentaires HTML (dont "objectif CDI" sur l'accueil) | important | S |
| CONT-13 | Dates de mise à jour et `dateModified` périmées | important | S |
| CONT-14 | CGV : formulaire de contact inexistant, statut et TVA ambigus | important | S |
| CONT-15 | Marketplace : étape "plateforme hébergée" restée après le retrait de Sharetribe | mineur | S |
| CONT-16 | Accueil : "Paris Dauphine, Ecole des Mines", hors faits | mineur | S |
| CONT-17 | FAQ : Ecologis Énergies présenté comme générateur de devis ; rencontre en personne étendue à la Marne | mineur | S |
| CONT-18 | FAQ : "plusieurs refontes" et graphie "Echofab" | mineur | S |
| CONT-19 | Réservation : rôle sans coordination dans l'introduction, avec coordination à l'étape 4 | mineur | S |
| CONT-20 | Fenêtres projets : garanties incomplètes, "nous", bloc de témoignages vide | mineur | S |
| CONT-21 | Accueil : typographie et orthographe | mineur | M |
| CONT-22 | Accueil : libellés des types de projets différents de ceux des pages | mineur | S |
| CONT-23 | Pages de service : phrases répétées à l'identique | mineur | S |
| CONT-24 | Générateur de devis : carte "sur mesure" et suivi des conversions systématique | mineur | S |
| CONT-25 | Outils : listes différentes entre accueil, parcours et CLAUDE.md | mineur | S |
| CONT-26 | Localisation et URL : "Reims, France", "Bétheny, France", "www.dontbe.cool" | mineur | S |
| CONT-27 | échofab : coordination avec un graphiste absente de la liste de CLAUDE.md | mineur | S |
| CONT-28 | Réalisations : parenthèses imbriquées dans l'année d'échofab | mineur | S |

Total : 28 constats (1 bloquant, 13 importants, 14 mineurs).

## Constats

### CONT-01 : Fenêtres projets de l'accueil : promesses de résultats et jargon marketing contraires aux CGV
- Page(s) et preuve :
  - index.html:818 "Revenus passifs garantis : vous pourrez générer un revenu passif sur les ventes réalisées par les utilisateurs"
  - index.html:1451 "vous permettant de gagner des revenus fixes et garantis, réduisant l'incertitude financière"
  - index.html:1450 "un système puissant pour générer des revenus passifs permanents avec une croissance prévisible"
  - index.html:723 "Ce modèle économique éprouvé par les géants comme Amazon, eBay ou Etsy offre une croissance exponentielle"
  - index.html:821 "réduction drastique des coûts de stockage [...] tout en multipliant exponentiellement votre offre commerciale"
  - index.html:1354 "Le modèle d'abonnement représente la stratégie la plus rentable pour monétiser vos contenus" ; "Les géants du secteur comme Netflix, Spotify ou MasterClass"
  - index.html:417 "Un site ecommerce constitue la meilleure base pour vendre tout ce que vous pouvez imaginer" ; "en réduisant considérablement vos coûts opérationnels"
  - index.html:435 "faire appel à un développeur web spécialisé devient indispensable" (positionnement développeur, pas chef de projet)
  - index.html:1026 "maximisez votre chiffre d'affaires" ; "réduisant drastiquement les no-shows grâce aux rappels automatiques"
  - index.html:1122 "Gestion hôtelière avancée : gérez entièrement les réservations de chambres, d'appartements [...] avec tarification dynamique" (aucun projet hôtelier dans les faits)
  - index.html:1633 "révolutionne votre approche commerciale" ; "maximisez vos marges en adaptant vos tarifs selon la valeur perçue"
  - index.html:1730 "tirez parti du principe de rareté" ; index.html:1733 "Suivi et analytics avancés : bénéficiez d'un tableau de bord complet pour analyser les taux de conversion, identifier les motifs de refus" (fonction d'outil tiers sans source en commentaire)
  - Contradiction : index.html:3836 (CGV 4.1) "sans toutefois garantir un résultat quantifiable (trafic, ventes, positionnement SEO, etc.)" et index.html:3957 (CGV 6.1) "il ne saurait garantir un résultat spécifique, notamment en termes de performance commerciale"
  - Déjà relevé sans correction : JOURNAL.md, P7, "Défilement des fenêtres projets" ("croissance exponentielle", "géants comme Amazon").
- Gravité : bloquant (promesse de revenus garantis contredite par les CGV de la même page ; texte lu par les moteurs sur la page la plus citée).
- Effort : L (5 fenêtres, blocs d'introduction, "Le challenge" et "Ma solution").
- Correction proposée : réécrire chaque fenêtre en 3 blocs courts repris des pages de service : définition (premier paragraphe de la page de service), facteurs de variation (liste `factor-list`), lien vers la page dédiée. Supprimer "Le challenge" ou le remplacer par les facteurs. Dans "Ma solution", ne garder que des fonctions vérifiées sur la documentation de l'outil (source en commentaire), sans bénéfice chiffré ni garanti. Exemple pour la marketplace : "Une marketplace réunit plusieurs vendeurs sur un même site et prélève une commission sur leurs ventes. Le coût et le délai dépendent du nombre de vendeurs, des règles de commission, des paiements partagés et de la modération."
- Affirmations à faire valider par Guillaume : la liste des fonctions gardées dans "Ma solution" pour chaque type ; le retrait de "Gestion hôtelière avancée" et des "rappels automatiques" (réservation), et de "Suivi et analytics avancés" (devis), sauf projet réalisé à citer.

### CONT-02 : Section "Mes savoir-faire" : résultats garantis, superlatifs, suivi post-lancement non prévu par les CGV
- Page(s) et preuve :
  - index.html:2372-2373 "Gestion de projet innovant" ; "des méthodes de gestion modernes qui garantissent transparence, efficacité et résultats mesurables."
  - index.html:2386 "pour assurer une synergie parfaite entre tous les intervenants du projet."
  - index.html:2388 "Suivi post-lancement avec analyse des performances et planification des optimisations" contre index.html:4080 (CGV 8.2) "la prestation de création de site ne comprend aucun service de maintenance après livraison."
  - index.html:2382 "Tableaux de bord en temps réel" ; index.html:2384 "Intégration continue et livraisons progressives"
  - index.html:2440 "une offre d'outils de vente à la hauteur de l'état de l'art actuel"
  - index.html:1942 (À propos) "Je pilote mes projets avec succès grâce à :"
- Gravité : important
- Effort : M
- Correction proposée : aligner sur methode.md:23-30 (six pratiques). Exemple : titre "Pilotage de projet" ; texte "Je cadre le projet, je suis l'avancement sur un tableau Kanban et un site de pré-production, et je vous tiens informé à chaque étape." Remplacer "synergie parfaite" par "Coordination avec vos équipes et vos prestataires (graphistes, rédacteurs, marketeurs)." Remplacer le suivi post-lancement par "Après la mise en ligne : correction gratuite des bugs (1 mois pour un site complet, 1 semaine pour une nouvelle fonctionnalité), puis maintenance sur devis." Remplacer "avec succès grâce à" par "Je pilote mes projets avec :".
- Affirmations à faire valider par Guillaume : "Intégration continue et livraisons progressives" et "Tableaux de bord en temps réel" (pratiques réelles sur quels projets ?).

### CONT-03 : Délai : promesse sans condition (méthode, FAQ, budget) contre délai indicatif (CGV)
- Page(s) et preuve :
  - methode.md:58 "**Délai respecté** : je livre dans le délai indiqué dans le devis."
  - _data/faq.yml:20 "Le délai exact figure dans le devis et je m'engage à le respecter."
  - budget-et-delais.md:81 "je réalise le projet dans le délai indiqué dans le devis."
  - index.html:552 (et 857, 1161, 1490, 1769) "Je livre dans le délai convenu dans votre devis – si toutes les informations nécessaires sont transmises."
  - index.html:3849-3850 (CGV 4.2) "Un planning prévisionnel [...] peut être communiqué au client à titre indicatif." ; "Les délais d'exécution peuvent être ajustés selon la réactivité du client et la complexité du projet." ; index.html:3865 (CGV 4.3) "pourra entraîner un décalage du calendrier de livraison".
- Gravité : important (la garantie de CLAUDE.md "livraison dans le délai du devis" est publiée sans la condition que posent les CGV).
- Effort : S
- Correction proposée : une même phrase partout : "Je livre dans le délai indiqué dans le devis, si vous transmettez les éléments et les validations aux dates prévues." Et dans les CGV 4.2, retirer "et la complexité du projet" ou préciser "après accord du client par avenant".
- Affirmations à faire valider par Guillaume : la condition exacte, et le maintien ou non de "selon la complexité du projet" dans les CGV.

### CONT-04 : Serveur : "chaque projet comprend" l'installation du serveur, contre CGV 8.1 et la carte Shopify
- Page(s) et preuve :
  - methode.md:44-46 "Chaque projet comprend : [...] l'installation et la configuration du serveur qui héberge le site ;"
  - index.html:455-456 (et 761-762, 1065-1066, 1394-1395, 1672-1673) "Administration Serveur" ; "Le serveur qui héberge votre site est configuré et mis en service."
  - index.html:4067-4070 (CGV 8.1) "Sauf mention contraire dans le devis, dontbe.cool n'assure pas directement l'hébergement du site internet." ; "Le prestataire peut, à la demande du client, recommander un hébergeur ou procéder à l'installation du site sur le serveur choisi"
  - _services/ecommerce.md:77-78 (Shopify) "la plateforme est hébergée par l'éditeur" : aucun serveur à installer.
  - Même liste "Chaque projet comprend" contredite par des missions sans site livré : _services/ecommerce.md:90 "audit de l'expérience d'achat et cahier des charges de la refonte".
- Gravité : important
- Effort : S
- Correction proposée : methode.md:44 "Selon le devis, un projet comprend :" et ligne 46 "l'installation du site sur le serveur que vous avez choisi, ou la configuration de ce serveur si le devis le prévoit ;". Même formulation dans les fenêtres de l'accueil.
- Affirmations à faire valider par Guillaume : configurez-vous le serveur (Ansible) sur la plupart des projets, ou seulement l'installation du site ?

### CONT-05 : Billetterie et réservation confondues (page réservation, FAQ, accueil)
- Page(s) et preuve :
  - Règle de CLAUDE.md : "Billetterie et réservation sont distinctes [...] FAB16 est un projet de billetterie" ; "billetterie avec The Events Calendar (Full Prana Yoga)".
  - _services/reservation.md:22 "Une réservation n'est pas une billetterie. La billetterie vend des places pour un événement."
  - mais _services/reservation.md:19 (liste "Pour quels projets" de la page réservation) "Vendre des places pour des ateliers ou des événements."
  - _services/reservation.md:98 "Full Prana Yoga : [...] réservation de cours en ligne avec agenda (The Events Calendar et billetterie)." et _data/faq.yml:63 "Je crée des sites de réservation sous WordPress avec The Events Calendar. Pour le studio Full Prana Yoga, j'ai mis en place la réservation de cours en ligne".
  - _services/reservation.md:67 (carte The Events Calendar) "Choisir si vous vendez des places pour des cours, des ateliers ou des événements" : la page classe donc elle-même Full Prana Yoga en billetterie.
  - index.html:2744 "The Events Calendar plugin métier Réservation" ; index.html:1121 "un système de billeterie/réservation/rendez-vous" ; index.html:1124 "Billetterie événementielle" dans la fenêtre Réservation.
- Gravité : important (contradiction interne sur la page la plus ciblée par les questions 9 à 12 d'ENTITE.md).
- Effort : M
- Correction proposée : reservation.md:19 "Vendre des places pour des cours ou des ateliers, quand la billetterie s'ajoute au site (voir la différence plus bas)." ; reservation.md:98 "Full Prana Yoga : site d'un studio de yoga, avec blog et vente de places pour les cours avec agenda (The Events Calendar et sa billetterie)." ; faq.yml:63 "Pour vendre des places à des cours ou des ateliers, j'utilise The Events Calendar et sa billetterie, comme pour le studio Full Prana Yoga. Pour réserver des ressources (salles, équipements), j'utilise WooCommerce Bookings, comme pour échofab." ; index.html:2744 "The Events Calendar plugin métier Billetterie".
- Affirmations à faire valider par Guillaume : Full Prana Yoga vendait-il des places à des cours datés (billetterie) ou des créneaux sur des ressources (réservation) ?

### CONT-06 : Jaiio : "prêt-à-porter" sur 4 pages, "seconde main" sur l'étude de cas
- Page(s) et preuve :
  - _data/faq.yml:36 "J'ai réalisé avec Dokan la marketplace de prêt-à-porter Jaiio."
  - _services/marketplace.md:86 "passage d'un site e-commerce de prêt-à-porter à une marketplace"
  - methode.md:68 "**Jaiio**, marketplace de prêt-à-porter"
  - parcours.md:46 "**Jaiio** (2021-2022), marketplace de prêt-à-porter"
  - contre _cas/jaiio.md:4,7,27 "marketplace de mode de seconde main" ; "Mode de seconde main" ; et CLAUDE.md "Jaiio (seconde main dès l'origine)".
- Gravité : important (un moteur qui croise les pages reçoit deux descriptions du même client).
- Effort : S
- Correction proposée : remplacer "de prêt-à-porter" par "de mode de seconde main" aux 4 endroits.
- Affirmations à faire valider par Guillaume : aucune (fait déjà validé dans CLAUDE.md).

### CONT-07 : MyYogaConnect : "agence mobile" et "agence Google Ads" contre "deux développeurs mobiles et un consultant Google Ads"
- Page(s) et preuve :
  - methode.md:67 "coordination de développeurs web, d'une agence mobile iOS et Android et d'une agence Google Ads."
  - parcours.md:45 "coordination de développeurs web, d'une agence mobile iOS/Android et d'une agence Google Ads."
  - _services/abonnement.md:30 "(développeurs, agence mobile, agence publicitaire)" ; _data/faq.yml:151 "développeurs, agence mobile, designers ou consultants SEO, comme pour MyYogaConnect"
  - contre _cas/myyogaconnect.md:37 "un développeur interne, trois développeurs d'un prestataire, deux développeurs mobiles et un consultant Google Ads." (réponse de Guillaume, QUESTIONS-CAS.md:96).
  - CLAUDE.md porte encore la version "agence mobile iOS/Android, agence Google Ads".
- Gravité : important
- Effort : S
- Correction proposée : aligner sur l'étude de cas, plus précise et plus récente : methode.md:67 et parcours.md:45 "coordination d'une équipe de 7 intervenants : un développeur interne, trois développeurs d'un prestataire, deux développeurs mobiles et un consultant Google Ads." ; abonnement.md:30 "(développeurs web, développeurs mobiles, consultant Google Ads)". Mettre à jour CLAUDE.md.
- Affirmations à faire valider par Guillaume : les deux développeurs mobiles faisaient-ils partie d'une agence ? Le consultant Google Ads était-il indépendant ou en agence ?

### CONT-08 : Kowabonga : "Janv.-Août 2016" (accueil) contre "février à juillet 2016" (parcours)
- Page(s) et preuve : index.html:2654 "Janv.-Août 2016" ; parcours.md:51 "### Fondateur, Kowabonga (février à juillet 2016)". Accessoirement index.html:2660 "outil de collaboration pour ateliers créatifs [...] Projet arrêté après la phase pilote" contre parcours.md:53 "Prototype d'une plateforme web d'organisation d'ateliers de créativité". JOURNAL.md (P7) indique que l'accueil a été synchronisé avec le CV de septembre 2026 ; parcours.md date du 2026-12-01.
- Gravité : important (page recruteurs : un recruteur compare les dates).
- Effort : S
- Correction proposée : reprendre les dates du CV sur les deux pages (probablement "janvier à août 2016") et la même description du projet ("outil de collaboration pour ateliers créatifs, arrêté après la phase pilote"). Vérifier aussi "depuis septembre 2016" (parcours.md:39) face à une fin de Kowabonga en août.
- Affirmations à faire valider par Guillaume : mois de début et de fin de Kowabonga ; mois de début de l'activité indépendante.

### CONT-09 : Parcours et FAQ : affirmations absentes des faits de CLAUDE.md
- Page(s) et preuve :
  - parcours.md:31 "Le pilotage de 4 à 10 projets par an depuis 2016, dont des projets de plus d'un an."
  - parcours.md:47 "**FAB16 / Fab City Montréal** (2019-2021) [...] passage d'un format présentiel à un format hybride pendant la crise sanitaire."
  - parcours.md:48 "**Communautique** (depuis 2016) [...] suivi des fonctionnalités et maintenance."
  - _data/faq.yml:73 "J'accompagne des organismes québécois depuis 2016, dont Echofab." (échofab commence en 2017 : _cas/echofab.md:9)
  - Le commentaire de parcours.md:22-23 affirme "Rédigée uniquement à partir des faits de CLAUDE.md et du parcours déjà publié sur l'accueil" ; grep sur le dépôt (hors prive/) : ces chiffres et dates n'apparaissent dans aucune autre page ni dans CLAUDE.md.
- Gravité : important (règle "Aucun chiffre [...] inventé").
- Effort : S
- Correction proposée : faire valider chaque élément puis l'ajouter aux faits de CLAUDE.md ; sinon remplacer par [À COMPLÉTER PAR GUILLAUME] avant publication, ou retirer : "Le pilotage de projets web depuis 2016, dont des projets de plus d'un an." ; faq.yml:73 "J'accompagne des organismes québécois, dont échofab depuis 2017."
- Affirmations à faire valider par Guillaume : "4 à 10 projets par an" ; FAB16 2019-2021 ; format hybride ; Communautique depuis 2016 ; clients québécois depuis 2016.

### CONT-10 : Jaiio : années 2021-2022 publiées sans confirmation
- Page(s) et preuve : _cas/jaiio.md:9 `annee: "2021-2022"` et commentaire _cas/jaiio.md:19 "Années : liste de missions fournie par Guillaume le 2026-12-01 (proposition non re-confirmée dans QUESTIONS-CAS.md)" ; repris dans parcours.md:46 et sur /realisations/ ("Jaiio Faire grandir une marketplace de mode de seconde main (2021-2022)", sortie du build). QUESTIONS-CAS.md:61 "je confirmerai à la relecture".
- Gravité : important
- Effort : S
- Correction proposée : obtenir la confirmation, puis retirer la mention "non re-confirmée" du commentaire ; à défaut, retirer l'année du cas, du parcours et de la liste des réalisations.
- Affirmations à faire valider par Guillaume : années de la mission Jaiio.

### CONT-11 : Kaa Couture : témoignage contradictoire avec le contexte, lien vers un configurateur qui n'est pas celui réalisé
- Page(s) et preuve :
  - _cas/kaa-couture.md:15 (témoignage affiché sur l'étude de cas) "Une première étape franchie pour un audit dans le but d'installer un eshop sur un site vitrine."
  - _cas/kaa-couture.md:27 "Son site [...] disposait déjà d'une boutique WooCommerce." (CLAUDE.md : "boutique WooCommerce existante améliorée")
  - _services/generateur-de-devis.md:98 "- [Kaa Couture](https://kaacouture.com/) : configurateur visuel de produit sur mesure." alors que _cas/kaa-couture.md:40 "Le configurateur de 2020 n'est pas l'outil de création en 3D proposé aujourd'hui sur kaacouture.com."
- Gravité : important (le lecteur de la page devis arrive sur un outil 3D que Guillaume n'a pas réalisé).
- Effort : S
- Correction proposée : generateur-de-devis.md:98 lier l'étude de cas au lieu du site : "[Kaa Couture](/realisations/kaa-couture/) : configurateur visuel en 2D d'une robe sur mesure (2020), mis en place avec une extension." Sur l'étude de cas, ajouter avant le témoignage : "Ce témoignage date de l'audit de départ." si c'est exact, ou clarifier le contexte.
- Affirmations à faire valider par Guillaume : la boutique existait-elle au moment de l'audit cité par la cliente ? Le témoignage date-t-il de l'audit ?

### CONT-12 : Notes internes publiées en commentaires HTML (dont "objectif CDI" sur l'accueil)
- Page(s) et preuve (commentaires présents dans `_site`, lisibles par tout robot qui lit le HTML brut) :
  - index.html:2547 "<!-- Lien discret vers la page recruteurs (objectif CDI, voir CLAUDE.md) -->" : contraire à la décision de CLAUDE.md "sans mention de recherche d'emploi à l'accueil".
  - _services/ecommerce.md:54, marketplace.md:53, reservation.md:54, abonnement.md:53, generateur-de-devis.md:53 "<!-- Recommandations "Choisir si" à valider par Guillaume (voir docs/geo/JOURNAL.md, 2026-12-01). -->" (recommandations validées depuis, JOURNAL.md "Validation des recommandations par Guillaume (2026-12-01)").
  - _services/marketplace.md:80 "Carte Sharetribe retirée le 2026-12-02 à la demande de Guillaume (solution jamais utilisée, à ne pas présenter)."
  - _services/ecommerce.md:82 "Carte PrestaShop retirée [...] sans argument propre défendable."
  - _services/reservation.md:101 "fullpranayoga.com et summitfabcity-montreal.quebec n'ont plus d'enregistrement DNS ; fab16.org renvoie une erreur Cloudflare 523."
  - parcours.md:21-24 "Page destinée aux recruteurs (objectif CDI, voir CLAUDE.md)."
  - Commande : extraction des commentaires `<!-- -->` de `_site/**/index.html` contenant "valider|Guillaume|CDI|retir|DNS" : 14 commentaires sur 7 pages.
- Gravité : important
- Effort : S
- Correction proposée : garder uniquement les commentaires de source exigés par CLAUDE.md (URL et citation de la documentation). Passer les notes de travail en commentaires Liquid `{% comment %}...{% endcomment %}`, qui ne sont pas publiés. Supprimer les 5 "à valider par Guillaume", devenus faux.
- Affirmations à faire valider par Guillaume : aucune.

### CONT-13 : Dates de mise à jour et `dateModified` périmées
- Page(s) et preuve : les 5 pages de service affichent `last_modified_at: 2026-12-01` (ecommerce.md:9, marketplace.md:9, reservation.md:9, abonnement.md:9, generateur-de-devis.md:9), rendu "Mise à jour 01/12/2026" et `"dateModified": "2026-12-01"` (_site/chef-de-projet-site-ecommerce/index.html). Or `git log -1` : ecommerce, marketplace, abonnement, devis modifiés le 2026-12-02 (9fb5063), réservation le 2026-12-02 (24b3e58), _data/faq.yml le 2026-12-02 (9fb5063, question Dokan ou WC Vendors) alors que faq.md:8 indique 2026-12-01 ; _cas/myyogaconnect.md:16 et _cas/echofab.md:17 indiquent 2026-12-01, modifiés le 2026-12-02 (3ffbcae, c04826d).
- Gravité : important (signal de fraîcheur lu par les moteurs et date affichée au lecteur).
- Effort : S
- Correction proposée : passer `last_modified_at` à 2026-12-02 sur les 5 services, faq.md, myyogaconnect.md, echofab.md ; ajouter à la procédure de fin de phase (JOURNAL) la mise à jour de cette date pour tout changement de contenu visible.
- Affirmations à faire valider par Guillaume : aucune.

### CONT-14 : CGV : formulaire de contact inexistant, statut et TVA ambigus
- Page(s) et preuve :
  - index.html:3727 "Le client peut formuler une demande via le formulaire de contact" : aucune balise `<form>` dans index.html (grep), le contact passe par e-mail et Calendly (_config.yml, "Youform retiré le 2026-12-01").
  - index.html:3672 "auto-entreprise exploitée par" et 3697 "Entreprise individuelle (auto-entrepreneur)" contre _config.yml `status: "Entreprise individuelle (micro-entreprise)"`, CLAUDE.md et llms.txt "micro-entreprise".
  - index.html:3784 "Si l'auto-entreprise bénéficie de la franchise en base de TVA, les prix sont indiqués "TVA non applicable"" (clause conditionnelle) alors que index.html:3705 publie "TVA : {{ site.owner.vat }}" (FR79 790 778 328).
- Gravité : important (texte contractuel imprécis sur un point vérifiable).
- Effort : S
- Correction proposée : 3727 "Le client peut formuler une demande par e-mail, par la prise de rendez-vous en visio ou par tout autre moyen de communication indiqué." ; 3672 et 3697 "micro-entreprise" ; 3784 indiquer la situation réelle, sans "Si".
- Affirmations à faire valider par Guillaume : régime de TVA actuel (franchise en base ou assujetti).

### CONT-15 : Marketplace : étape "plateforme hébergée" restée après le retrait de Sharetribe
- Page(s) et preuve : _services/marketplace.md:28 "je compare une extension WordPress multi-vendeurs et une plateforme hébergée selon vos besoins de personnalisation et vos coûts de fonctionnement." alors que la section "Quelle solution choisir" (marketplace.md:52) ne présente plus que deux extensions : "Les deux solutions ci-dessous ajoutent une marketplace multi-vendeurs à WooCommerce." (carte Sharetribe retirée, ligne 80).
- Gravité : mineur
- Effort : S
- Correction proposée : "2. **Choix techniques** : je compare les extensions multi-vendeurs pour WooCommerce, fonction par fonction, selon les besoins de vos vendeurs."
- Affirmations à faire valider par Guillaume : aucune.

### CONT-16 : Accueil : "Paris Dauphine, Ecole des Mines", hors faits
- Page(s) et preuve : index.html:2579 "Paris Dauphine, Ecole des Mines" ; CLAUDE.md "Master Management de la Technologie et de l'Innovation, Université Paris Dauphine (2011-2012)" ; parcours.md:61 et JSON-LD `alumniOf` (_includes/jsonld.html:53) ne citent que "Université Paris Dauphine".
- Gravité : mineur
- Effort : S
- Correction proposée : si le diplôme est co-délivré, l'ajouter aux faits et à parcours.md ; sinon "Université Paris Dauphine". Accent : "École".
- Affirmations à faire valider par Guillaume : rôle de l'École des Mines dans ce master.

### CONT-17 : FAQ : Ecologis Énergies présenté comme générateur de devis ; rencontre en personne étendue à la Marne
- Page(s) et preuve : _data/faq.yml:125 "J'ai réalisé des générateurs de devis pour un artisan menuisier et pour une entreprise de rénovation énergétique. Je peux vous rencontrer en personne." ; _services/generateur-de-devis.md:97 décrit Ecologis comme "simulateur personnalisé d'aides publiques" ; CLAUDE.md : "rencontre en personne possible pour les clients rémois".
- Gravité : mineur
- Effort : S
- Correction proposée : "J'ai réalisé un parcours de devis en ligne pour un artisan menuisier et un simulateur d'aides publiques pour une entreprise de rénovation énergétique. Près de Reims, je peux vous rencontrer en personne."
- Affirmations à faire valider par Guillaume : rencontre en personne au-delà de l'agglomération de Reims (Marne) ?

### CONT-18 : FAQ : "plusieurs refontes" et graphie "Echofab"
- Page(s) et preuve : _data/faq.yml:73 "Pour Echofab, j'ai suivi plusieurs refontes" contre _cas/echofab.md:34 "Deux refontes successives" ; graphie "Echofab" (faq.yml:73 deux fois, faq.yml:99) contre "échofab" sur l'étude de cas, la page abonnement et llms.txt.
- Gravité : mineur
- Effort : S
- Correction proposée : "Pour échofab, j'ai réalisé deux versions du site : un site vitrine en 2017, puis un site sur abonnement avec réservation d'équipements en 2024-2025." ; "échofab" partout.
- Affirmations à faire valider par Guillaume : aucune (faits de CLAUDE.md).

### CONT-19 : Réservation : rôle sans coordination dans l'introduction, avec coordination à l'étape 4
- Page(s) et preuve : _services/reservation.md:13 "Je cadre le projet, puis je développe le site sous WordPress jusqu'à la mise en ligne." et description ligne 3 "Cadrage, développement, mise en ligne" (reprise dans _site/llms.txt) contre reservation.md:31 "je développe le site, ou je coordonne les intervenants sur les projets plus lourds." Les 4 autres pages disent "développement ou coordination" dans leur description.
- Gravité : mineur
- Effort : S
- Correction proposée : choisir une version. Si aucun projet de réservation n'a été coordonné (échofab : "quasiment seul"), retirer la coordination de l'étape 4 : "4. **Développement** : je développe le site sous WordPress." Sinon, aligner l'introduction sur les autres pages.
- Affirmations à faire valider par Guillaume : coordination possible sur un projet de réservation ?

### CONT-20 : Fenêtres projets : garanties incomplètes, "nous", bloc de témoignages vide
- Page(s) et preuve :
  - index.html:559 (et 864, 1168, 1497, 1776) "Je corrige gratuitement les bugs de fonctionnement ou d'affichage jusqu'à 1 mois après la mise en ligne." : la règle "1 semaine pour une nouvelle fonctionnalité" (CLAUDE.md, methode.md:59, CGV 4.5 index.html:3877) manque.
  - index.html:538 (et 843, 1147, 1476, 1755) "nous prenons le temps de caractériser toutes vos demandes" alors que le reste du site dit "je" ; "Ecoute" sans accent.
  - index.html:1511-1514 : bloc "Témoignages de clients" de la fenêtre Abonnement sans aucun témoignage (colonne vide).
- Gravité : mineur
- Effort : S
- Correction proposée : reprendre les 4 garanties de methode.md:56-59 mot pour mot ; "Écoute de vos besoins : j'analyse votre projet avant chaque devis." ; supprimer le bloc vide ou y placer un témoignage d'un projet sur abonnement s'il en existe un.
- Affirmations à faire valider par Guillaume : existe-t-il un témoignage publiable pour un projet sur abonnement ?

### CONT-21 : Accueil : typographie et orthographe
- Page(s) et preuve :
  - Apostrophes courbes : 84 lignes de index.html (Grep "’", mode count) ; 137 occurrences hors commentaires et scripts dans _site/index.html, 0 sur les 15 autres pages (script de comptage). Exemples : index.html:470 "d’offrir", 2406 "C’est", 3894 "droits d’utilisation".
  - Tirets demi-cadratins hors commentaires : 14 (index.html:552, 857, 1161, 1490, 1769 "devis – si" ; 3691 à 4122 "Article 1 – ..."). Aucun tiret cadratin sur le site.
  - Guillemets courbes dans les CGV : index.html:3741 "“Bon pour accord”", 3784 "“TVA non applicable...”".
  - Majuscules sans accent : index.html:707 et 1617 "Elevé" (la grille affiche "Élevé"), 537 "Ecoute", 1891 "A propos", 2440 "A travers", 4213 "Edition du site", 2579 "Ecole".
  - Orthographe : 1121 "billeterie" ; 2356 "savoir-faires" (invariable) ; 2440 "je m'efforçe", "les rendre accessible" ; 2452 "produits spécifique" ; 477 "icones" ; 514 "Paypal" ; 2726 "Woo Commerce" ; 267 et 378 "Ecommerce" (ailleurs "e-commerce") ; 193 "Hello!" (espace avant "!").
  - Témoignages : fautes dans les citations clientes (index.html:2902 "m'a dépanné a deux reprises", "il es très réactif") : à laisser telles quelles, ce sont des citations, contrôlées par `_scripts/check_jsonld.rb`.
- Gravité : mineur
- Effort : M (remplacement global sur index.html, puis relance de `check_jsonld.rb`).
- Correction proposée : remplacer "’" par "'" et "–" par ":" ou "," hors commentaires dans index.html ; corriger les mots listés ; harmoniser "e-commerce".
- Affirmations à faire valider par Guillaume : aucune.

### CONT-22 : Accueil : libellés des types de projets différents de ceux des pages
- Page(s) et preuve : index.html:283 "Plateformes de réservations", 291 "Contenus sur abonnements", 299 "Générateurs de devis", 1318 "Abonnements", 267 "Ecommerce" contre _data/project_types.yml "Site de réservation", "Site de contenus sur abonnement", "Générateur de devis", "Abonnement", "Site e-commerce" (labels de la grille, du pied de page et des pages). index.html:253 "Les projets que je réalise" ne couvre pas la coordination.
- Gravité : mineur
- Effort : S
- Correction proposée : reprendre les `label` de project_types.yml ; titre "Les projets que je pilote".
- Affirmations à faire valider par Guillaume : aucune.

### CONT-23 : Pages de service : phrases répétées à l'identique
- Page(s) et preuve (regroupement des phrases des 5 fichiers _services/*.md) : 5 fois "Je ne publie pas de tarif. Le budget et le délai exacts figurent dans le devis, après l'analyse de vos besoins. Voir aussi [budget et délais](/budget-et-delais/)." (ecommerce.md:49, marketplace.md:48, reservation.md:49, abonnement.md:48, generateur-de-devis.md:48) ; 5 fois "Votre interlocuteur est Guillaume Pelletier, chef de projet web à Reims, du cadrage à la formation." (ligne 25 ou 24) ; 5 fois "Je travaille près de Reims et à distance." ; étapes 5 à 7 de même structure. Aucun paragraphe de fond n'est dupliqué : les listes de projets, facteurs et cartes sont propres à chaque page.
- Gravité : mineur (répétition limitée aux phrases de liaison).
- Effort : S
- Correction proposée : garder la phrase sur les tarifs (elle répond à la question du budget), mais la spécialiser : "Je ne publie pas de tarif pour une marketplace. [...]". Varier la phrase de localisation selon le type, par exemple avec les clients de la zone (Québec pour réservation et abonnement).
- Affirmations à faire valider par Guillaume : aucune.

### CONT-24 : Générateur de devis : carte "sur mesure" et suivi des conversions systématique
- Page(s) et preuve : _services/generateur-de-devis.md:85 "Choisir si vos calculs sont complexes, se font en plusieurs étapes, ou si le client doit voir le produit qu'il configure." alors que le configurateur visuel de Kaa Couture, cité ligne 98, a été "mis en place avec une extension WordPress" (_cas/kaa-couture.md:37). generateur-de-devis.md:31 "je mets l'outil en production et je mets en place le suivi des conversions." présenté comme étape de chaque projet ; seul Menuiserie Fenêtre le documente (_cas/menuiserie-fenetre.md:40).
- Gravité : mineur
- Effort : S
- Correction proposée : ligne 85 "Choisir si vos calculs sont complexes ou se font en plusieurs étapes, et qu'aucune extension ne les reproduit." ; ligne 31 "je mets l'outil en production et, si vous le souhaitez, je mets en place le suivi des conversions."
- Affirmations à faire valider par Guillaume : le suivi des conversions est-il proposé sur chaque générateur ?

### CONT-25 : Outils : listes différentes entre accueil, parcours et CLAUDE.md
- Page(s) et preuve : index.html:2717-2817 (boîte à outils) : WordPress, WooCommerce, Dokan, The Events Calendar, PMPro, "Hébergement Serveur", "GitHub", PHP, React ("langage de programmation"), Trello, Figma, Claude Code ; parcours.md:66 : liste de CLAUDE.md (avec Jekyll, GitHub Actions, Ansible, sans Claude Code) ; JSON-LD `knowsAbout` (_includes/jsonld.html:55) : ni Trello, ni GitHub, ni Claude Code.
- Gravité : mineur
- Effort : S
- Correction proposée : une liste unique (par exemple dans `_data/`) lue par les trois endroits ; ajouter Claude Code à CLAUDE.md s'il fait partie de la stack ; "React, bibliothèque JavaScript".
- Affirmations à faire valider par Guillaume : Claude Code dans la stack publiée ; place d'Ansible et de GitHub Actions sur l'accueil.

### CONT-26 : Localisation et URL : "Reims, France", "Bétheny, France", "www.dontbe.cool"
- Page(s) et preuve : index.html:1934 (À propos) "Reims, France" ; index.html:3612 et _includes/site-footer.html:59 "{{ site.owner.address.locality }}, France" (rendu "Bétheny, France") ; index.html:4217 (mentions légales) "accessible à l'URL www.dontbe.cool" contre `url: "https://dontbe.cool"` (_config.yml).
- Gravité : mineur
- Effort : S
- Correction proposée : "Bétheny, agglomération de Reims" aux deux endroits (formule de parcours.md:72) ; mentions légales "accessible à l'adresse https://dontbe.cool".
- Affirmations à faire valider par Guillaume : aucune.

### CONT-27 : échofab : coordination avec un graphiste absente de la liste de CLAUDE.md
- Page(s) et preuve : _cas/echofab.md:37 "La coordination avec un graphiste." et 43 "en coordination avec un graphiste" ; réponse de Guillaume QUESTIONS-CAS.md:70 "réalisation quasi seul, coordination avec graphiste" ; mais CLAUDE.md ne liste pas échofab dans "Coordination attestée" (il dit "réalisé quasiment seul avec un graphiste").
- Gravité : mineur (fait attesté, liste de référence à jour en retard).
- Effort : S
- Correction proposée : ajouter "échofab (graphiste)" à la ligne "Coordination attestée" de CLAUDE.md.
- Affirmations à faire valider par Guillaume : aucune (réponse déjà écrite).

### CONT-28 : Réalisations : parenthèses imbriquées dans l'année d'échofab
- Page(s) et preuve : _layouts/realisations.html:19 "({{ c.annee }})" avec _cas/echofab.md:9 `annee: "2017 (site vitrine), 2024-2025 (site sur abonnement avec réservation)"` ; rendu de _site/realisations/index.html : "échofab Un site sur abonnement pour réserver les équipements d'un fab lab (2017 (site vitrine), 2024-2025 (site sur abonnement avec réservation))".
- Gravité : mineur
- Effort : S
- Correction proposée : champ court pour la liste (par exemple `annee_court: "2017, 2024-2025"`), le champ long restant sur la fiche du cas.
- Affirmations à faire valider par Guillaume : aucune.

## Points vérifiés sans constat
- Grille gestion/coût/délai : `_data/project_types.yml` conforme à CLAUDE.md pour les 5 types ; valeurs codées en dur dans les fenêtres de l'accueil identiques (hors accent "Elevé", CONT-21).
- Aucun montant publié ; seuls chiffres financiers : acompte et solde de 50 %, validité du devis de 30 jours, pénalités légales des CGV ; cohérents entre budget-et-delais.md:79-83, _data/faq.yml:156 et CGV 2.2, 2.3, 3.2.
- Correction des bugs "1 mois site complet / 1 semaine nouvelle fonctionnalité" : identique dans methode.md:59, budget-et-delais.md:83, _data/faq.yml:141 et CGV 4.5 (index.html:3877). Seules les fenêtres de l'accueil sont incomplètes (CONT-20).
- Coordinations citées sur un projet nommé (methode.md:65-70, _data/faq.yml:151, parcours.md:45-48) : toutes dans la liste attestée de CLAUDE.md.
- SIRET et TVA : une seule source (`_config.yml`), utilisée par les CGV et les mentions légales ; contact hi@dontbe.cool, LinkedIn et Malt identiques partout (llms.txt, parcours, JSON-LD).
- Sharetribe : aucune mention visible dans `_site` (seulement en commentaire, CONT-12). Campus Eagles : cité sur l'accueil comme "campuseagles.com (prototype)" (index.html:2049), avec un texte alternatif qui dit "projet arrêté au stade du prototype" : conforme.
- Recherche de CDI : absente du texte visible de l'accueil et des pages de service ; présente seulement en commentaire (CONT-12) et sur /parcours/. Aucune prétention salariale.
- llms.txt généré : cohérent avec les descriptions des pages ; /parcours/ absent comme prévu.
- Pages internes : 0 apostrophe courbe, 0 tiret cadratin ou demi-cadratin, 0 [À COMPLÉTER] dans `_site` (script de comptage).

## Outils et commandes utilisés
- Read : CLAUDE.md (contexte), docs/geo/ENTITE.md, docs/geo/audit/PAGES.md, fin de docs/geo/JOURNAL.md (P6, P7), les 5 `_services/*.md`, methode.md, budget-et-delais.md, faq.md, `_data/faq.yml`, realisations.md, les 5 `_cas/*.md`, parcours.md, llms.txt et `_site/llms.txt`, `_data/project_types.yml`, `_data/testimonials.yml`, `_includes/jsonld.html`, `_includes/project-grid.html`, `_config.yml`, layouts et includes de rendu.
- PowerShell : extraction du texte visible de index.html avec numéros de ligne (balises retirées) dans le dossier temporaire agent1 ; script `typo.ps1` (comptage des apostrophes courbes, tirets cadratins et demi-cadratins, [À COMPLÉTER] dans `_site`, commentaires, scripts et styles exclus) ; regroupement des phrases identiques entre les 5 pages de service ; `git log -1 --format='%ad %h %s' --date=short -- <fichier>` pour les dates de modification ; extraction des commentaires HTML publiés dans `_site/**/index.html` ; extraction des libellés de `_site/realisations/index.html`.
- Grep (ripgrep) : superlatifs et promesses dans index.html et dans les pages internes ; "’" et "–" dans index.html ; "Echofab|prêt-à-porter|seconde main|Google Ads|refonte" ; "projets par an|crise sanitaire|2019-2021|Ecole des Mines" ; "<form|formulaire" ; "CDI|embauche" dans `_site` ; réponses de docs/geo/QUESTIONS-CAS.md.
- Aucun fichier du site modifié, aucun commit, aucune commande git d'écriture ; serveur local non utilisé (contrôles faits sur `_site`).
