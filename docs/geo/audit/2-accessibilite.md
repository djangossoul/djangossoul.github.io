# Audit 2 : lisibilité et accessibilité (2026-12-02)

Branche `p7`, serveur local http://localhost:4001. Lecture seule : aucune modification du site.
Outils : pa11y 10 (WCAG2AA, erreurs seulement), Lighthouse 12.8.2 (accessibilité, mobile), Chrome 1280 px et 375 px piloté par puppeteer (version fournie avec pa11y), scripts de mesure listés en fin de rapport.

## Résumé

1. Lighthouse donne 100 en accessibilité sur les 6 pages testées. Les corrections P7 (contrastes, ordre des titres, noms des boutons Fermer et du menu) sont bien en place.
2. pa11y relève 41 erreurs sur 15 pages. 38 viennent d'une seule cause : les `h6 role="presentation"` ajoutés en P7 contiennent des liens ou des dates (règle F92/ARIA4).
3. Le défaut le plus grave n'est pas détecté par ces outils : le focus clavier est invisible sur les liens et les boutons de tout le site (`a{outline:0}` et `button:focus{outline:none!important}` dans le thème).
4. Sur l'accueil, les 5 fenêtres projets ne s'ouvrent pas au clavier, les liens CGV et Mentions légales mènent à des pages 404 sans JavaScript, les témoignages défilent seuls sans bouton pause, et à 375 px la photo recouvre le texte d'introduction.
5. Le texte des pages internes est court et déclaratif (11 à 16 mots par phrase en moyenne). Les phrases de plus de 25 mots sont surtout des énumérations et la phrase de garantie, répétée sur 3 pages.

## Tableau récapitulatif

| ID | Titre | Gravité | Effort |
|---|---|---|---|
| A11Y-01 | Focus clavier invisible sur les liens et les boutons | bloquant | S |
| A11Y-02 | Fenêtres projets de l'accueil inaccessibles au clavier | important | S |
| A11Y-03 | Liens CGV et Mentions légales : pages 404 sans JavaScript, pas d'accès direct depuis les pages internes | important | M |
| A11Y-04 | Défilement automatique (témoignages, logos) sans pause ni prise en compte de `prefers-reduced-motion` | important | M |
| A11Y-05 | Accueil à 375 px : la photo recouvre le texte d'introduction | important | M |
| A11Y-06 | Pages internes : la réponse directe vient après la fiche Gestion/Coût/Délai (ordre de lecture) | important | S |
| A11Y-07 | Cinq éléments `<main>` sur l'accueil, `<main>` et `<details>` dans un `<p>` | important | S |
| A11Y-08 | `h6 role="presentation"` contenant des liens ou des dates (pa11y F92/ARIA4, 38 erreurs) | mineur | M |
| A11Y-09 | Pied de page à l'intérieur de `<main>`, logo hors repère, pas de lien d'évitement | mineur | S |
| A11Y-10 | Identifiant `contact` en double sur /parcours/ | mineur | S |
| A11Y-11 | Boutons Précédent/Suivant des témoignages : liens `#0` imbriqués dans des boutons Swiper en anglais | mineur | S |
| A11Y-12 | Accueil à 1280 px : aucune phrase d'introduction exposée aux lecteurs d'écran | mineur | S |
| A11Y-13 | Phrases de plus de 25 mots : phrase de garantie répétée, énumérations | mineur | S |
| A11Y-14 | Anciens textes de l'accueil : phrases longues, fautes, puces décoratives dans le texte | mineur | M |
| A11Y-15 | Zones tactiles de moins de 24 px | mineur | S |
| A11Y-16 | Libellés en anglais ou peu explicites ("light/dark mode", "En voir +") | mineur | S |
| A11Y-17 | Nom du lien du logo redondant | mineur | S |
| A11Y-18 | Menu mobile en icônes seules | mineur | M |
| A11Y-19 | `maximum-scale=2` dans la balise viewport | mineur | S |

Total : 1 bloquant, 6 importants, 12 mineurs.

## Scores par page

pa11y : nombre d'erreurs WCAG2AA (avertissements et notices non comptés). Lighthouse : score d'accessibilité mobile, lancé séquentiellement sur 6 pages.

