# Audit 5 : performance (2026-12-02, branche p7, commit 3558739)

Agent 5. Lecture seule : aucun fichier du site modifié. Mesures Lighthouse 12.8.2, mobile, préréglage par défaut (throttling simulé), 3 passages par URL, médiane par métrique. JSON conservés hors dépôt dans le dossier temporaire de l'agent (`scratchpad\agent5\*.json`).

## Résumé
1. Le principal problème est l'animation d'entrée de l'accueil : `imagesLoaded` attend toutes les images de la page et force leur téléchargement (78 requêtes d'images sur 81 sources distinctes, malgré `loading="lazy"`). Avec un réseau mobile ralenti, le H1 devient visible à 18,9 s en production et 27,4 s en local, alors que le premier affichage (FCP) est à 2,4 s en production.
2. En production, la compression Brotli/gzip de Cloudflare est active : l'accueil passe de 53 (local, sans compression) à 61 (médiane en ligne), avec un FCP de 3,4 s au lieu de 11,4 s. Les mesures locales surestiment donc les pertes liées au poids des fichiers.
3. `css/plugins-min.css` (870 Ko non compressé, 129 Ko en Brotli) est bloquant sur toutes les pages et inutilisé à 98 % : il embarque Font Awesome (non utilisé), Vegas (non utilisé) et les 6 graisses de Phosphor (3 utilisées).
4. `js/libs.min.js` (604 Ko, 194 Ko en gzip) est inutilisé à 63 % sur l'accueil ; Typed.js et Masonry y sont chargés sans élément cible dans la page.
5. Les pages internes (non encore en ligne) sont légères (13 requêtes, 1,3 Mo non compressé), mais leur affichage dépend des mêmes 3 feuilles de style bloquantes ; le cache navigateur d'un an imposé par Cloudflare sur des fichiers non versionnés est un risque de CSS périmé après déploiement.

## Conditions de mesure et bruit
- Local : `http://localhost:4001` (`ruby -run -e httpd`, aucune compression, aucun en-tête de cache). D'autres agents (pa11y, linkinator) utilisaient le serveur en parallèle. Les 3 passages locaux sont très stables (accueil 45/53/53, e-commerce et FAQ 58/58/58), le bruit semble faible, mais il n'est pas exclu sur le passage accueil n° 2 (score 45, TBT 414 ms contre 172-180 ms).
- En ligne : https://dontbe.cool/ sert une version plus ancienne que p7 (pas de `css/pages.css`, 193 images au lieu de 194). Variabilité forte : scores 74 / 61 / 61 (réseau réel + Cloudflare).
- Pages de service et FAQ absentes en ligne : `curl.exe -sI https://dontbe.cool/chef-de-projet-site-ecommerce/` et `/faq/` renvoient `HTTP/1.1 404 Not Found`.

## Tableau des mesures (médianes de 3 passages, Lighthouse mobile)

| Page | Score | FCP | LCP | CLS | TBT | Speed Index | Poids total | Requêtes | Élément LCP |
|---|---|---|---|---|---|---|---|---|---|
| Accueil (local) | 53 | 11,4 s | 12,9 s | 0,004 | 180 ms | 11,4 s | 5 123 Kio | 96 | `<img src="img/services/hero-01.avif" fetchpriority="high" loading="eager">` |
| /chef-de-projet-site-ecommerce/ (local) | 58 | 7,9 s | 8,3 s | 0,000 | 0 ms | 7,9 s | 1 325 Kio | 13 | `<h1 class="page-hero__title">` |
| /faq/ (local) | 58 | 8,0 s | 8,5 s | 0,001 | 0 ms | 8,0 s | 1 340 Kio | 13 | `<p class="page-lead">` |
| Accueil (en ligne, version de production) | 61 | 3,4 s | 6,4 s | 0,001 | 158 ms | 7,0 s | 3 179 Kio | 94 | `<img src="img/services/hero-01.avif" ...>` |

Passages individuels en ligne : score 74 / 61 / 61 ; FCP 3,0 / 4,0 / 3,4 s ; LCP 3,6 / 6,4 / 7,7 s.

