# Audit 6 : contre-vérification des audits 1 à 5 (2026-12-02)

Agent 6, branche `p7` (commit `3558739`), serveur local http://localhost:4001. Lecture seule : aucun fichier du site ni des 5 rapports modifié, aucun commit. `docs/geo/prive/` non lu.
Référentiel : CLAUDE.md, docs/geo/audit/PAGES.md, les 5 rapports, docs/geo/JOURNAL.md (P3 à P7 et entrées du 2026-12-02).

## Résumé

1. 38 constats bloquants ou importants rejoués : 26 confirmés, 11 à nuancer, 1 "décision existante" (SEO-02, téléphone), 0 infirmé. Les citations de fichier et de ligne des 5 rapports sont exactes sur tous les points contrôlés.
2. Les 3 bloquants sont confirmés : promesses de revenus garantis sur l'accueil (CONT-01), focus clavier invisible (A11Y-01), animation d'entrée liée à `imagesLoaded` (PERF-01).
3. Constat nouveau, plus grave que PERF-01 : l'écran de chargement de l'accueil ne disparaît jamais si une seule image échoue (`imgLoad.on('done')` sans `fail` ni `always`, aucun délai de secours), ni sans JavaScript (VERIF-01, preuve rejouée).
4. L'agent 3 écrit "Sans JavaScript [...] Pas de constat" et le JOURNAL P7 "HTML statique vérifié" : c'est vrai pour les robots, faux pour un visiteur, qui voit "0%" en plein écran.
5. 21 groupes de doublons ; les principaux : `/cgv` 404 (A11Y-03, SEO-04, CONV-15), liens morts (CONV-05, CONV-13, SEO-05), dates (CONT-13, SEO-01), en-tête des pages internes (A11Y-06, CONV-01).
6. Gravités revues à la baisse : A11Y-05 (chevauchement partiel, pas sur toute la hauteur), A11Y-07, SEO-01 et CONT-13 (à faire au déploiement), PERF-04 (mesure sans compression).
7. CONT-07 (MyYogaConnect) : la version "agence mobile, agence Google Ads" est celle de CLAUDE.md, source autorisée. Ne pas aligner automatiquement sur l'étude de cas : faire trancher Guillaume.
8. CONV-06 (lien Contact du menu vers l'accueil) contredit en partie le choix de menu de Guillaume ("sections de l'accueil (À propos, Contact)") : marqué décision existante.
9. Contradiction principale : SEO-03 (réponses FAQ nommant l'auteur, voire à la troisième personne) contre la voix "je" de tout le site ; je recommande la variante légère.
10. CONV-09 (Calendly chargé au clic) ne se justifie pas par la performance (7 Kio, 0 ms de blocage selon PERF) mais seulement par la requête tierce sans action de l'internaute.

## Tableau des constats bloquants et importants

| ID | Titre court | Gravité annoncée | Verdict | Gravité retenue | Raison courte |
|---|---|---|---|---|---|
| CONT-01 | Fenêtres projets : revenus garantis contre CGV | bloquant | confirmé | bloquant | lignes 818, 1450-1451 contre CGV 3836, 3957 relues |
| CONT-02 | "Mes savoir-faire" : résultats garantis | important | confirmé | important | 2373, 2386, 2388 contre CGV 4080 |
| CONT-03 | Délai sans condition contre CGV indicatives | important | confirmé | important | methode.md:58, faq.yml:20 contre CGV 3849-3850 ; modifier les CGV demande Guillaume |
| CONT-04 | Serveur "compris" contre CGV 8.1 | important | confirmé | important | methode.md:44-46 contre index.html:4067-4070 |
| CONT-05 | Billetterie et réservation confondues | important | confirmé | important | reservation.md:19, 22, 67, 98 ; correction à préciser (Event Tickets) |
| CONT-06 | Jaiio prêt-à-porter / seconde main | important | confirmé | important | 4 occurrences relues ; fait CLAUDE.md |
| CONT-07 | MyYogaConnect : agences ou développeurs | important | à nuancer | important | CLAUDE.md porte la version "agence" ; ne pas aligner sans Guillaume |
| CONT-08 | Kowabonga : dates divergentes | important | confirmé | important | index.html:2654 contre parcours.md:51 ; l'accueil suit le CV (JOURNAL) |
| CONT-09 | Parcours et FAQ : faits absents de CLAUDE.md | important | confirmé | important | `git grep` : seulement dans parcours.md et faq.yml |
| CONT-10 | Jaiio 2021-2022 non confirmé | important | confirmé | important | _cas/jaiio.md:19 "proposition non re-confirmée" |
| CONT-11 | Kaa Couture : témoignage et lien 3D | important | confirmé | important | kaa-couture.md:15 contre :27 ; devis.md:98 lie kaacouture.com |
| CONT-12 | Notes internes en commentaires HTML | important | à nuancer | important (CDI), mineur (autres) | 12 commentaires trouvés (motif différent de l'agent 1) ; seul "objectif CDI" de l'accueil est sensible |
| CONT-13 | Dates périmées | important | à nuancer | mineur | doublon SEO-01 ; à faire au déploiement |
| CONT-14 | CGV : formulaire inexistant, statut, TVA | important | à nuancer | important | formulaire confirmé ; auto-entrepreneur = micro-entrepreneur ; un n° de TVA n'exclut pas la franchise |
| A11Y-01 | Focus clavier invisible | bloquant | confirmé | bloquant | 12 tabulations rejouées : `outline: none`, `box-shadow: none` |
| A11Y-02 | Fenêtres projets inaccessibles au clavier | important | confirmé | important | 5 `DIV tabIndex=-1`, sans rôle |
| A11Y-03 | `/cgv`, `/mentions-legales` en 404 | important | confirmé | important | doublon SEO-04 ; 404 en local et en ligne |
| A11Y-04 | Défilement automatique sans pause | important | confirmé | important | `autoplay:!0`, 0 `prefers-reduced-motion` dans le JS et les CSS du site |
| A11Y-05 | Photo sur le texte à 375 px | important | à nuancer | mineur | rectangles identiques, mais image détourée : 2 lignes touchées, texte lisible |
| A11Y-06 | Réponse directe après la fiche | important | confirmé | important | doublon CONV-01 ; page-hero.html:41-45 |
| A11Y-07 | 5 `<main>` sur l'accueil | important | à nuancer | mineur | 5 confirmés, mais 4 dans des `<details>` fermés par défaut |
| CONV-01 | Bouton sous le premier écran | important | confirmé | important | mesures rejouées : 865 px (1280) et 1 217 px (375) |
| CONV-02 | Aucun CTA au milieu des services | important | confirmé | important | aucun lien Calendly entre le hero et le pied de page |
| CONV-03 | Études de cas sans CTA | important | confirmé | important | `_layouts/cas.html` : `cta=false` |
| CONV-04 | Aucun témoignage sur les services | important | confirmé | important | `testimonials` lu seulement par jsonld.html |
| CONV-05 | bioandfood.com mort | important | confirmé | important | doublon SEO-05 ; DNS inexistant via 1.1.1.1 |
| SEO-01 | Dates figées au 2026-12-01 | important | à nuancer | mineur | 16 lastmod 2026-12-01 ; p7 non en ligne, à régler à la mise en ligne |
| SEO-02 | Téléphone dans le JSON-LD | important | décision existante | sans objet | JOURNAL 2026-12-02 : "téléphone conservé dans les données structurées" |
| SEO-03 | FAQ sans nom, à la première personne | important | à nuancer | important | constat exact ; correction à limiter (voir contradictions) |
| SEO-04 | `/cgv` en 404 sans JS | important | confirmé | important | ID de référence du groupe CGV |
| SEO-05 | kowabonga.co et bioandfood.com morts | important | confirmé | important | rejoué : DNS absent, SEC_E_WRONG_PRINCIPAL et HTTP 404 |
| SEO-08 | Études de cas peu liées | important | confirmé | important | aucun lien `/realisations/<cas>/` sur l'accueil ; `/faq/` seulement menu et pied de page |
| SEO-11 | FAQ : Québec depuis 2016, Ecologis | important | à nuancer | important (2016), mineur (Ecologis) | doublon CONT-09/CONT-17 ; parcours.md:48 dit aussi "Communautique (depuis 2016)" |
| PERF-01 | Animation d'entrée liée à `imagesLoaded` | bloquant | confirmé | bloquant | code relu ; aggravé par VERIF-01 |
| PERF-02 | Lazy loading annulé | important | confirmé | important | 78 requêtes d'images rejouées ; à fusionner avec PERF-01 |
| PERF-03 | `plugins-min.css` inutilisé à 98 % | important | confirmé | important | 870 408 octets, 0 classe `fa-` ou `vegas` ; gain en ligne modeste |
| PERF-04 | CSS bloquant sur les pages internes | important | à nuancer | mineur | 6 990 ms mesurés sans compression ; à fusionner avec PERF-03 |
| PERF-09 | Cache d'un an sur fichiers non versionnés | important | à nuancer | important (préventif) | en-tête rejoué ; pour ce déploiement seul `app-min.js` change (1 ligne) |
| VERIF-01 (nouveau) | Loader permanent sans JS ou si une image échoue | - | nouveau | bloquant | test puppeteer : image bloquée, `#loader` jamais `loaded` |

Comptes : 26 confirmés, 11 à nuancer, 1 décision existante, 0 infirmé, 1 nouveau.

## Détail par constat (preuves rejouées)

### Contenus (agent 1)
- **CONT-01, confirmé.** index.html:818 "Revenus passifs garantis", 1450 "revenus passifs permanents", 1451 "revenus fixes et garantis", 723, 821, 1026, 1122, 1354, 1633, 1730, 1733 relus mot pour mot. CGV 3836 "obligation de moyens", 3957 "il ne saurait garantir un résultat spécifique". JOURNAL P7 ("Défilement des fenêtres projets") a noté ces textes "à reprendre si Guillaume le souhaite" : point en attente, pas une décision de les garder. Correction conforme à CLAUDE.md (aucun montant, aucune fonction sans source). Bloquant justifié : texte contractuellement contradictoire sur la même page, lisible par les moteurs dans le HTML.
- **CONT-02, confirmé.** 2373 "garantissent transparence, efficacité et résultats mesurables", 2386 "synergie parfaite", 2388 "Suivi post-lancement" contre 4080 "aucun service de maintenance après livraison". La correction reprend les garanties de CLAUDE.md (1 mois, 1 semaine) : conforme.
- **CONT-03, confirmé.** methode.md:58, faq.yml:20, budget-et-delais.md:81 sans condition ; index.html:552 avec condition ; CGV 3849-3850, 3865. Réserve sur la correction : retoucher les CGV 4.2 est une décision juridique de Guillaume (JOURNAL P4 recommande un conseil juridique pour les CGV) ; la phrase unique avec condition suffit côté pages.
- **CONT-04, confirmé.** methode.md:44, 46 ; index.html:455-456 ; CGV 4067, 4070 ; ecommerce.md:77 (Shopify).
- **CONT-05, confirmé.** reservation.md:19 "Vendre des places", :22 "Une réservation n'est pas une billetterie", :67, :98 ; index.html:1121, 1124, 2744. Réserve sur la correction : "The Events Calendar et sa billetterie" est imprécis, CLAUDE.md attribue la vente de places à Event Tickets Plus, "du même éditeur". Écrire l'extension de billetterie réellement utilisée pour Full Prana Yoga après confirmation de Guillaume, source officielle en commentaire.
- **CONT-06, confirmé.** faq.yml:36, marketplace.md:86, methode.md:68, parcours.md:46 contre jaiio.md:4, 27 et CLAUDE.md "seconde main dès l'origine".
- **CONT-07, à nuancer.** methode.md:67 et parcours.md:45 disent "agence mobile iOS/Android et agence Google Ads", exactement comme la liste "Coordination attestée" de CLAUDE.md ; seule l'étude de cas (myyogaconnect.md:37) parle de "deux développeurs mobiles et un consultant Google Ads". Les deux versions viennent de Guillaume. La correction proposée (aligner sur l'étude de cas et modifier CLAUDE.md) ne peut pas être appliquée sans sa réponse. Gravité important maintenue.
- **CONT-08, confirmé.** index.html:2654 "Janv.-Août 2016", parcours.md:51 "février à juillet 2016". Le JOURNAL (Retours sur l'accueil, 2026-12-02) dit que l'accueil a été synchronisé avec le CV de septembre 2026 : l'accueil est la source la plus récente. Même remarque pour CONT-16 ("Ecole des Mines", à l'accueil depuis la même synchronisation).
- **CONT-09, confirmé.** `git grep` "projets par an|crise sanitaire|2019-2021|depuis 2016" : "4 à 10 projets par an", "format hybride", "Communautique (depuis 2016)" n'existent que dans parcours.md:31, 47, 48 ; CLAUDE.md ne porte que "Indépendant depuis 2016".
- **CONT-10, confirmé.** _cas/jaiio.md:9 `annee: "2021-2022"`, :19 "proposition non re-confirmée". Point déjà ouvert au JOURNAL (P6 complément).
- **CONT-11, confirmé.** kaa-couture.md:15 (témoignage "installer un eshop sur un site vitrine") contre :27 "disposait déjà d'une boutique" ; generateur-de-devis.md:98 lie kaacouture.com, alors que :40 dit que l'outil 3D actuel n'est pas celui de 2020. Le témoignage est verbatim : ne pas le modifier, seulement le contextualiser après validation.
- **CONT-12, à nuancer.** Mon extraction (`<!--` contenant CDI, "valider par Guillaume", DNS, "retir") trouve 12 commentaires dans `_site` (l'agent 1 en compte 14 avec un motif plus large). `_site/index.html:2795` contient bien "objectif CDI, voir CLAUDE.md" : c'est le seul commentaire contraire à une décision (discrétion à l'accueil). Les autres sont des notes de travail sans risque réel. Passer en `{% comment %}` reste la bonne correction.
- **CONT-13, à nuancer.** Doublon de SEO-01 (voir plus bas).
- **CONT-14, à nuancer.** index.html:3727 "via le formulaire de contact" confirmé, aucun `<form>`. Mais "auto-entrepreneur" et "micro-entrepreneur" désignent le même régime ; un numéro de TVA intracommunautaire (3705) n'implique pas l'assujettissement. Le vrai défaut est la clause au conditionnel (3784). Important maintenu pour le texte contractuel, à faire valider par Guillaume.

### Accessibilité (agent 2)
- **A11Y-01, confirmé.** `css/main-min.css` : `a{text-decoration:none;outline:0;...}` et `button:active,button:focus{outline:none!important}` ; `css/pages.css` : aucune règle `focus`. Puppeteer, page e-commerce, 12 tabulations : les 12 éléments (menu, logo, fil d'Ariane, "Discutons en visio !") ont `outline=none 0px shadow=none`. Bloquant (WCAG 2.4.7) justifié.
- **A11Y-02, confirmé.** Les 5 `.portfolio-stack__inner.popup-trigger` sont des `DIV tabIndex=-1 role=null`.
- **A11Y-03, confirmé.** `curl` : `/cgv` 404, `/mentions-legales` 404 en local ; `https://dontbe.cool/cgv` 404. Voir doublon D1.
- **A11Y-04, confirmé.** `js/app-min.js` : `swiper-testimonials',{...autoplay:!0,speed:1000,loop:!0` ; `prefers-reduced-motion` : 0 dans main-min.css, pages.css, app-min.js (2 dans plugins-min.css). Le ralentissement des logos (20 s vers 32 s) est un choix de Guillaume (JOURNAL) : la garde `prefers-reduced-motion` et un bouton pause ne le contredisent pas.
- **A11Y-05, à nuancer.** Rectangles rejoués identiques (texte x 20-355, y 468-594 ; image x 56-415, y 314-754). Mais la capture à 375 px (`accueil-375.png`) montre une photo détourée : la tête touche "visio partout" sur 2 lignes, le texte est dessiné par-dessus et reste lisible. "Sur toute la hauteur du paragraphe" décrit les boîtes, pas le rendu. Gravité retenue : mineur.
- **A11Y-06, confirmé.** `_includes/page-hero.html:41-45` : `about-info` avant `about-descr`. À 375 px, introduction à 744 px (sous la barre de menu fixe), bouton à 1 217 px. Correction DOM + `order-md-first` préférable au `order` CSS de CONV-01.
- **A11Y-07, à nuancer.** `document.querySelectorAll('main').length` = 5 confirmé (index.html:2378, 2411, 2445, 2477) et `<p>` contenant des `<details>` confirmé. Les 4 `<main>` sont dans des `<details>` fermés par défaut, donc absents de l'arbre d'accessibilité tant qu'ils ne sont pas ouverts. Correction triviale, impact limité : mineur.

### Conversion (agent 3)
- **CONV-01, confirmé.** Mesures rejouées identiques : bouton à 865 px (1 280 x 800) et 1 217 px (375 x 812). Même cause et même correction qu'A11Y-06.
- **CONV-02, confirmé.** Aucun `a[href*=calendly]` entre le hero et le pied de page des pages de service. Le bouton du hero a `onclick="if(window.Calendly){...}"` avec `href` : un include réutilisant ce bouton n'ajoute aucun script.
- **CONV-03, confirmé.** `_layouts/cas.html` : `include page-hero.html ... cta=false`.
- **CONV-04, confirmé.** `git grep -l testimonials -- _layouts _includes` : seul `_includes/jsonld.html`. Réserve : le rattachement d'un témoignage à un type de projet est un fait à faire valider ; ne pas reprendre celui de Kaa Couture sur la page e-commerce sans régler CONT-11.
- **CONV-05, confirmé.** index.html:2978, `target="blank"` (10 occurrences confirmées). Voir doublon D2.
- Remarque sur la section "Sans JavaScript ... Pas de constat" de l'agent 3 : infirmée par VERIF-01 pour l'accueil (le lien Calendly existe, mais il est sous le loader).

### Référencement et GEO (agent 4)
- **SEO-01, à nuancer.** 16 `<lastmod>2026-12-01T00:00:00+01:00</lastmod>`, `"dateModified": "2026-12-01"` ; `git log -1` : 2026-12-02 pour les 5 services, `_data/faq.yml`, 2 cas, index.html. Exact, mais p7 n'est pas en ligne : la seule date qui comptera est celle du déploiement. À traiter comme étape de la mise en ligne, gravité mineur. Doublon CONT-13.
- **SEO-02, décision existante.** `_includes/jsonld.html:72` et `_config.yml:28` confirmés, numéro visible nulle part. Mais JOURNAL, "Réponses de Guillaume et fouille du NAS (2026-12-02)" : "téléphone conservé dans les données structurées". Le constat peut être rappelé à Guillaume (règle Google citée par l'agent 4), pas reclassé en défaut à corriger. Le bloc commenté `tel:+12127089400` (index.html:1923-1925) est un reste du thème, à supprimer sans enjeu.
- **SEO-03, à nuancer.** Aucune des 20 réponses ne contient "Guillaume Pelletier" ni "dontbe.cool" : exact (faq.yml:10, 25, 47 relus). Mais le passage complet à la troisième personne casse la voix "je" de toutes les pages, d'ENTITE.md (déclinaisons validées en première personne) et de `methode.md:23`. Voir contradiction C4.
- **SEO-04, confirmé.** Voir D1.
- **SEO-05, confirmé.** `curl.exe` : bioandfood.com "Could not resolve host", `Resolve-DnsName -Server 1.1.1.1` "Le nom DNS n'existe pas" ; kowabonga.co HTTPS "SEC_E_WRONG_PRINCIPAL", HTTP 404, A = 185.199.108-110.153 (GitHub Pages). La correction (nom en texte, sans lien) applique la décision du 2026-12-02 sur fullpranayoga.com : conforme.
- **SEO-08, confirmé.** `_site/index.html` ne contient que `href="/realisations/"`, aucun lien vers une étude de cas. Sur la page e-commerce, les 2 liens `/faq/` sont le menu (ligne 217) et le pied de page (ligne 734).
- **SEO-11, à nuancer.** faq.yml:73 et :125 confirmés. Mais "organismes québécois depuis 2016" est cohérent avec parcours.md:48 "Communautique (depuis 2016), organisme à but non lucratif à Montréal" : les deux affirmations tiennent ou tombent ensemble (CONT-09). Ecologis : la page devis le range elle-même dans ses réalisations (generateur-de-devis.md:97) ; "générateurs de devis" est un pluriel imprécis, mineur.

### Performance (agent 5)
- **PERF-01, confirmé et aggravé.** `js/app-min.js:41` `imagesLoaded(content)` avec `content=document.querySelector('body')` ; :43 `imgLoad.on('done',...)`. Lighthouse rejoué (accueil local, mobile) : performance 53, FCP 13,3 s, LCP 14,6 s, 78 requêtes d'images, 942 Kio de CSS inutilisé ; les 12 JSON de l'agent 5 donnent bien les médianes annoncées (53 / 58 / 58 / 61). Voir VERIF-01.
- **PERF-02, confirmé.** 78 requêtes d'images sur 81 sources distinctes, aucune image manquante dans `_site`. Même correction que PERF-01.
- **PERF-03, confirmé.** `css/plugins-min.css` : 870 408 octets ; 0 classe `fa-` ou `vegas` dans `_site`. En ligne, le gain annoncé est de 135 Kio / 350 ms : important pour toutes les pages, sans être urgent. Note : `curl` du 2026-12-02 reçoit ce fichier en `gzip`, pas en `br` comme écrit dans le résumé de l'agent 5 (sans effet sur le constat).
- **PERF-04, à nuancer.** Les 6 990 ms viennent d'une mesure locale sans compression ; l'accueil en ligne a 0 ms de render-blocking. L'agent 5 le dit lui-même ("à confirmer en ligne"). Fusionner avec PERF-03, gravité mineur jusqu'à mesure en ligne.
- **PERF-09, à nuancer.** `curl.exe -sI https://dontbe.cool/css/main-min.css` : `Cache-Control: max-age=31536000`, `cf-cache-status: REVALIDATED`. `git diff --stat main p7 -- css js` : seul `js/app-min.js` change (1 ligne : seuil ScrollSpy et vitesse des logos) et `css/pages.css` est nouveau. Pour ce déploiement, un visiteur revenu garde au pire l'ancien ScrollSpy. Le risque est réel pour les modifications suivantes de `pages.css`. Important maintenu à titre préventif.

### VERIF-01 (nouveau) : écran de chargement permanent sans JavaScript ou si une image échoue
- Preuve : `index.html:104` `<div id="loader" class="loader">` ; `css/loaders/loader.css:157-166` : `position: fixed`, `z-index: 1000`, masqué seulement par `.loader.loaded`. Cette classe n'est ajoutée que par `hideLoader()`, appelée uniquement dans `imgLoad.on('done', ...)` ; aucun gestionnaire `fail` ou `always`, aucun délai de secours, aucun `<noscript>` pour le loader (le seul `<noscript>` concerne Calendly, ligne 91). Selon la documentation d'imagesLoaded, `done` ne se déclenche que si toutes les images ont chargé sans erreur.
- Test (script `check.cjs`, puppeteer-core + Chrome) : (1) JavaScript désactivé, 1 280 x 800 : `#loader` visible, opacité 1, l'élément au centre de l'écran est `count__percent` (capture `nojs-accueil.png` : "0%" sur fond uni) ; (2) une seule image bloquée (`img/testimonials/Karole.webp`) : `#loader.loaded` absent 8 s après `load` ; (3) témoin sans blocage : `loaded` présent.
- Gravité : bloquant. Sur un réseau mobile instable, un bloqueur ou une image retirée par erreur, l'accueil reste couvert par le compteur. Le texte reste dans le HTML pour les robots, ce qui explique que le JOURNAL P7 ait conclu "HTML statique vérifié".
- Correction proposée : dans `js/app-min.js`, remplacer `on('done', ...)` par `on('always', ...)`, limiter `imagesLoaded` à la zone hero (PERF-01) et ajouter un délai maximal (`setTimeout` de 3 s qui appelle les mêmes fonctions une seule fois). Dans `index.html`, ajouter `<noscript><style>#loader{display:none}.loading__item,.loading__fade{opacity:1}</style></noscript>`. À reporter en cas de mise à jour du thème Blayden. Aucune affirmation à faire valider.

## Doublons (ID de référence proposé en gras)

| # | Sujet | IDs | Référence |
|---|---|---|---|
| D1 | `/cgv` et `/mentions-legales` en 404, CGV accessibles par une fenêtre | A11Y-03, SEO-04, CONV-15 ; lien avec PERF-12 (DOM) et CONT-14 (texte) | **SEO-04** (include partagé, une seule source de texte), y appliquer CONT-14 |
| D2 | Liens morts kowabonga.co, bioandfood.com ; `target="blank"` | CONV-05, CONV-13, SEO-05 | **SEO-05** (+ `target="blank"` de CONV-05) ; gravités divergentes (CONV-13 mineur) : important pour bioandfood (preuve client), mineur pour Kowabonga |
| D3 | Dates de mise à jour | CONT-13, SEO-01 | **SEO-01** |
| D4 | Ordre fiche / introduction / bouton dans l'en-tête des pages internes | A11Y-06, CONV-01 | **A11Y-06** (ordre DOM), + réduction de marge à 1 280 px de CONV-01 |
| D5 | Jaiio prêt-à-porter | CONT-06, note d'A11Y-13 | **CONT-06** |
| D6 | Québec "depuis 2016", Communautique "depuis 2016" | CONT-09, SEO-11 | **CONT-09** (parcours + FAQ ensemble) |
| D7 | Ecologis "générateurs de devis", rencontre en personne | CONT-17, SEO-11 | **CONT-17** |
| D8 | Graphie Echofab, "plusieurs refontes" | CONT-18, SEO-10 | **CONT-18** |
| D9 | Textes marketing de l'accueil | CONT-01, CONT-02, A11Y-14 | **CONT-01** (fenêtres), **CONT-02** (savoir-faire) |
| D10 | Fautes et typographie de l'accueil | CONT-21, A11Y-14 | **CONT-21** |
| D11 | Boutons Swiper en anglais, `#0` | A11Y-11, A11Y-16 | **A11Y-11** |
| D12 | `imagesLoaded`, loader, lazy loading | PERF-01, PERF-02, VERIF-01 | **PERF-01** (une seule modification de `app-min.js`) |
| D13 | CSS bloquant / inutilisé | PERF-03, PERF-04 | **PERF-03** |
| D14 | Script Calendly sur chaque page | CONV-09, "Points sans problème" de PERF | **CONV-09** (voir C2) |
| D15 | Absence de formulaire / CGV citant un formulaire | CONV-11, CONT-14 | traiter CONT-14 dans le texte, CONV-11 reste une décision |
| D16 | Zone géographique visible | SEO-09, CONT-26 | **SEO-09** (une phrase de zone qui reprend la formule de CONT-26) |
| D17 | Bloc Kowabonga de l'accueil | CONT-08 (dates), SEO-05 (lien) | corriger ensemble |
| D18 | Fenêtres projets : accès clavier et liens | A11Y-02, SEO-08 (liens vers les études de cas dans les fenêtres) | compatibles, même passe |
| D19 | Témoignages | A11Y-04 (défilement), CONV-04 (position, absence sur les services) | même chantier |
| D20 | Commentaires "objectif CDI" | CONT-12, décision CLAUDE.md | **CONT-12** |
| D21 | Lisibilité de la phrase de garantie | A11Y-13, CONT-20 (fenêtres incomplètes) | **CONT-20** pour le contenu, A11Y-13 pour le découpage |

## Contradictions et recommandations qui se gênent

- **C1. Animation d'entrée : PERF-01 ("option plus simple : supprimer le loader") contre le rendu voulu.** Avis : ne pas supprimer d'office. La correction minimale (hero seul, `always`, délai de 3 s, `<noscript>`) supprime le blocage, garde l'effet visuel et règle VERIF-01. Ajouter la garde `prefers-reduced-motion` demandée par A11Y-04 sur la même animation. La suppression reste un choix de Guillaume.
- **C2. Calendly chargé partout (CONV-09) contre CTA supplémentaires (CONV-02, CONV-03) et performance.** Les nouveaux CTA n'ajoutent aucun script (même `href`, `onclick` gardé par `if(window.Calendly)`). L'agent 5 mesure Calendly à 7 Kio et 0 ms de blocage : le gain de performance de CONV-09 est négligeable. Le seul argument réel est la requête vers assets.calendly.com sans action de l'internaute (RGPD), non tranché. Avis : priorité basse ; si fait, injecter le script au premier clic et ouvrir la fenêtre ensuite, en gardant le `href`.
- **C3. Formulaire tiers (CONV-11) contre décision "Calendly seul" et performance.** Décision existante (JOURNAL, 2026-12-01 et 2026-12-02). Tally ajoute un script ou une iframe (poids, accessibilité du formulaire, rendu différent, reproche fait à Youform). Avis : garder Calendly + adresse e-mail en texte ; si Guillaume rouvre la décision, un `<form>` HTML posté vers un service sans script est moins coûteux que Tally, mais le lieu d'hébergement des données doit alors être vérifié.
- **C4. Réponses FAQ à la troisième personne (SEO-03) contre style du site.** Tout le site, ENTITE.md et `methode.md:23` parlent en "je". Réécrire les 20 réponses à la troisième personne créerait une page où l'introduction dit "je" et les réponses "il", et alourdirait des réponses courtes (A11Y-13). Avis : variante légère. Nommer l'auteur dans la première phrase de l'introduction des 5 pages de service ("Je suis Guillaume Pelletier, chef de projet web près de Reims (dontbe.cool).") ; nommer l'auteur seulement dans les réponses qui demandent "qui" (Q7) ou "où" (Q4, Q19) ; remplacer "depuis la section contact du site" par "à hi@dontbe.cool". Le JSON-LD `FAQPage` est déjà relié à `Person` par le graphe.
- **C5. Ordre de l'en-tête : CONV-01 (`order` CSS) contre A11Y-06 (ordre DOM).** CONV-01 signale lui-même le risque. Avis : la correction d'A11Y-06 règle les deux.
- **C6. Fenêtres projets en liens (A11Y-02) et liens vers les études de cas (SEO-08).** Compatibles. Vérifier que Magnific Popup bloque bien la navigation au clic avec JavaScript, et que l'ajout du lien "Étude de cas" ne crée pas de lien imbriqué dans le `<a>` de la carte (les liens sont dans la fenêtre, pas dans la carte : à garder ainsi).
- **C7. Remplacement global des apostrophes courbes (CONT-21) contre témoignages verbatim.** `check_jsonld.rb` compare les avis du JSON-LD au texte visible : remplacer dans `index.html` sans régénérer `_data/testimonials.yml` cassera le contrôle. Les CGV sont un texte contractuel : la typographie peut changer, pas le fond. Avis : remplacer dans index.html, puis `_data/testimonials.yml`, puis relancer le script.
- **C8. Témoignages sur les pages de service (CONV-04) contre CONT-11.** Le témoignage de Kaa Couture décrit un audit pour "installer un eshop sur un site vitrine" ; le placer sur la page e-commerce à côté de l'étude de cas renforcerait la contradiction. Régler CONT-11 d'abord.
- **C9. Pages CGV dédiées (SEO-04) et réduction du DOM (PERF-12).** Compatibles si le texte vient d'un include partagé ; retirer les fenêtres de l'accueil seulement si Guillaume l'accepte (les liens de l'accueil ouvrent aujourd'hui une fenêtre).
- **C10. CONV-12 (liens dans le même onglet) et JOURNAL (flèche "↗" + "(site externe)").** Compatibles : la règle "même onglet partout" s'appuie sur la décision des flèches.
- **C11. CONT-07 et CLAUDE.md.** L'agent 1 propose de modifier CLAUDE.md : seul Guillaume peut changer la source de faits.

## Constats contraires à une décision du JOURNAL

| ID | Décision | Source |
|---|---|---|
| SEO-02 | Téléphone conservé dans les données structurées | JOURNAL, "Réponses de Guillaume et fouille du NAS (2026-12-02)" |
| CONV-11 | Calendly seul, pas de formulaire | JOURNAL, "Retour à Calendly seul (2026-12-01)" ; l'agent 3 le reconnaît |
| CONV-06 | Menu "Pages d'abord, Contact à la fin", Contact classé parmi les "sections de l'accueil" | JOURNAL, "Menu : distinction entre sections de l'accueil et pages (2026-12-02)" ; `_includes/menu-items.html:51` `href="/#contact"`. Le constat reste défendable (la page interne a son propre `#contact`), mais il revient sur un choix de Guillaume. |
| CONT-25 (partiel) | Cursor remplacé par Claude Code sur l'accueil à la demande de Guillaume | JOURNAL, "Retours sur l'accueil (2026-12-02)" : la présence de Claude Code est validée ; reste l'ajout à CLAUDE.md |
| PERF-01 (option "supprimer le loader") | Pas de décision, mais rendu de l'accueil = référence de Guillaume (JOURNAL, refonte geo-v2) | voir C1 |

Constats cohérents avec une décision (à ne pas confondre) : SEO-05 et CONV-05 appliquent la décision "domaine gardé en texte, lien retiré" du 2026-12-02 ; CONV-08 respecte "pas de questions de qualification sur Calendly" ; SEO-12 et `llms.txt` sans `/parcours/` respectent la discrétion CDI.

## Sondage des constats mineurs

| Agent | Mineurs | Contrôlés | Résultat |
|---|---|---|---|
| Contenus | 14 | CONT-15, 16, 17, 18, 21, 26, 28 (7) | tous confirmés : marketplace.md:28 ; index.html:2579 "Paris Dauphine, Ecole des Mines" ; faq.yml:125 ; faq.yml "Echofab" (3 occurrences sur 2 lignes) et echofab.md:34 "Deux refontes" ; 84 lignes à apostrophe courbe ; index.html:1934 "Reims, France", 4217 "www.dontbe.cool" ; rendu "(2017 (site vitrine), 2024-2025 (...))" |
| Accessibilité | 12 | A11Y-08, 10, 11, 16, 19 (5) | confirmés : pa11y rejoué (/ : 18 F92 + 2 NoSuchID ; /parcours/ : 3 F92 + 1 F77 ; e-commerce : 1 F92) ; 2 `id="contact"` sur /parcours/ ; `aria-label="light/dark mode"` (index.html:145) ; `maximum-scale=2` (default.html) |
| Conversion | 10 | CONV-06, 07, 09, 12, 13 (5) | confirmés : menu-items.html:51 ; index.html:3584-3586 mailto ; default.html:33-35 Calendly ; 3 liens externes sans `target` sur la page e-commerce ; kowabonga rejoué. CONV-06 : décision existante (voir plus haut) |
| SEO | 8 | SEO-06, 07, 09, 10, 12, 15 (6) | confirmés : pas de `_site/404.html` ; 0 balise `twitter:` ou `og:site_name` dans default.html ; "Grand Est" visible sur 0 page ; jsonld.html:41 `/parcours/` ; llms.txt:12 |
| Performance | 7 | PERF-05, 08, 10 (3) | confirmés : 0 cible `typed-strings` / `my-gallery` dans index.html, "Typed" et "Masonry" présents dans libs.min.js ; 166 `<img>` sur 175 sans `width` ; compression en ligne active (gzip reçu pour plugins-min.css) |

## Commandes utilisées

Depuis le dépôt (lecture seule) :
- Lecture des lignes citées : script PowerShell `Get-Content -Encoding UTF8` sur index.html (54 lignes), methode.md, _data/faq.yml, budget-et-delais.md, _services/*.md, parcours.md, _cas/*.md, _includes/jsonld.html, _config.yml, _includes/site-footer.html, llms.txt, _includes/page-hero.html, _includes/menu-items.html.
- `git grep -n -I -e "projets par an" -e "crise sanitaire" -e "hybride" -e "2019-2021" -e "depuis 2016" -- . ':!docs/geo/prive'`
- `git log -1 --format='%cs %h' -- <fichier>` (12 fichiers) ; `git diff --stat main p7 -- css js` ; `git grep -c 'role="presentation"'` ; `git grep -l testimonials -- _layouts _includes`.
- Comptages par expression régulière : `<main`, `<img`, `loading="lazy"`, `<img` sans `width`, `target="blank"`, `id="contact"`, `<lastmod>`, `dateModified`, commentaires HTML de `_site`, liens `/realisations/` et `/faq/`, `prefers-reduced-motion`, `outline`, `imgLoad.on`, `autoplay`.
- `curl.exe -s -o NUL -w "%{http_code}"` sur `/cgv`, `/mentions-legales` (local et en ligne), bioandfood.com, kowabonga.co (HTTPS et HTTP) ; `curl.exe -sI` sur `https://dontbe.cool/css/main-min.css` et `/css/plugins-min.css` ; `Resolve-DnsName bioandfood.com|kowabonga.co -Server 1.1.1.1`.

Depuis `C:\Users\GUILLA~1\AppData\Local\Temp\claude\c38ff29ddb6d68ec\87ba1f4d-373e-475a-89de-dfc7c98a157d\scratchpad\agent6\` :
- `npx --yes pa11y "http://localhost:4001<chemin>" --reporter json --standard WCAG2AA --timeout 60000` sur `/`, `/parcours/`, `/chef-de-projet-site-ecommerce/`.
- `npx --yes lighthouse@12 http://localhost:4001/ --only-categories=performance,accessibility --form-factor=mobile --output=json --chrome-flags="--headless=new"` : performance 53, accessibilité 100, FCP 13,3 s, LCP 14,6 s, 78 requêtes d'images.
- Relecture des 12 JSON Lighthouse de l'agent 5 (`scratchpad\agent5\*.json`) : scores, FCP, LCP, TBT, requêtes d'images, `unused-css-rules`.
- `node check.cjs` (puppeteer-core du cache npx, Chrome `C:\Program Files\Google\Chrome\Application\chrome.exe`) : accueil sans JavaScript, accueil avec une image bloquée et témoin, chevauchement photo / texte à 375 px, 12 tabulations sur la page e-commerce, position du bouton et de l'introduction à 1 280 et 375 px, déclencheurs des fenêtres projets, nombre de `<main>`. Captures : `nojs-accueil.png`, `accueil-375.png`.
- `minors.ps1` : sondage des constats mineurs.

Non rejoué : le parcours Calendly (CONV-08, réservation réelle exclue), le comparatif des formulaires (pages officielles tierces), la mesure du H1 sur réseau ralenti de PERF-01 (le code et Lighthouse suffisent à confirmer la cause).