| # | Page | pa11y (erreurs) | Règles pa11y | Lighthouse a11y |
|---|---|---|---|---|
| 1 | / | 20 | 18 F92/ARIA4, 2 G1/G123/G124 NoSuchID | 100 |
| 2 | /chef-de-projet-site-ecommerce/ | 1 | F92/ARIA4 | 100 |
| 3 | /chef-de-projet-marketplace/ | 1 | F92/ARIA4 | - |
| 4 | /chef-de-projet-site-reservation/ | 1 | F92/ARIA4 | - |
| 5 | /chef-de-projet-site-abonnement/ | 1 | F92/ARIA4 | - |
| 6 | /chef-de-projet-generateur-de-devis/ | 1 | F92/ARIA4 | - |
| 7 | /methode/ | 1 | F92/ARIA4 | - |
| 8 | /budget-et-delais/ | 1 | F92/ARIA4 | - |
| 9 | /faq/ | 1 | F92/ARIA4 | 100 |
| 10 | /realisations/ | 0 | - | 100 |
| 11 | /realisations/echofab/ | 2 | F92/ARIA4 | - |
| 12 | /realisations/jaiio/ | 2 | F92/ARIA4 | 100 |
| 13 | /realisations/kaa-couture/ | 2 | F92/ARIA4 | - |
| 14 | /realisations/menuiserie-fenetre/ | 2 | F92/ARIA4 | - |
| 15 | /realisations/myyogaconnect/ | 1 | F92/ARIA4 | - |
| 16 | /parcours/ | 4 | 3 F92/ARIA4, 1 F77 (id en double) | 100 |

Lighthouse, audits contrôlés sur l'accueil : `color-contrast`, `heading-order`, `target-size`, `link-name`, `meta-viewport` réussis.

### Vérification des corrections P7 (JOURNAL.md)
- Contrastes : corrigés. `color-contrast` réussi sur les 6 pages Lighthouse, aucune erreur de contraste pa11y sur les 16 pages.
- Ordre des titres : corrigé. `heading-order` réussi sur les 6 pages. Hiérarchie relevée sur les 16 pages : un seul H1 par page, aucun saut de niveau. Effet de bord : voir A11Y-08.
- Boutons de fermeture des fenêtres : `aria-label="Fermer"` présent (`index.html:329`, `:3648`), constaté à l'ouverture de la fenêtre CGV.
- Liens du menu : `aria-label` présent (`_includes/menu-items.html`).
- Débordement horizontal : aucun sur les 16 pages, à 375 px et à 1280 px (`scrollWidth` égal à la largeur de la fenêtre).
- `lang="fr"` présent sur les 16 pages ; aucune image sans attribut `alt` ; aucun lien vide ; aucun lien "ici" ou "en savoir plus".

### Lisibilité mesurée (texte de `<main>` hors pied de page et fenêtres fermées)

| Page | Phrases | Mots par phrase (moyenne) | Phrases > 25 mots | Plus longue | Paragraphe le plus long (mots) |
|---|---|---|---|---|---|
| / | 105 | 14,9 | 12 (11 %) | 44 | 71 |
| /chef-de-projet-site-ecommerce/ | 67 | 12,7 | 1 (1 %) | 26 | 59 |
| /chef-de-projet-marketplace/ | 63 | 12,9 | 0 | - | 57 |
| /chef-de-projet-site-reservation/ | 71 | 13,5 | 2 (3 %) | 27 | 57 |
| /chef-de-projet-site-abonnement/ | 64 | 12,2 | 2 (3 %) | 31 | 58 |
| /chef-de-projet-generateur-de-devis/ | 65 | 13,5 | 2 (3 %) | 27 | 58 |
| /methode/ | 39 | 11,6 | 3 (8 %) | 31 | 37 |
| /budget-et-delais/ | 41 | 9,5 | 1 (2 %) | 30 | 50 |
| /faq/ | 110 | 13,1 | 3 (3 %) | 35 | 51 |
| /realisations/ | 11 | 10,5 | 0 | - | 45 |
| /realisations/echofab/ | 13 | 11,8 | 1 (8 %) | 27 | 43 |
| /realisations/jaiio/ | 14 | 15,7 | 2 (14 %) | 33 | 45 |
| /realisations/kaa-couture/ | 16 | 14,7 | 1 (6 %) | 27 | 59 |
| /realisations/menuiserie-fenetre/ | 16 | 11,6 | 0 | - | 36 |
| /realisations/myyogaconnect/ | 11 | 14,0 | 1 (9 %) | 28 | 34 |
| /parcours/ | 25 | 15,8 | 5 (20 %) | 32 | 49 |