Mesure complémentaire du H1 de l'accueil (script puppeteer-core, Chrome headless, viewport 412 x 823, réseau 150 ms / 1,6 Mbit/s et CPU x4 appliqués réellement, 3 passages, valeurs quasi identiques) :

| | FCP | Événement `load` | H1 visible (opacité 1) | Loader retiré (`#loader.loaded`) |
|---|---|---|---|---|
| Local, ralenti | 10,0 s | 25,4 s | 27,4 s | 28,7 s |
| En ligne, ralenti | 2,4 s | 17,0 s | 18,9 s | 20,2 s |
| Local, sans ralentissement | 0,3 s | 0,5 s | 2,5 s | 3,7 s |
| En ligne, sans ralentissement | 0,4 s | 0,4 s | 2,3 s | 3,6 s |

Le FCP et le LCP de Lighthouse ne reflètent pas ce délai : le compteur du loader et l'image hero sous le loader comptent comme peints, alors que le visiteur ne voit le titre qu'après la fin de `imagesLoaded` plus environ 1,9 s d'animation.

## Tableau récapitulatif

| ID | Constat | Gravité | Effort | Gain estimé (source Lighthouse ou mesure) |
|---|---|---|---|---|
| PERF-01 | Animation d'entrée bloquée par `imagesLoaded` sur toute la page | bloquant | M | H1 visible à 18,9 s en ligne (ralenti) contre FCP 2,4 s ; 2,48 Mo d'images téléchargées d'emblée en ligne |
| PERF-02 | `imagesLoaded` annule le lazy loading | important | M (avec PERF-01) | 78 images sur 81 chargées ; poids images 2 798 Kio local, 2 420 Kio en ligne |
| PERF-03 | `plugins-min.css` bloquant et inutilisé à 98 % | important | M | unused-css-rules : 942-947 Kio / 4,6-5,0 s (local) ; 135 Kio / 350 ms (en ligne) |
| PERF-04 | CSS bloquant sur les pages internes | important | M | render-blocking-insight : 6 990 ms FCP/LCP (local, sans compression) |
| PERF-05 | `libs.min.js` : 63 % inutilisé, Typed.js et Masonry sans usage | mineur | M | unused-javascript : 371 Kio / 1 950 ms (local) ; 119 Kio / 320 ms (en ligne) |
| PERF-06 | Polices d'icônes Phosphor : 3 fichiers, 310 Kio | mineur | L | Pas d'économie chiffrée par Lighthouse ; 310 Kio mesurés |
| PERF-07 | Images surdimensionnées et une capture en JPEG | mineur | S | uses-responsive-images : 344 Kio (local), 155 Kio (en ligne) ; modern-image-formats : 80 Kio |
| PERF-08 | 166 images sur 175 sans `width`/`height`, dont l'image LCP | mineur | S | CLS déjà 0,001-0,005 : gain négligeable |
| PERF-09 | Cache navigateur d'un an sur des fichiers non versionnés | important | S | Pas de gain de vitesse ; évite le CSS/JS périmé chez les visiteurs |
| PERF-10 | Compression absente en local seulement | mineur (info) | aucun | uses-text-compression : 1 556 Kio / 7 720 ms (local) ; 0 en ligne |
| PERF-11 | Google Fonts bloquant en local, réécrit par Cloudflare Fonts en ligne | mineur | S | render-blocking : 787 ms (local) ; 0 ms en ligne |
| PERF-12 | DOM de l'accueil : 2 511 éléments | mineur | L | dom-size : TBT 150 ms |

## Constats

