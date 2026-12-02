# Synthèse de l'audit multi-agent (2026-12-02)

Branche auditée : `p7` (choix de Guillaume le 2026-12-02), serveur local http://localhost:4001.
Rapports sources : [PAGES.md](PAGES.md), [1-contenus.md](1-contenus.md), [2-accessibilite.md](2-accessibilite.md), [3-conversion.md](3-conversion.md), [4-seo-geo.md](4-seo-geo.md), [5-performance.md](5-performance.md), [6-verification.md](6-verification.md).
Aucune correction n'a été appliquée au site. Guillaume coche les lots et remplit les décisions ci-dessous.

## 1. Constat global

1. La base technique est saine : 16 pages, un seul H1 par page, canonical correct, sitemap complet, JSON-LD valide (664 vérifications), Lighthouse accessibilité 100 et SEO 100 sur les pages testées.
2. Les 15 pages internes respectent les règles de rédaction (aucun montant, aucun [À COMPLÉTER], aucune apostrophe courbe). Les défauts de contenu se concentrent sur l'accueil (textes antérieurs au chantier) et sur quelques faits non validés.
3. Bloquant 1 : l'accueil contient des promesses de résultats ("Revenus passifs garantis") que les CGV de la même page excluent.
4. Bloquant 2 : l'écran de chargement de l'accueil attend toutes les images. Le titre apparaît à 18,9 s en ligne sur mobile ralenti. L'écran ne disparaît jamais sans JavaScript ou si une seule image échoue.
5. Bloquant 3 : le focus clavier est invisible sur tout le site (`outline: 0` du thème).
6. Conversion : sur les 5 pages de service, le bouton "Discutons en visio !" est sous le premier écran, et il n'y a ni bouton au milieu ni témoignage. Les études de cas n'ont pas de bouton hors pied de page.
7. GEO : les 20 questions d'ENTITE.md ont une réponse sur une page, mais aucune ne nomme Guillaume Pelletier ou dontbe.cool. Les réponses ne sont donc pas autonomes hors de la page.
8. Plusieurs contradictions de faits entre pages (Jaiio, MyYogaConnect, Kowabonga, délai, serveur, billetterie) et des faits publiés absents de CLAUDE.md demandent une réponse de Guillaume.
9. Performance mobile : 53 (accueil local), 58 (pages internes, local), 61 (accueil en ligne). En ligne, la compression est active ; l'essentiel du gain restant vient de l'animation d'entrée et du CSS inutilisé.
10. Contre-vérification : 38 constats bloquants ou importants rejoués, 26 confirmés, 11 à nuancer, 1 décision existante, 0 infirmé, 1 nouveau constat bloquant (VERIF-01).

## 2. Constats confirmés, dédupliqués