Méthode : blocs `p`, `li`, `dd`, `td`, `summary` de `<main>`, découpés sur `.`, `?`, `!` suivis d'une majuscule ; mots = jetons contenant une lettre ou un chiffre. Mesure indicative (les titres de listes en gras sont comptés dans la phrase).

Réponse directe sous le H1 : présente sur les 16 pages (`.page-hero__intro` ou `.page-lead`, 2 à 4 phrases courtes). Les problèmes portent sur sa position (A11Y-06) et sur l'accueil (A11Y-05, A11Y-12).

## Constats

### A11Y-01 : focus clavier invisible sur les liens et les boutons
- Page(s) et preuve : toutes les pages. `css/main-min.css` contient `a{text-decoration:none;outline:0;...}` et `button:active,button:focus{outline:none!important}` ; aucune règle `:focus-visible` de remplacement dans `css/pages.css`. Test clavier (puppeteer, touche Tab, 1280 px) : sur l'accueil, les 30 premiers arrêts de tabulation ont `outline-style: none` et `box-shadow: none` (menu, logo, "Discutons en visio !", liens de la grille, e-mail, adresse), seuls les `<summary>` ont `outline: auto`. Sur /chef-de-projet-site-ecommerce/, la capture d'un élément avant et après le focus clavier est identique au pixel près pour : lien du menu "Méthode", lien "budget et délais" du texte, lien "Kaa Couture, étude de cas détaillée", lien `.socials-lines__link` de "À lire aussi".
- Gravité : bloquant (WCAG 2.4.7, niveau AA : un utilisateur au clavier ne sait pas où il se trouve).
- Effort : S
- Correction proposée : dans `css/pages.css`, ajouter :
  `a:focus-visible, button:focus-visible, summary:focus-visible, [tabindex]:focus-visible { outline: 3px solid currentColor !important; outline-offset: 3px; }`
  Le `!important` est nécessaire pour passer devant `button:focus{outline:none!important}` du thème. Vérifier ensuite au clavier les boutons ronds (`.btn-circle-text`, `.btn-circle-icon`) et la barre de menu mobile, en clair et en sombre.
- Affirmations à faire valider par Guillaume : aucune (pas de texte).

### A11Y-02 : fenêtres projets de l'accueil inaccessibles au clavier
- Page(s) et preuve : `/`. `index.html:265`, `:273`, `:281`, `:289`, `:297` : `<div data-mfp-src="#portfolio-popup-N" class="portfolio-stack__inner ... popup-trigger">`. Mesure : les 5 déclencheurs sont des `DIV`, `tabIndex = -1`, sans `role`. Test : en forçant le focus sur le déclencheur Ecommerce puis Entrée, la fenêtre ne s'ouvre pas (`.mfp-wrap` absent). Le contenu des fenêtres (fonctionnalités, garanties) n'est donc accessible qu'à la souris ou au toucher. La grille sous les cartes (`index.html:313`) donne accès aux pages de service, ce qui limite l'impact.
- Gravité : important (WCAG 2.1.1, niveau A).
- Effort : S
- Correction proposée : remplacer chaque `div.popup-trigger` par un lien vers la page de service, en gardant l'ouverture de la fenêtre : `<a href="/chef-de-projet-site-ecommerce/" data-mfp-src="#portfolio-popup-1" class="portfolio-stack__inner portfolio-item-1 popup-trigger">`. Le lien est focalisable, Entrée déclenche le clic (comme pour le lien CGV, voir test A11Y-03), et sans JavaScript il mène à la page dédiée. Vérifier que le style `.portfolio-stack__inner` ne dépend pas de la balise `div`.
- Affirmations à faire valider par Guillaume : aucune.

### A11Y-03 : liens CGV et Mentions légales, pages 404 sans JavaScript et accès indirect depuis les pages internes
- Page(s) et preuve : `/` : `index.html:3628` `<a data-mfp-src="#portfolio-popup-10" ... href="/cgv">CGV</a>` et `:3630` `href="/mentions-legales"`. `GET http://localhost:4001/cgv` : 404 ; `GET /mentions-legales` : 404 (constaté avec Chrome). Le lien ouvert dans un nouvel onglet, sans JavaScript, ou par un robot mène donc à une erreur. Pages internes : `_includes/site-footer.html:77` `<a href="/#contact">CGV et mentions légales</a>` mène à la section Contact de l'accueil, où il faut trouver et activer un second lien.
  Comportement clavier de la fenêtre CGV (test puppeteer) : Entrée l'ouvre, le focus passe dans la fenêtre et y reste (alternance bouton Fermer / conteneur), Échap la ferme et le focus revient sur le lien CGV. Mais la fenêtre n'a ni `role="dialog"`, ni `aria-modal`, ni nom : le focus arrive sur `div.mfp-wrap` sans nom accessible, et le titre "Conditions Générales de Vente" est un H3.