### PERF-01 : l'animation d'entrée attend toutes les images de la page
- Page(s) et preuve : accueil. `js/app-min.js:41` : `const imgLoad=imagesLoaded(content);` avec `content=document.querySelector('body')` ; `js/app-min.js:43` : `imgLoad.on('done',instance=>{hideLoader();pageAppearance()})`. `hideLoader()` retire le loader avec des délais de 1,4 s et 1,8 s puis ajoute `loaded` à 3,2 s ; `pageAppearance()` remet les `.loading__item` du H1 (`index.html:174-181`) à opacité 0 puis les anime. Mesure : H1 visible à 18,9 s en ligne avec réseau ralenti (événement `load` à 17,0 s, FCP 2,4 s) ; 27,4 s en local ; 2,3 s sans ralentissement (délais d'animation seuls). `document.images.length` = 193 en ligne, 194 en local.
- Gravité : bloquant (un visiteur mobile sur réseau lent voit un compteur pendant plus de 15 s avant le titre).
- Effort : M
- Correction proposée : déclencher `hideLoader()` et `pageAppearance()` sur `DOMContentLoaded` ou sur le seul chargement de l'image hero (`imagesLoaded('.main__intro')` au lieu de `body`), avec un délai maximal de sécurité (par exemple `setTimeout` de 1 à 2 s). Option plus simple : supprimer le loader et l'animation d'entrée. Gain estimé : le H1 apparaîtrait environ 1,9 s après la fin du chargement de la zone hero au lieu d'attendre l'événement `load` ; en ligne, l'écart mesuré entre FCP (2,4 s) et H1 visible (18,9 s) est de 16,5 s.
- Effet sur le rendu et l'accessibilité : retirer l'animation change l'effet visuel d'arrivée (choix de Guillaume). Sans animation, le contenu est lisible immédiatement, ce qui est favorable à l'accessibilité ; penser à respecter `prefers-reduced-motion` si l'animation est gardée.
- À faire valider par Guillaume : garder ou supprimer le loader animé avec compteur.

### PERF-02 : `imagesLoaded` annule le lazy loading
- Page(s) et preuve : accueil. `js/libs.min.js:101` (imagesLoaded v5.0.0) : pour chaque image non chargée, `this.proxyImage=new Image ... this.proxyImage.src=this.img.currentSrc||this.img.src`, ce qui télécharge l'image même si elle porte `loading="lazy"`. `index.html` : 173 images sur 175 en `loading="lazy"`. Lighthouse (local-accueil-3) : 78 requêtes d'images pour 81 sources distinctes dans `_site/index.html`, 2 864 748 octets d'images ; en ligne (prod-accueil-2) : 2 478 058 octets d'images sur 3 179 Kio au total. `offscreen-images` est à 1 car les images hors écran sont déjà chargées.
- Gravité : important
- Effort : M (corrigé en même temps que PERF-01)
- Correction proposée : limiter `imagesLoaded` à la zone hero (PERF-01). Garder `imagesLoaded` pour `.my-gallery` seulement si une galerie Masonry existe (aucune dans `index.html`, voir PERF-05). Gain estimé : jusqu'à 2 420 Kio d'images en ligne qui ne seraient plus chargées au premier affichage (seules les images visibles le seraient) ; Lighthouse ne chiffre pas ce gain en temps.

### PERF-03 : `css/plugins-min.css` bloquant et inutilisé à 98 %
- Page(s) et preuve : toutes les pages. `index.html:74`, `_layouts/default.html:29`. unused-css-rules : accueil local 856 330 octets inutilisés sur 870 408 (98,4 %), e-commerce 860 953 sur 870 408 (98,9 %) ; en ligne 126 196 sur 128 213 octets compressés. Composition mesurée dans `css/plugins.css` (non minifié) : Phosphor 6 graisses 548 Ko (lignes 11505-49062), Bootstrap Grid et utilitaires 260 Ko (77-11502), Font Awesome 189 Ko (49065-62645), Swiper 33 Ko, Vegas 20 Ko, PhotoSwipe 18 Ko, Magnific Popup 8 Ko. Aucune classe `fa-` ni `vegas` dans `_site` ; seules les classes `ph` (380), `ph-fill` (85) et `ph-light` (16) sont utilisées.
- Gravité : important
- Effort : M
- Correction proposée : regénérer `plugins-min.css` sans Font Awesome, sans Vegas et sans les graisses Phosphor Bold, Duotone et Thin ; sur les pages internes, ne pas charger Swiper, PhotoSwipe ni Magnific Popup. Option plus poussée : passer le CSS par PurgeCSS. Gain estimé : unused-css-rules 942 Kio / 4 570 ms (accueil local), 947 Kio / 4 950 ms (e-commerce local), 135 Kio / 350 ms (accueil en ligne, compressé).
- Effet sur le rendu : un contrôle visuel des 16 pages est nécessaire (icônes, grille Bootstrap).

### PERF-04 : feuilles de style bloquantes sur les pages internes
- Page(s) et preuve : /chef-de-projet-site-ecommerce/ et /faq/ (et toutes les pages du layout `_layouts/default.html:28-31`). render-blocking-insight (e-commerce local) : 6 990 ms sur FCP et LCP ; détail : plugins-min.css 5 870 ms, main-min.css 2 118 ms, Google Fonts 785 ms, pages.css 618 ms. main-min.css est inutilisé à 91,7 % sur la page e-commerce.
- Gravité : important (à confirmer en ligne : ces mesures sont sans compression)
- Effort : M
- Correction proposée : pour les pages internes, une feuille dédiée réduite (règles de `main-min.css` et de la grille effectivement utilisées, plus `pages.css`) au lieu de `plugins-min.css` + `main-min.css` complets. Gain estimé : jusqu'à 6 990 ms en local sans compression ; le gain réel en ligne sera plus faible (sur l'accueil en ligne, render-blocking est à 0 ms) et doit être remesuré après mise en ligne des pages.