Seuls les constats confirmés ou "à nuancer" (gravité retenue par l'agent 6) figurent ici. Les doublons sont regroupés sous un ID de référence (table D1 à D21 de 6-verification.md). Tri : gravité, puis effort.

### Bloquants

| ID | Constat | Regroupe | Effort |
|---|---|---|---|
| A11Y-01 | Focus clavier invisible sur les liens et boutons (`a{outline:0}`, `button:focus{outline:none!important}` dans `css/main-min.css`, aucune règle de remplacement) | | S |
| PERF-01 | Animation d'entrée de l'accueil liée à `imagesLoaded(body)` (`js/app-min.js:41-43`) : 78 images sur 81 chargées malgré `loading="lazy"`, titre visible à 18,9 s en ligne (ralenti), écran de chargement permanent sans JavaScript ou si une image échoue | PERF-02, VERIF-01 | M |
| CONT-01 | Fenêtres projets de l'accueil : "Revenus passifs garantis", "revenus fixes et garantis" (index.html:818, 1450-1451) contre l'obligation de moyens des CGV (index.html:3836, 3957) | A11Y-14 (partie fenêtres) | L |

### Importants

| ID | Constat | Regroupe | Effort |
|---|---|---|---|
| CONT-03 | Délai promis sans condition (methode.md:58, faq.yml:20, budget-et-delais.md:81) contre délai indicatif des CGV (index.html:3849-3850) | | S |
| CONT-04 | "Chaque projet comprend" l'installation du serveur (methode.md:44-46) contre CGV 8.1 (index.html:4067-4070) | | S |
| CONT-06 | Jaiio décrit "prêt-à-porter" sur 4 pages, "seconde main" sur l'étude de cas et dans CLAUDE.md | | S |
| CONT-07 | MyYogaConnect : "agence mobile, agence Google Ads" (methode.md:67, parcours.md:45, comme CLAUDE.md) contre "deux développeurs mobiles et un consultant Google Ads" (étude de cas) | | S |
| CONT-08 | Kowabonga : "Janv.-Août 2016" (index.html:2654) contre "février à juillet 2016" (parcours.md:51) | D17 (lien kowabonga.co) | S |
| CONT-09 | Faits publiés absents de CLAUDE.md : "4 à 10 projets par an", "format hybride", "Communautique (depuis 2016)" (parcours.md:31, 47, 48), "organismes québécois depuis 2016" (faq.yml:73) | SEO-11 (partie 2016) | S |
| CONT-10 | Jaiio "2021-2022" publié alors que _cas/jaiio.md:19 note "proposition non re-confirmée" | | S |
| CONT-11 | Kaa Couture : témoignage "installer un eshop sur un site vitrine" contre "disposait déjà d'une boutique" (kaa-couture.md:15, 27) ; la page devis lie kaacouture.com dont l'outil 3D n'est pas celui réalisé | | S |
| CONT-12 | Note "objectif CDI, voir CLAUDE.md" publiée en commentaire HTML sur l'accueil (`_site/index.html:2795`), contraire à la discrétion décidée ; 11 autres notes de travail publiées (sans risque) | | S |
| CONT-14 | CGV : "via le formulaire de contact" (index.html:3727) alors qu'aucun formulaire n'existe ; clause TVA au conditionnel (index.html:3784) | D15 | S |
| A11Y-02 | Les 5 fenêtres projets de l'accueil ne s'ouvrent pas au clavier (`DIV tabIndex=-1` sans rôle) | D18 | S |
| A11Y-06 | Pages internes : la fiche Gestion/Coût/Délai précède l'introduction et le bouton dans le DOM (`_includes/page-hero.html:41-45`) ; bouton à 865 px (1280) et 1 217 px (375) | CONV-01 | S |
| CONV-02 | Aucun bouton d'appel entre l'en-tête et le pied de page des 5 pages de service | | S |
| CONV-03 | Études de cas sans bouton hors pied de page (`_layouts/cas.html` : `cta=false`) | | S |
| SEO-05 | Liens morts : bioandfood.com (domaine inexistant, témoignage, index.html:2978) et kowabonga.co (certificat invalide, 404) ; 10 `target="blank"` | CONV-05, CONV-13 | S |
| PERF-09 | Cloudflare sert CSS et JS avec un cache d'un an alors que leurs noms ne changent pas : un visiteur peut garder l'ancienne version après une mise à jour (préventif) | | S |
| CONT-02 | "Mes savoir-faire" : "résultats mesurables", "synergie parfaite", "Suivi post-lancement" (index.html:2373-2388) contre "aucun service de maintenance après livraison" (CGV, index.html:4080) | D9 | M |
| CONT-05 | Billetterie et réservation confondues (reservation.md:19, 67, 98 ; index.html:1121, 1124, 2744) | | M |
| A11Y-04 | Témoignages et logos défilent seuls, sans pause ni prise en compte de `prefers-reduced-motion` | D19 | M |
| CONV-04 | Aucun témoignage sur les pages de service ; témoignages de l'accueil loin des boutons | D19 | M |
| SEO-03 | Réponses de la FAQ à la première personne, sans nom de Guillaume Pelletier ni de dontbe.cool : non autonomes pour les moteurs génératifs | | M |
| SEO-04 | `/cgv` et `/mentions-legales` en 404 sans JavaScript (local et en ligne) ; CGV accessibles seulement par une fenêtre de l'accueil | A11Y-03, CONV-15 | M |
| SEO-08 | Aucune étude de cas liée depuis l'accueil ; `/faq/` liée seulement par le menu et le pied de page | | M |
| PERF-03 | `plugins-min.css` (870 Ko) bloquant sur toutes les pages, inutilisé à 98 % (Font Awesome et Vegas sans usage) ; gain mesuré en ligne : 135 Kio, 350 ms | PERF-04 | M |

Décision existante, non retenue comme défaut : SEO-02 (téléphone dans le JSON-LD, conservé par Guillaume le 2026-12-02). Rappelé en section 5.

### Mineurs (confirmés par l'agent 6 ou par sondage)

| ID | Constat | Regroupe | Effort |
|---|---|---|---|
| SEO-01 | Dates de mise à jour figées au 2026-12-01 (sitemap, `dateModified`, "Mise à jour") alors que 8 sources ont changé le 2026-12-02 | CONT-13 | S |
| A11Y-07 | 5 `<main>` sur l'accueil (4 dans des `<details>` fermés), `<main>` dans un `<p>` | | S |
| CONT-15 | Marketplace : étape "plateforme hébergée" restée après le retrait de Sharetribe (marketplace.md:28) | | S |
| CONT-16 | Accueil : "Paris Dauphine, Ecole des Mines" (index.html:2579), hors faits | | S |
| CONT-17 | FAQ : Ecologis Énergies compté parmi les "générateurs de devis" ; rencontre en personne étendue à la Marne | SEO-11 (partie Ecologis) | S |
| CONT-18 | "Echofab" contre "échofab" ; "plusieurs refontes" contre "Deux refontes" | SEO-10 | S |
| CONT-26 | "Reims, France", "Bétheny, France", "www.dontbe.cool" selon les endroits ; "Grand Est" du JSON-LD visible nulle part | SEO-09 | S |
| CONT-28 | Parenthèses imbriquées dans l'année d'échofab sur /realisations/ | | S |
| A11Y-10 | Identifiant `contact` en double sur /parcours/ | | S |
| A11Y-11 | Boutons Précédent/Suivant des témoignages : liens `#0` dans des boutons Swiper aux libellés anglais | D11 | S |
| A11Y-16 | Libellés en anglais ou peu explicites ("light/dark mode", "En voir +") | | S |
| A11Y-19 | `maximum-scale=2` dans la balise viewport | | S |
| CONV-07 | "Discutons de votre projet !" ouvre un e-mail sur l'accueil, Calendly ailleurs | | S |
| CONV-12 | Liens vers les sites clients : même onglet sur les pages de service, nouvel onglet ailleurs | | S |
| SEO-06 | Aucune page 404 personnalisée | | S |
| SEO-07 | Balises X (Twitter) et `og:site_name` absentes des pages internes | | S |
| SEO-12 | `Person.url` pointe vers `/parcours/` sur les 16 pages | | S |
| SEO-15 | `llms.txt` : formulation ambiguë "à Bétheny ... depuis 2016" | | S |
| PERF-08 | 166 images sur 175 sans `width`/`height` (CLS déjà 0,001 à 0,005 : gain négligeable) | | S |
| A11Y-05 | À 375 px, la photo détourée touche 2 lignes de l'introduction ; texte lisible | | M |
| A11Y-08 | `h6 role="presentation"` contenant des liens ou des dates : 38 des 41 erreurs pa11y | | M |
| CONT-21 | Accueil : 84 lignes à apostrophe courbe, 14 tirets demi-cadratins, fautes | A11Y-14 | M |
| CONV-09 | Script Calendly chargé sur chaque page avant tout clic (7 Kio, 0 ms de blocage mesurés) | D14 | M |
| PERF-05 | `libs.min.js` inutilisé à 63 %, Typed.js et Masonry sans usage ; gain mesuré en ligne : 119 Kio, 320 ms | | M |

Information sans action : PERF-10 (compression absente seulement sur le serveur local).

## 3. Arbitrages

| # | Recommandations en conflit | Choix | Raison |
|---|---|---|---|
| C1 | PERF-01 propose de supprimer l'écran de chargement ; l'accueil est la référence visuelle de Guillaume | Correction minimale : `imagesLoaded` limité au hero, événement `always` au lieu de `done`, délai maximal de 3 s, `<noscript>` qui masque le loader, garde `prefers-reduced-motion` (A11Y-04) | Supprime le blocage et VERIF-01 sans changer le rendu. La suppression reste une décision (section 5). |
| C2 | Plus de boutons (CONV-02, CONV-03) contre script Calendly sur chaque page (CONV-09) | Ajouter les boutons ; CONV-09 en lot C | Les nouveaux boutons réutilisent le lien existant, sans script supplémentaire. Calendly pèse 7 Kio et 0 ms de blocage : seul l'argument RGPD (requête tierce sans clic) reste, il est à trancher. |
| C3 | Formulaire tiers (CONV-11) contre décision "Calendly seul" | Garder Calendly et l'e-mail ; CONV-11 n'entre dans aucun lot | Décision existante (JOURNAL, 2026-12-01). Un formulaire tiers ajoute un script ou une iframe, reproche déjà fait à Youform. Corriger seulement le texte des CGV (CONT-14). |
| C4 | Réponses FAQ à la troisième personne (SEO-03) contre voix "je" du site et d'ENTITE.md | Variante légère : nommer l'auteur dans la première phrase de l'introduction des 5 pages de service ; nommer l'auteur dans les réponses "qui" et "où" (Q4, Q7, Q19) ; remplacer "depuis la section contact du site" par "à hi@dontbe.cool" | Garde la cohérence de ton ; le JSON-LD `FAQPage` est déjà relié à `Person`. |
| C5 | CONV-01 (réordonner en CSS) contre A11Y-06 (réordonner le DOM) | A11Y-06 | L'ordre DOM règle la lecture d'écran et la position du bouton en une seule modification. |
| C6 | Fenêtres projets en liens (A11Y-02) et liens vers les études de cas (SEO-08) | Compatibles, même passe | Les liens vers les cas vont dans la fenêtre, pas dans la carte cliquable, pour éviter les liens imbriqués. |
| C7 | Remplacement des apostrophes de l'accueil (CONT-21) contre témoignages verbatim contrôlés par `check_jsonld.rb` | Remplacer dans `index.html`, puis régénérer `_data/testimonials.yml`, puis relancer le script | Sinon le contrôle JSON-LD échoue. Le fond des CGV ne change pas. |
| C8 | Témoignages sur les pages de service (CONV-04) contre contradiction Kaa Couture (CONT-11) | Régler CONT-11 avant CONV-04 | Placer ce témoignage sur la page e-commerce renforcerait la contradiction. |
| C9 | Pages CGV dédiées (SEO-04) et poids du DOM de l'accueil (PERF-12) | Un include unique pour le texte, utilisé par les pages `/cgv/` et `/mentions-legales/` ; retrait des fenêtres seulement si Guillaume l'accepte | Une seule source de texte, aucune perte de fonction. |
| C10 | CONT-07 propose de modifier CLAUDE.md | Aucune modification sans réponse de Guillaume | CLAUDE.md est la source de faits ; seule la version "agences" y figure aujourd'hui. |
| C11 | CONV-06 (lien Contact du menu vers la section de la page) contre choix de menu du 2026-12-02 | Non retenu | Décision existante de Guillaume. |

## 4. Plan d'action

Cocher les lots à appliquer. "Validation" = réponse de Guillaume nécessaire avant correction (voir section 5).

### [x] Lot A : bloquants

- [x] A11Y-01 : ajouter dans `css/pages.css` un style `:focus-visible` (contour de 2 px, couleur à contraste suffisant en clair et sombre) pour `a`, `button`, `summary`, `[tabindex]`. Fichiers : `css/pages.css`. Validation : non.
- [x] PERF-01 (+ PERF-02, VERIF-01) : `imagesLoaded` limité au hero, `on('always')`, délai maximal de 3 s, `<noscript>` pour le loader, garde `prefers-reduced-motion`. Fichiers : `js/app-min.js`, `index.html`. Validation : oui (garder l'animation corrigée ou la supprimer, décision 1).
- [x] CONT-01 : réécrire "Ma solution" des 5 fenêtres projets sans promesse de résultat, avec les garanties de CLAUDE.md. Fichiers : `index.html`. Validation : oui (décision 2).

### [x] Lot B : importants à effort S ou M

- [x] CONT-06 : "de mode de seconde main" aux 4 endroits. Fichiers : `_data/faq.yml`, `_services/marketplace.md`, `methode.md`, `parcours.md`. Validation : non (fait de CLAUDE.md).
- [x] CONT-12 : passer les notes de travail en `{% comment %}`, garder les commentaires de source. Fichiers : `index.html`, `_services/*.md`, `_cas/*.md`, pages. Validation : non.
- [x] A11Y-02 : rendre les 5 déclencheurs de fenêtres focalisables (lien ou `role="button"`, `tabindex="0"`, Entrée et Espace). Fichiers : `index.html`, `js/app-min.js` si nécessaire. Validation : non.
- [x] A11Y-06 (+ CONV-01) : introduction et bouton avant la fiche dans le DOM, ordre visuel conservé sur grand écran. Fichiers : `_includes/page-hero.html`, `css/pages.css`. Validation : non.
- [x] CONV-02 : include du bouton "Discutons en visio !" après la section "Comment je pilote le projet" des 5 pages de service. Fichiers : `_layouts/service.html` ou `_includes/sections.html`. Validation : non.
- [x] CONV-03 : activer le bouton dans l'en-tête des études de cas et en fin de page. Fichiers : `_layouts/cas.html`. Validation : non.
- [x] SEO-05 (+ CONV-05, CONV-13) : bioandfood.com et kowabonga.co en texte sans lien (même règle que fullpranayoga.com) ; `target="blank"` corrigé en `target="_blank"` avec `rel="noopener"`. Fichiers : `index.html`, `parcours.md`. Validation : non.
- [x] PERF-09 : ajouter un paramètre de version aux CSS et JS (`?v={{ site.time | date: '%s' }}`). Fichiers : `_layouts/default.html`, `index.html`. Validation : non.
- [x] CONT-03 : une phrase de délai unique, avec sa condition, sur méthode, FAQ et budget. Fichiers : `methode.md`, `_data/faq.yml`, `budget-et-delais.md` (CGV 4.2 seulement si Guillaume le décide). Validation : oui (décision 3).
- [x] CONT-04 : "Selon le devis, un projet comprend" et formulation du serveur. Fichiers : `methode.md`, `index.html`. Validation : oui (décision 4).
- [x] CONT-07 : aligner MyYogaConnect sur une seule version. Fichiers : `methode.md`, `parcours.md`, `_services/abonnement.md`, `_cas/myyogaconnect.md`, CLAUDE.md. Validation : oui (décision 5).
- [x] CONT-08 : mêmes dates Kowabonga sur l'accueil et /parcours/. Fichiers : `index.html`, `parcours.md`. Validation : oui (décision 6).
- [x] CONT-09 : valider ou retirer les faits absents de CLAUDE.md. Fichiers : `parcours.md`, `_data/faq.yml`, CLAUDE.md. Validation : oui (décision 7).
- [x] CONT-10 : confirmer ou retirer "2021-2022". Fichiers : `_cas/jaiio.md`, `parcours.md`. Validation : oui (décision 8).
- [x] CONT-11 : contextualiser le témoignage Kaa Couture ; lier l'étude de cas au lieu de kaacouture.com sur la page devis. Fichiers : `_cas/kaa-couture.md`, `_services/generateur-de-devis.md`. Validation : oui (décision 9).
- [x] CONT-14 : CGV 3727 (moyens de contact réels), statut, clause TVA sans "Si". Fichiers : `index.html`. Validation : oui (décision 10).
- [x] CONT-02 : réécrire "Mes savoir-faire" sans résultat garanti ni suivi non prévu. Fichiers : `index.html`. Validation : oui (décision 11).
- [x] CONT-05 : distinguer billetterie et réservation sur la page réservation, la FAQ et l'accueil ; nommer l'extension réellement utilisée, source officielle en commentaire. Fichiers : `_services/reservation.md`, `_data/faq.yml`, `index.html`. Validation : oui (décision 12).
- [x] A11Y-04 : bouton pause sur les témoignages, arrêt du défilement si `prefers-reduced-motion`. Fichiers : `index.html`, `js/app-min.js`, `css/pages.css`. Validation : oui (décision 13).
- [x] CONV-04 (après CONT-11) : un témoignage par page de service, près du bouton. Fichiers : `_data/testimonials.yml`, `_layouts/service.html`. Validation : oui (décision 14).
- [x] SEO-03 : variante légère (arbitrage C4). Fichiers : `_services/*.md`, `_data/faq.yml`. Validation : oui (décision 15).
- [x] SEO-04 (+ A11Y-03, CONV-15) : pages `/cgv/` et `/mentions-legales/` depuis un include partagé ; liens du pied de page vers ces pages. Fichiers : `_includes/`, nouvelles pages, `index.html`, `_includes/site-footer.html`. Validation : oui (décision 16).
- [x] SEO-08 : liens vers les études de cas depuis l'accueil (fenêtres projets ou grille) ; lien vers `/faq/` dans la section FAQ des pages de service. Fichiers : `index.html`, `_layouts/service.html`. Validation : non.
- [x] PERF-03 (+ PERF-04) : retirer Font Awesome et Vegas de `plugins-min.css`, ne garder que les graisses Phosphor utilisées. Fichiers : `css/plugins-min.css` (ou nouvelle feuille réduite), `fonts/`. Validation : non. Remesurer en ligne après.

### [x] Lot C : le reste

- [x] SEO-01 (+ CONT-13) : `last_modified_at` à la date de mise en ligne ; règle ajoutée à la procédure de fin de phase. Fichiers : front matter des pages modifiées, JOURNAL. Validation : non.
- [x] A11Y-07 : un seul `<main>`, `<details>` hors des `<p>`. Fichiers : `index.html`. Validation : non.
- [x] CONT-15 : étape "Choix techniques" de la marketplace sans plateforme hébergée. Fichiers : `_services/marketplace.md`. Validation : non.
- [x] CONT-16 : "Université Paris Dauphine" seul, ou École des Mines ajoutée aux faits. Fichiers : `index.html`, `parcours.md`. Validation : oui (décision 17).
- [x] CONT-17 (+ SEO-11 Ecologis) : formulation exacte d'Ecologis et de la rencontre en personne. Fichiers : `_data/faq.yml`. Validation : oui (décision 18).
- [x] CONT-18 (+ SEO-10) : "échofab" partout, "deux versions du site". Fichiers : `_data/faq.yml`, `_cas/echofab.md`. Validation : non.
- [x] CONT-26 (+ SEO-09) : "Bétheny, agglomération de Reims" partout, "https://dontbe.cool" ; une phrase de zone visible (Reims, Marne, Grand Est, France à distance, francophonie). Fichiers : `index.html`, `_includes/site-footer.html`. Validation : non (faits de CLAUDE.md).
- [x] CONT-28 : champ court pour l'année d'échofab dans la liste. Fichiers : `_cas/echofab.md`, `realisations.md`. Validation : non.
- [x] A11Y-10, A11Y-11, A11Y-16, A11Y-19 : identifiant unique, libellés français des boutons Swiper, libellé du bouton de thème, viewport sans `maximum-scale`. Fichiers : `parcours.md`, `index.html`, `_layouts/default.html`. Validation : non.
- [x] CONV-07 : même cible pour "Discutons de votre projet !" sur toutes les pages. Fichiers : `index.html`, `_includes/site-footer.html`. Validation : non.
- [x] CONV-12 : même comportement d'ouverture pour tous les liens clients. Fichiers : `_services/*.md`, `index.html`. Validation : non.
- [x] SEO-06 : page `404.html` avec liens vers les pages principales. Fichiers : `404.html`. Validation : non.
- [x] SEO-07 : balises X et `og:site_name` dans le layout des pages internes. Fichiers : `_layouts/default.html`. Validation : non.
- [x] SEO-12 : `Person.url` vers l'accueil, `/parcours/` en `subjectOf` ou retiré. Fichiers : `_includes/jsonld.html`. Validation : non.
- [x] SEO-15 : phrase du `llms.txt` reformulée. Fichiers : `llms.txt`. Validation : non.
- [x] PERF-08 : `width` et `height` sur les images (priorité à l'image LCP). Fichiers : `index.html`. Validation : non. Fait pour l'image du hero et les 18 icônes ; les autres images restent sans dimensions.
- [x] A11Y-05 : décalage de la photo du hero à 375 px. Fichiers : `css/pages.css`. Validation : non.
- [x] A11Y-08 : remplacer les `h6 role="presentation"` contenant des liens ou des dates par des `p` ou `span` stylés. Fichiers : `_includes/page-hero.html`, `index.html`, `css/pages.css`. Validation : non.
- [x] CONT-21 : apostrophes droites, tirets, fautes de l'accueil (ordre de l'arbitrage C7). Fichiers : `index.html`, `_data/testimonials.yml`. Validation : non.
- [x] CONV-09 : charger le script Calendly au premier clic. Fichiers : `_layouts/default.html`, `index.html`. Validation : oui (décision 19).
- [x] PERF-05 : retirer Typed.js et Masonry de `libs.min.js`. Fichiers : `js/libs.min.js`. Validation : non.
- [x] Mineurs non contre-vérifiés : traités le 2026-12-02 : CONT-19, 20, 22, 23, 24, 25, 27 ; A11Y-09 (sauf logo dans le header), 12, 13, 15, 16, 17 ; CONV-10 (45 minutes, validé par Guillaume), CONV-14 ; SEO-13, 14. A11Y-18 (libellés sous les icônes, décision de Guillaume). Restent : CONV-08 (réglage Calendly : téléphone facultatif), PERF-06 (icônes en SVG, effort L), PERF-07 (conversion et redimensionnement d'images), PERF-11 (rien à faire tant que Cloudflare Fonts est actif), PERF-12 (fenêtres CGV et mentions retirées de l'accueil le 2026-12-02, décision de Guillaume ; le reste du DOM n'est pas réduit).

## 5. Décisions et informations à fournir par Guillaume

1. PERF-01 : garder l'animation d'entrée corrigée (hero seul, délai maximal de 3 s), ou supprimer l'écran de chargement ?
   Décision : supprimer l'écran de chargement
2. CONT-01 : quelles fonctions garder dans "Ma solution" de chaque fenêtre projet ? Retirer "Gestion hôtelière avancée", "rappels automatiques" (réservation) et "Suivi et analytics avancés" (devis), sauf projet réalisé à citer ?
   Décision : Retirer "Gestion hôtelière avancée"
3. CONT-03 : condition exacte de la promesse de délai (par exemple "si vous transmettez les éléments et les validations aux dates prévues") ; garder ou non "selon la complexité du projet" dans les CGV 4.2 ?
   Décision : les délais sont indicatifs même ceux précisés dans le devis, et dépendent des échanges avec le porteur de projet ainsi que des éventuelles contraintes non anticipées avant le devis
4. CONT-04 : configurez-vous le serveur (Ansible) sur la plupart des projets, ou seulement l'installation du site ?
   Décision : Les serveurs peuvent être provisionnés et déployés sans problème si l'hébergement n'est pas info-géré, et ça peut être même une optimisation du projet d'automatiser les tests et actions lors des provisions et déploiement.
5. CONT-07 : MyYogaConnect, les développeurs mobiles et le consultant Google Ads étaient-ils en agence ? Quelle version garder dans CLAUDE.md et sur le site ?
   Décision : Oui les développeurs mobiles et le consultant Google Ads étaient en agence
6. CONT-08 : mois de début et de fin de Kowabonga ; mois de début de l'activité indépendante.
   Décision : kowabonga de Janvier à Août et l'activité indépendante à partir de Septembre
7. CONT-09 : valider ou retirer "4 à 10 projets par an", FAB16 2019-2021, "format hybride", "Communautique (depuis 2016)", "organismes québécois depuis 2016".
   Décision : Pas compris
8. CONT-10 : années de la mission Jaiio.
   Décision : De Juin 2021 à Octobre 2022
9. CONT-11 : la boutique Kaa Couture existait-elle au moment de l'audit cité par la cliente ? Le témoignage date-t-il de cet audit ?
   Décision : La boutique existait mais sans le configurateur visuel. Le témoignage date de juste après l'audit UX
10. CONT-14 : régime de TVA actuel (franchise en base ou assujetti) ; moyens de contact à citer dans les CGV.
    Décision : asujetti à la TVA. Moyen de contact : email
11. CONT-02 : "Intégration continue et livraisons progressives", "Tableaux de bord en temps réel" : pratiques réelles, sur quels projets ? Sinon retrait.
    Décision : Organisation autour d'un Kanban (qui fait office de tableau de bord pour suivre l'avancement) : si ce sont des developpements de fonctionnalité (hors lancement et refontes), les livraisons sont progressives. Pour tous les projets
12. CONT-05 : Full Prana Yoga vendait-il des places à des cours datés (billetterie) ou des créneaux sur des ressources (réservation) ? Quelle extension de billetterie était utilisée ?
    Décision : C'était des places à des cours sur des créneaux défini (par exemple 2 places pour le cours du Lundi 18h). Le plugin était The events calendar avec Ticket plus
13. A11Y-04 : bouton pause sur les témoignages, ou arrêt du défilement automatique ?
    Décision : arrêt du défilement automatique
14. CONV-04 : quel témoignage placer sur chaque page de service (un par type de projet, rattachement exact) ?
    Décision : un par type de projet
15. SEO-03 : variante légère (nom dans l'introduction et dans les réponses "qui" et "où") ou réponses de la FAQ à la troisième personne ?
    Décision : variante légère
16. SEO-04 : créer `/cgv/` et `/mentions-legales/` ; garder ou retirer les fenêtres CGV et mentions de l'accueil ?
    Décision : créer `/cgv/` et `/mentions-legales/` et il faut que le footer qui contient les liens soit présent sur toutes les pages
17. CONT-16 : rôle de l'École des Mines dans le master (co-délivrance ou non).
    Décision : Co délivrance (cours et professeurs provenaient de cette école)
18. CONT-17 : Ecologis Énergies est-il un générateur de devis ou un simulateur d'aides ? Rencontre en personne dans toute la Marne ou seulement dans l'agglomération de Reims ?
    Décision : Ecologis Énergies était un simulateur d'aide. Rencontre en personne sur l'agglomération de Reims
19. CONV-09 : charger Calendly seulement au clic (aucune requête vers Calendly avant action du visiteur) ?
    Décision : oui ok
20. CONT-24 : le suivi des conversions est-il proposé sur chaque générateur de devis ?
    Décision : le suivi des conversions est proposé pour tous les sites via Google ANalytics
21. CONT-25 et CONT-27 : ajouter Claude Code à la stack de CLAUDE.md ; ajouter "échofab (graphiste)" à la coordination attestée ?
    Décision : ok
22. CONT-19 et CONT-20 : coordination possible sur un projet de réservation ? Existe-t-il un témoignage publiable pour un projet sur abonnement ?
    Décision : Oui coordination possible sur un projet de réservation. Mais pas de rémoignage pour un projet sur abonnement
23. SEO-02 (rappel d'une décision existante) : le téléphone reste dans le JSON-LD sans être visible sur le site. Le confirmer, l'afficher, ou le retirer ?
    Décision : retirer le téléphone
24. Mise en ligne : la branche `geo` est en retard sur `p7` et contient des informations sensibles dans son historique. Les corrections seront faites sur `p7` ; confirmer que `geo` ne sert plus.
    Décision : Tu avais dit "Oui. Je ferais P7 sur une branche p7 créée depuis geo-v2, pas depuis main, car P7 s'appuie sur les pages du chantier GEO. Au moment de publier, il suffira de fusionner geo-v2 puis p7, ou seulement p7, qui contient tout."

## 6. Précisions de Guillaume (2026-12-02, après lecture des décisions)

- Décision 3 : la garantie "livraison dans le délai du devis" est retirée partout, CLAUDE.md compris. Tous les délais sont indicatifs, y compris ceux du devis. Effet sur CONT-03 : remplacer la promesse de délai par cette phrase sur méthode, FAQ, budget, accueil et CGV.
- Décision 7, reformulée puis validée : les 5 affirmations sont exactes. "4 à 10 projets par an depuis 2016, dont des projets de plus d'un an" ; FAB16 / Fab City Montréal 2019-2021 ; format hybride (billets "streaming" à côté des billets physiques, liens pour chaque conférence et atelier) ; Communautique depuis septembre 2016 ; organismes québécois depuis 2016 (Communautique, septembre 2016). CONT-09 se résout par l'ajout aux faits de CLAUDE.md, sans retrait sur le site.
- Décision 12, corrigée : Full Prana Yoga est un projet de réservation, pas de billetterie. Nombre de places limité par cours, formules comme des packs de 10 cours, réservation des cours au fur et à mesure, avec The Events Calendar et Event Tickets Plus. Effet sur CONT-05 : la page réservation garde Full Prana Yoga comme exemple de réservation ; seule la distinction avec la billetterie (FAB16) est à clarifier.
- Décision 13 : arrêt du défilement automatique des témoignages et des logos clients.
- Décision 14 : rattachement validé. E-commerce : Karolle-Anne Taillé (Kaa Couture) ; générateur de devis : Romain Plagnard (Menuiserie Fenêtre) ; réservation : Aurore Guillot (Full Prana Yoga) ; marketplace : Judith Fauconnier (Trade Medical) ; abonnement : aucun témoignage.
- CLAUDE.md mis à jour avec les décisions 3 à 12, 17, 18, 20 à 24 (voir JOURNAL, "Décisions de l'audit").

Lots A, B et C appliqués le 2026-12-02 (voir JOURNAL).