- Gravité : important (information légale non joignable sans JavaScript ; WCAG 4.1.2 pour la fenêtre).
- Effort : M
- Correction proposée : (1) créer deux pages `cgv.md` (`permalink: /cgv/`) et `mentions-legales.md` (`permalink: /mentions-legales/`) avec `layout: page`, reprenant le contenu des fenêtres `#portfolio-popup-10` et `#portfolio-popup-12`, puis faire pointer `index.html:3628`, `:3630` et `_includes/site-footer.html:77` vers ces pages (deux liens séparés). Les fenêtres peuvent rester sur l'accueil. (2) À défaut, dans l'initialisation Magnific Popup de `js/app-min.js`, ajouter un rappel `open` qui pose `role="dialog"`, `aria-modal="true"` et `aria-labelledby` (id du titre de la fenêtre) sur `.mfp-content > .popup`.
- Affirmations à faire valider par Guillaume : le contenu des CGV et mentions légales est repris tel quel, à relire par Guillaume s'il est déplacé.

### A11Y-04 : défilement automatique des témoignages et des logos, sans pause
- Page(s) et preuve : `/`. `js/app-min.js` : `new Swiper('.swiper-testimonials',{slidesPerView:1,...,autoplay:!0,speed:1000,loop:!0,...})` (autoplay sans `delay`, donc délai par défaut de Swiper, sans `pauseOnMouseEnter`) ; défilement continu des logos clients par GSAP (`marquee(marqueeObject.el,32,...)`). Aucun bouton pause dans `index.html`. `prefers-reduced-motion` : 0 occurrence dans `css/main-min.css`, `css/pages.css` et `js/app-min.js` (2 dans `css/plugins-min.css`, styles Bootstrap). Le témoignage le plus long de l'accueil contient une phrase de 44 mots : il change avant d'être lu.
- Gravité : important (WCAG 2.2.2, niveau A : contenu en mouvement de plus de 5 secondes sans moyen de le mettre en pause).
- Effort : M
- Correction proposée : dans `js/app-min.js`, remplacer `autoplay:!0` par `autoplay: matchMedia('(prefers-reduced-motion: reduce)').matches ? false : {delay: 8000, pauseOnMouseEnter: true, disableOnInteraction: true}` et ajouter un bouton "Mettre en pause" (`<button type="button">`) qui appelle `swiper.autoplay.stop()` ; même garde `prefers-reduced-motion` autour de l'animation des logos. Plus simple : désactiver l'autoplay, les boutons Précédent/Suivant suffisent. Vérifier le nom des options sur la documentation officielle de Swiper (https://swiperjs.com/swiper-api#autoplay) avant modification. À reporter en cas de mise à jour du thème.
- Affirmations à faire valider par Guillaume : libellé du bouton pause.

### A11Y-05 : accueil à 375 px, la photo recouvre le texte d'introduction
- Page(s) et preuve : `/` à 375 x 812 px. Capture `shot-accueil-375.png` (dossier de travail, voir commandes) : la tête de la photo masque une partie de "en visio partout" et de "francophonie". Mesure : paragraphe `.headline__datamobile p` (`index.html:193`) en x 20-355, y 468-594 ; image `.intro-bg-03__01 img` (`index.html:161`) en x 56-415, y 314-754. Les deux rectangles se chevauchent sur toute la hauteur du paragraphe.
- Gravité : important (c'est la phrase de positionnement, première lecture sur mobile).
- Effort : M
- Correction proposée : dans `css/pages.css`, sous `@media (max-width: 767.98px)`, au choix : placer le texte au-dessus de l'image (`.headline__datamobile { position: relative; z-index: 2; }` avec un fond de la couleur de page sous le paragraphe, `#FFFAF0` en clair et `#141414` en sombre d'après les `theme-color` de `index.html`) ou réduire et descendre l'image (`.intro-bg-03__01 img { max-height: 40vh; object-position: bottom; }`). Contrôler la capture à 375 px et 414 px en clair et en sombre.
- Affirmations à faire valider par Guillaume : aucune.

### A11Y-06 : la réponse directe vient après la fiche Gestion/Coût/Délai
- Page(s) et preuve : pages de service et pages internes qui utilisent la variante par défaut de `_includes/page-hero.html` (lignes 41-45) : la colonne `about-info` (fiche) est écrite avant la colonne `about-descr` (introduction). Ordre lu par un lecteur d'écran sur /chef-de-projet-site-ecommerce/ : H1, puis "Gestion Simple Coût Moyen Délai Court Mise à jour 01/12/2026", puis l'introduction. À 375 px, l'introduction est sous la ligne de flottaison : la capture `shot-chef-de-projet-site-ecommerce-375.png` montre le H1, les 4 éléments de la fiche et la barre de menu, sans aucune phrase d'introduction.
- Gravité : important (lecture et extraction de la réponse directe ; WCAG 1.3.2 non enfreint au sens strict, l'ordre restant logique).
- Effort : S
- Correction proposée : dans `_includes/page-hero.html`, variante par défaut, écrire `about-descr` avant `about-info` et rétablir la position visuelle sur grand écran avec les classes Bootstrap : `<div class="col-12 col-md-4 grid-item about-info pre-title order-md-first">`. Sur mobile, la fiche passe alors sous l'introduction.
- Affirmations à faire valider par Guillaume : aucune (ordre seulement).

### A11Y-07 : cinq éléments `<main>` sur l'accueil
- Page(s) et preuve : `/`. Mesure : `document.querySelectorAll('main').length = 5`. `index.html:150` (`<main id="page-content">`) et 4 `<main>` imbriqués dans les `<details>` des cartes savoir-faire : `index.html:2378`, `:2411`, `:2445`, `:2477`. Ces `<details>` sont eux-mêmes dans un `<p class="cards__text">` (`index.html:2373`, `:2405`, `:2440`, `:2472`), avec un `<div class="clear">` : HTML invalide (le navigateur ferme le `<p>` avant le `<div>`).
- Gravité : important (un seul repère `main` est attendu ; les lecteurs d'écran annoncent plusieurs zones principales quand les détails sont ouverts).
- Effort : S
- Correction proposée : remplacer les 4 `<main>` / `</main>` internes par `<div>` / `</div>`, et les 4 `<p class="cards__text type-basic-160lh animate-in-up">` qui contiennent les `<details>` par des `<div class="...">` de mêmes classes.
- Affirmations à faire valider par Guillaume : aucune.

### A11Y-08 : `h6 role="presentation"` contenant des liens ou des dates
- Page(s) et preuve : 15 pages sur 16, 38 erreurs pa11y `WCAG2AA.Principle1.Guideline1_3.1_3_1.F92,ARIA4` : "This element's role is "presentation" but contains child elements with semantic meaning." Sources : `_layouts/service.html:13-16`, `_layouts/page.html:11` et `:14`, `_layouts/cas.html:13-19` (`<h6 role="presentation"><span class="about-info__label">...</span><a>` ou `<time>`), et `index.html` (légendes des cartes d'outils et du parcours, `h6.tools-cards__caption`). Effet de bord de la correction "Ordre des titres" de P7. Le lien reste annoncé ; l'impact réel est faible, mais l'erreur se répète sur tout le site.
- Gravité : mineur
- Effort : M
- Correction proposée : remplacer `<h6 role="presentation">` par `<p class="about-info__value">` dans les 3 layouts et par `<p class="tools-cards__caption ...">` dans `index.html`, puis reproduire dans `css/pages.css` la mise en forme que le thème applique à `h6` (taille, graisse, interligne, marge, relevés dans `css/main-min.css`). Contrôler la capture avant/après.
- Affirmations à faire valider par Guillaume : aucune.

### A11Y-09 : pied de page dans `<main>`, logo hors repère, pas de lien d'évitement
- Page(s) et preuve : toutes les pages. `_layouts/default.html:62-65` : `{% include site-footer.html %}` est dans `<main id="page-content">` ; `index.html:3575` : `<footer>` dans `<main>` (ouvert ligne 150, fermé ligne 4323). Mesure : `main footer` présent sur les 16 pages, l'arbre d'accessibilité de Chrome ne contient aucun repère `contentinfo`. `div.logo` (`_layouts/default.html:55`, `index.html:131`) est hors de tout repère. Aucun lien "Aller au contenu" (`skipLink: false` sur les 16 pages). Les repères `nav` et `main` existent, ce qui satisfait le minimum de WCAG 2.4.1.
- Gravité : mineur
- Effort : S
- Correction proposée : dans `_layouts/default.html`, sortir l'include après `</main>` et, dans `_includes/site-footer.html`, remplacer `<section id="contact" ...>` par `<footer id="contact" ...>` (et le `<footer class="footer site-footer-home">` interne par un `<div>`). Mettre `div.logo` dans `<header>`. Ajouter en tête de `<body>` : `<a class="visually-hidden-focusable" href="#page-content">Aller au contenu</a>` (classe déjà présente dans `css/plugins-min.css`). Même chose dans `index.html`.
- Affirmations à faire valider par Guillaume : libellé "Aller au contenu".

### A11Y-10 : identifiant `contact` en double sur /parcours/
- Page(s) et preuve : `/parcours/`. pa11y `WCAG2AA.Principle4.Guideline4_1.4_1_1.F77` : "Duplicate id attribute value "contact" found on the web page." Sources : `parcours.md:68` `## Me contacter {#contact}` et `_includes/site-footer.html:6` `<section id="contact" ...>`.
- Gravité : mineur (l'ancre `#contact` mène au premier des deux).
- Effort : S
- Correction proposée : `parcours.md:68` : `## Me contacter {#me-contacter}`.
- Affirmations à faire valider par Guillaume : aucune.

### A11Y-11 : boutons Précédent/Suivant des témoignages
- Page(s) et preuve : `/`. `index.html:3362-3373` : `<div class="swiper-button-prev ...">` contient `<a class="btn btn-line ..." href="#0" aria-label="Précédent">`. pa11y `WCAG2AA.Principle2.Guideline2_4.2_4_1.G1,G123,G124.NoSuchID` : "This link points to a named anchor "0" within the document, but no anchor exists with that name." (2 erreurs). Mesure : le `div.swiper-button-prev` est lui aussi focalisable, avec le nom "Previous slide" (et "Next slide"), ajouté par Swiper : deux arrêts de tabulation imbriqués par bouton, dont un en anglais.
- Gravité : mineur
- Effort : S
- Correction proposée : remplacer les `<a href="#0">` par des `<span>` (le clic est géré par Swiper sur le `div`), et passer à Swiper des messages en français : `a11y:{prevSlideMessage:'Témoignage précédent', nextSlideMessage:'Témoignage suivant'}` dans `js/app-min.js` (option à vérifier sur https://swiperjs.com/swiper-api#accessibility-a11y).
- Affirmations à faire valider par Guillaume : aucune.

### A11Y-12 : accueil à 1280 px, aucune phrase d'introduction exposée aux lecteurs d'écran
- Page(s) et preuve : `/` à 1280 px. `.headline__datamobile` (`index.html:192-198`) a `display: none` ; la phrase visible vient du pseudo-élément `data-text` de `<em class="title__aside" aria-hidden="true">` (`index.html:178`). Un lecteur d'écran sur ordinateur entend le H1 puis passe à la section suivante. La phrase "Basé près de Reims, je travaille en visio partout en France et en francophonie." n'est d'ailleurs pas dans `data-text`. Le texte reste présent dans le HTML pour les moteurs.
- Gravité : mineur
- Effort : S
- Correction proposée : dans `css/pages.css`, à partir du point de rupture où `.headline__datamobile` est masqué, remplacer le masquage par le masquage visuel : `.headline__datamobile { display: block !important; position: absolute; width: 1px; height: 1px; overflow: hidden; clip: rect(0 0 0 0); white-space: nowrap; }` (en excluant le bouton, déjà présent dans le H1).
- Affirmations à faire valider par Guillaume : aucune.

### A11Y-13 : phrases de plus de 25 mots
- Page(s) et preuve : voir le tableau "Lisibilité mesurée". Exemples :
  - phrase de garantie, 30 à 35 mots, répétée : `methode.md:59` (31 mots), `budget-et-delais.md:83` (30 mots), `_data/faq.yml:141` (35 mots, affichée sur /faq/) ;
  - `_cas/jaiio.md:27` (33 mots) : "Faire passer un site e-commerce de seconde main à un modèle de marketplace, alors que le site était en croissance : les données devaient être conservées et les bugs corrigés dans des délais serrés." ;
  - `_services/abonnement.md:68` (31 mots, "À prévoir : certains modules complémentaires...") ;
  - /parcours/ : 5 phrases sur 25 dépassent 25 mots (`parcours.md:41`, `:46`, `:47`), toutes des énumérations de missions.
- Gravité : mineur (moyenne de 9,5 à 15,8 mots par phrase selon la page).
- Effort : S
- Correction proposée : découper en phrases d'une idée. Garantie, même faits : "Je corrige gratuitement les bugs après la mise en ligne. Pour un site complet, en lancement ou en refonte, la correction dure 1 mois. Pour une nouvelle fonctionnalité, elle dure 1 semaine." Jaiio : "Le site de seconde main devait devenir une marketplace. Il était en croissance. Les données devaient être conservées et les bugs corrigés dans des délais serrés." Abonnement : "À prévoir : certains modules complémentaires sont payants. L'extension se télécharge sur le site de l'éditeur. Elle n'est plus disponible sur wordpress.org depuis octobre 2024, à la demande de l'éditeur." /parcours/ : passer les énumérations en sous-listes.
- Affirmations à faire valider par Guillaume : les reformulations ci-dessus (faits inchangés). À noter, hors périmètre lisibilité : Jaiio est décrit comme "marketplace de prêt-à-porter" dans `methode.md:68` et `parcours.md:46`, et comme "marketplace de mode de seconde main" dans `_cas/jaiio.md:3-4` ; harmoniser.

### A11Y-14 : anciens textes de l'accueil (cartes savoir-faire, fenêtres projets)
- Page(s) et preuve : `/`. 12 phrases sur 105 dépassent 25 mots. `index.html:2440` (34 mots) : "A travers les fonctionnalités techniques que je propose, je m'efforçe de proposer une offre d'outils de vente à la hauteur de l'état de l'art actuel et de les rendre accessible à tous mes clients." (fautes : "m'efforçe" pour "m'efforce", "accessible" pour "accessibles", "A" sans accent ; répétition "propose / proposer"). Listes des cartes : chaque puce commence par le caractère "✺" écrit dans le texte (`index.html:2380-2388`), lu avec le texte par les outils d'extraction, et à vérifier avec un lecteur d'écran. Ces textes sont antérieurs au chantier (déjà signalé dans JOURNAL P7, "Défilement des fenêtres projets").
- Gravité : mineur
- Effort : M
- Correction proposée : corriger les fautes ; remplacer "✺ " dans le texte par une puce CSS (`.cards__card details li::before { content: "✺"; }` avec `content: "✺" / ""` pour qu'elle ne soit pas lue) ; découper les phrases de plus de 25 mots au moment de la reprise des formulations marketing.
- Affirmations à faire valider par Guillaume : toute reformulation de ces textes (ils contiennent des promesses non vérifiées comme "résultats mesurables", à revoir avec les règles de rédaction).

### A11Y-15 : zones tactiles de moins de 24 px
- Page(s) et preuve : mesure à 375 px. `/` : bouton `#color-switcher` 18 x 18 px (`index.html:145`) ; liens Précédent/Suivant 23 x 23 px ; liens de la grille des types de projets 17 px de haut (`_includes/project-grid.html:19`, aussi sur /budget-et-delais/). /realisations/ : liens de la liste des types 19 px de haut. Fil d'Ariane ("Accueil", "Projets") : 22 px de haut sur toutes les pages internes. Lighthouse `target-size` réussit : l'espacement autour de ces cibles satisfait l'exception de WCAG 2.5.8. Elles restent sous la cible de 44 px recommandée.
- Gravité : mineur
- Effort : S
- Correction proposée : `css/pages.css` : `.color-switcher { min-width: 44px; min-height: 44px; }` (ou une zone cliquable élargie par `::before`) ; `.project-grid th a, .breadcrumb a { display: inline-block; padding-block: 0.6rem; }`.
- Affirmations à faire valider par Guillaume : aucune.

### A11Y-16 : libellés en anglais ou peu explicites
- Page(s) et preuve : `/`. `index.html:145` `aria-label="light/dark mode"` (page en `lang="fr"`) ; boutons Swiper "Previous slide" / "Next slide" (A11Y-11) ; 4 `<summary>En voir +</summary>` identiques (`index.html:2377`, `:2410`, ...) et lien "En voir +" vers `#portfolio` (`index.html:211`).
- Gravité : mineur (WCAG 3.1.2 pour l'anglais ; le contexte de la carte rend "En voir +" compréhensible).
- Effort : S
- Correction proposée : `aria-label="Mode sombre"` (le `role="switch"` et `aria-checked` donnent l'état) ; `<summary>En voir + <span class="visually-hidden">sur la gestion de projet</span></summary>` (une précision par carte) ; lien d'accroche : "Voir les projets".
- Affirmations à faire valider par Guillaume : libellés proposés.

### A11Y-17 : nom du lien du logo redondant
- Page(s) et preuve : `_layouts/default.html:57` `alt="Logo dontbe.cool"` suivi de `<span class="logo-text">dontbe.cool*</span>` : nom du lien "Logo dontbe.cool dontbe.cool*". `index.html:134` : `alt="Logo dontbe.cool - Guillaume Pelletier Freelance Web"` + "dontbe.cool*".
- Gravité : mineur
- Effort : S
- Correction proposée : `alt=""` sur l'image du logo dans les deux fichiers, et `aria-label="dontbe.cool, accueil"` sur le lien.
- Affirmations à faire valider par Guillaume : aucune.

### A11Y-18 : menu mobile en icônes seules
- Page(s) et preuve : toutes les pages à 375 px (captures `shot-*-375.png`) : barre de 8 icônes (maison, grille, chemin, pièces, mallette, point d'interrogation, personne, enveloppe) sans texte visible. Les noms accessibles existent (`aria-label`, `_includes/menu-items.html`), mais le sens de "chemin" (Méthode) ou "pièces" (Budget) n'est pas évident à la vue.
- Gravité : mineur
- Effort : M
- Correction proposée : afficher sous chaque icône un libellé court de 10-11 px (`.menu__caption` visible sous 768 px), ou à défaut ajouter ces libellés dans une ligne de liens texte en tête des pages internes. À tester : la barre fait 338 px sur 375 px.
- Affirmations à faire valider par Guillaume : choix de présentation.

### A11Y-19 : `maximum-scale=2` dans la balise viewport
- Page(s) et preuve : `_layouts/default.html:10` et `index.html:30` : `<meta name="viewport" content="width=device-width, initial-scale=1, maximum-scale=2">`. Le zoom au pincement est limité à 200 %. Lighthouse `meta-viewport` réussit (seuil atteint), mais certains utilisateurs malvoyants zooment au-delà.
- Gravité : mineur
- Effort : S
- Correction proposée : `content="width=device-width, initial-scale=1"` dans les deux fichiers.
- Affirmations à faire valider par Guillaume : aucune.

## Commandes utilisées

Dossier de travail (hors dépôt) : `C:\Users\GUILLA~1\AppData\Local\Temp\claude\c38ff29ddb6d68ec\87ba1f4d-373e-475a-89de-dfc7c98a157d\scratchpad\agent2\` (résultats JSON, captures, scripts).

```powershell
# pa11y, 16 pages, une par une
npx --yes pa11y "http://localhost:4001<chemin>" --reporter json --standard WCAG2AA --timeout 60000 > pa11y-N.json

# Lighthouse accessibilité, séquentiel : accueil, e-commerce, faq, jaiio, parcours, realisations
npx --yes lighthouse@12 "http://localhost:4001<chemin>" --only-categories=accessibility --form-factor=mobile --output=json --output-path=lh-<page>.json --chrome-flags="--headless=new" --quiet

# Mesures DOM à 375 px et 1280 px (débordement, titres, repères, liens, alt, zones tactiles, tailles de police, texte) + captures
node audit.mjs      # puppeteer 25 (cache npx de pa11y), Chrome C:\Program Files\Google\Chrome\Application\chrome.exe
# Clavier : tabulation, déclencheurs de fenêtres, ouverture/fermeture CGV, /cgv et /mentions-legales
node kbd.mjs
# Focus visible : capture avant/après focus clavier sur 6 éléments
node focus.mjs
# Arbre d'accessibilité et chevauchement photo/texte de l'accueil
node ax.mjs
# Longueur des phrases et paragraphes
node sent.mjs
```

Recherches dans les sources : `git grep -n 'role="presentation"'`, recherche de `outline`, `:focus`, `prefers-reduced-motion`, `autoplay` dans `css/*.css` et `js/app-min.js`.

Limite : le test de focus par capture n'a pas détecté l'anneau `outline: auto` des `<summary>` (Chrome sans interface peut ne pas le dessiner) ; le constat A11Y-01 repose d'abord sur les styles calculés (`outline-style: none`, `box-shadow: none`) et sur les règles CSS citées.