### PERF-05 : `js/libs.min.js` inutilisé à 63 %, bibliothèques sans usage
- Page(s) et preuve : accueil (les pages internes ne chargent pas ce fichier). `index.html:4403`. unused-javascript : 379 613 octets sur 603 987 (62,9 %) en local, 121 928 sur 193 721 compressés en ligne. Contenu de `libs.min.js` : jQuery, Bootstrap (ScrollSpy), GSAP + ScrollTrigger + ScrollToPlugin, Swiper (18 occurrences dans index.html), Magnific Popup (7 `.popup-trigger`), PhotoSwipe (35 occurrences), imagesLoaded, Masonry, Typed.js. Aucun `#typed-strings` ni `.my-gallery` dans `index.html` : Typed.js et Masonry sont chargés sans cible. bootup-time : libs.min.js 2 228 ms de temps total, dont 388 ms de script (local).
- Gravité : mineur (TBT médian 158 ms en ligne)
- Effort : M
- Correction proposée : reconstruire `libs.min.js` sans Typed.js ni Masonry ; retirer l'appel `$('.my-gallery').imagesLoaded()` de `js/app-min.js:46`. Gain estimé : une partie des 119 Kio / 320 ms (en ligne) ; Lighthouse ne détaille pas la part de chaque bibliothèque.

### PERF-06 : polices d'icônes Phosphor
- Page(s) et preuve : toutes les pages. Requêtes Lighthouse (accueil local) : Phosphor.woff2 106 224 octets, Phosphor-Fill.woff2 91 219, Phosphor-Light.woff2 111 924 ; e-commerce : Phosphor.woff2 et Phosphor-Light.woff2. `font-display: swap` présent (`css/plugins.css:11512` et suivantes), audit font-display réussi. Urbanist : un seul fichier woff2 variable (27 841 octets).
- Gravité : mineur
- Effort : L
- Correction proposée : remplacer les icônes Phosphor par des SVG en ligne ou un sous-ensemble de police contenant uniquement les glyphes utilisés. Gain estimé : jusqu'à 310 Kio de polices (mesuré) ; Lighthouse n'attribue pas de gain en temps.

### PERF-07 : images surdimensionnées et une capture en JPEG
- Page(s) et preuve : accueil. uses-responsive-images : 344 Kio (local), 155 Kio (en ligne). Principales : `img/works/portfolio-trade-medical.fr-accueil.jpg` (`index.html:2869`, 1440 x 1500, 185 440 octets, 159 114 inutiles), icônes `img/icons/icon-pmpro.avif` (33 336 octets inutiles), `img/features/calender.avif`, `lab.avif`, `flash.avif` (`index.html:1952-1973`, plus de 95 % inutiles), photos de témoignages `img/testimonials/*.webp`. modern-image-formats : la capture Trade Medical en JPEG, 81 947 octets d'économie en AVIF/WebP. image-delivery-insight : 187 Kio (local), 415 Kio (en ligne).
- Gravité : mineur (images hors écran, sans effet sur le LCP)
- Effort : S
- Correction proposée : convertir la capture Trade Medical en AVIF à la largeur des autres captures, redimensionner les icônes et photos de témoignages à 2 fois leur taille affichée. Gain estimé : 344 Kio (local) / 155 Kio (en ligne) selon uses-responsive-images, dont 80 Kio pour le format de la capture.

### PERF-08 : attributs `width` et `height` manquants
- Page(s) et preuve : `index.html` : 166 balises `<img>` sur 175 sans `width` ni `height` ; dont l'image LCP `index.html:161` (`<img src="img/services/hero-01.avif" alt="Guillaume Pelletier" fetchpriority="high" loading="eager">`). `_layouts/cas.html` : 1 image sur 1 sans dimensions. Autres layouts et includes : aucune image ou dimensions présentes. Audit unsized-images en échec (accueil). CLS mesuré : 0,004 (local) et 0,001 (en ligne), sous le seuil.
- Gravité : mineur
- Effort : S
- Correction proposée : ajouter `width` et `height` aux images, en priorité l'image hero et les icônes. Gain estimé : négligeable sur le CLS mesuré ; bonne pratique. Points positifs : l'image LCP n'est pas en lazy (lcp-lazy-loaded réussi), elle est préchargée (`index.html:66`) avec `fetchpriority="high"` (prioritize-lcp-image réussi).

### PERF-09 : cache navigateur d'un an sur des fichiers non versionnés
- Page(s) et preuve : en-têtes réels (2026-12-02). Via Cloudflare : `css/main-min.css`, `js/libs.min.js`, `img/services/hero-01.avif`, `fonts/Phosphor/Phosphor.woff2` : `Cache-Control: max-age=31536000` ; HTML `/` : `Cache-Control: max-age=600`, `cf-cache-status: DYNAMIC`. À l'origine GitHub Pages (requête directe sur 185.199.108.153, `Server: GitHub.com`) : `css/main-min.css` en `Cache-Control: max-age=600`. C'est donc Cloudflare qui allonge la durée : sa documentation indique qu'il remplace l'en-tête de l'origine quand le max-age de l'origine est inférieur à la valeur Browser Cache TTL (https://developers.cloudflare.com/cache/how-to/edge-browser-cache-ttl/set-browser-ttl/). Les noms de fichiers (`main-min.css`, `libs.min.js`, `pages.css`) ne changent pas d'une version à l'autre.
- Gravité : important (après la mise en ligne de p7, un visiteur déjà venu peut garder l'ancien `main-min.css` ou `plugins-min.css` jusqu'à un an, avec un HTML neuf)
- Effort : S
- Correction proposée : ajouter un paramètre de version aux URL des CSS et JS dans `index.html` et `_layouts/default.html` (par exemple `?v={{ site.time | date: '%s' }}`), ou régler Browser Cache TTL sur "Respect Existing Headers" dans Cloudflare. Gain estimé : aucun en vitesse (cache-insight en ligne : 7 Kio seulement, fichiers Calendly) ; il s'agit d'éviter un affichage cassé.
- Ce qui est maîtrisable : noms et URL des fichiers, réglages Cloudflare (Browser Cache TTL, règles de cache, compression, Cloudflare Fonts). Ce qui ne l'est pas : l'en-tête `Cache-Control: max-age=600` de GitHub Pages (observé à l'origine ; GitHub Pages ne propose pas d'en-têtes personnalisés, point à vérifier dans sa documentation).
- À faire valider par Guillaume : le réglage Browser Cache TTL actuel dans le tableau de bord Cloudflare.

### PERF-10 : compression absente en local seulement
- Page(s) et preuve : uses-text-compression : 1 556 Kio / 7 720 ms (accueil local), 869 Kio / 4 350 ms (e-commerce local) ; 0 en ligne. En ligne : HTML `Content-Encoding: br`, `plugins-min.css` `br`, `main-min.css` et `libs.min.js` `gzip` (Cloudflare et origine GitHub Pages). Poids transférés en ligne : plugins-min.css 129 036 octets (870 340 décompressés), libs.min.js 194 560 (603 840).
- Gravité : mineur (information de méthode)
- Effort : aucun côté site
- Correction proposée : ne pas décider d'un chantier sur les seuls scores locaux ; remesurer les pages internes après leur mise en ligne. Écart mesuré sur l'accueil : score 53 vers 61, FCP 11,4 s vers 3,4 s.

### PERF-11 : Google Fonts bloquant en local, réécrit par Cloudflare en ligne
- Page(s) et preuve : `index.html:45`, `_layouts/default.html:28`. render-blocking (local) : `fonts.googleapis.com/css2?...Urbanist...` 787 ms. En ligne, le HTML contient un `@font-face` en ligne pointant vers `/cf-fonts/v/urbanist/5.2.7/latin/wght/normal.woff2` : Cloudflare Fonts remplace les liens Google Fonts par du CSS en ligne servi depuis la zone Cloudflare (https://developers.cloudflare.com/speed/optimization/content/fonts/). render-blocking-insight en ligne : 0 ms.
- Gravité : mineur
- Effort : S
- Correction proposée : rien d'obligatoire tant que Cloudflare Fonts est actif. Pour ne pas en dépendre : héberger le woff2 Urbanist dans le dépôt avec `@font-face` et `font-display: swap`. Les `preconnect` vers fonts.googleapis.com et fonts.gstatic.com (`index.html:39-42`, `_site/index.html:33-34`) deviennent inutiles en ligne. Gain estimé : 787 ms en local ; 0 ms en ligne.

### PERF-12 : DOM de l'accueil volumineux
- Page(s) et preuve : dom-size : 2 511 éléments (local), 2 416 (en ligne) ; savings TBT 150 ms (local), 100 ms (en ligne). mainthread-work-breakdown : 4,3 s dont Style & Layout 1,3 s (local).
- Gravité : mineur
- Effort : L
- Correction proposée : réduire les doublons de carrousels (logos dupliqués pour Swiper) et les fenêtres CGV et mentions légales intégrées à l'accueil (pages séparées). Gain estimé : jusqu'à 150 ms de TBT selon Lighthouse.

### Points sans problème
- Scripts tiers : Calendly 7 Kio, 0 ms de blocage (third-party-summary) ; `widget.css` chargé en `media="print"` puis basculé.
- Scripts du site en `defer` (`index.html:4403-4405`).
- Image LCP préchargée, non lazy, `fetchpriority="high"`.
- CLS sous 0,01 partout.

## Commandes utilisées
```
# Lighthouse (12 passages, dossier scratchpad\agent5, script run.ps1)
$env:CHROME_PATH = "C:\Program Files\Google\Chrome\Application\chrome.exe"
npx --yes lighthouse@12 <url> --only-categories=performance --output=json --output-path=<nom>-<n>.json --quiet --chrome-flags="--headless=new"
#   <url> : http://localhost:4001/ , http://localhost:4001/chef-de-projet-site-ecommerce/ , http://localhost:4001/faq/ , https://dontbe.cool/
node extract.cjs [fichier.json]          # médianes et détail des audits
node h1.cjs <url> [none]                 # temps avant H1 visible (puppeteer-core du cache npx de Lighthouse)

# En-têtes
curl.exe -sI -H "Accept-Encoding: gzip, br" https://dontbe.cool/ (et /css/main-min.css, /js/libs.min.js, /img/services/hero-01.avif, /fonts/Phosphor/Phosphor.woff2, /css/plugins-min.css)
curl.exe -skI -H "Accept-Encoding: gzip" --resolve dontbe.cool:443:185.199.108.153 https://dontbe.cool/css/main-min.css   # origine GitHub Pages
curl.exe -sI https://dontbe.cool/chef-de-projet-site-ecommerce/ ; curl.exe -sI https://dontbe.cool/faq/   # 404

# Code
Select-String js/app-min.js -Pattern 'imgLoad.on'; Select-String js/libs.min.js -Pattern 'proxyImage'
Comptage des <img> sans width/height/lazy dans index.html, _layouts, _includes (regex PowerShell)
Tailles des sections de css/plugins.css entre les marqueurs "Start"/"End"
```
