# Audit 3 : conversion (2026-12-02)

Branche `p7`, serveur local http://localhost:4001. Lecture seule : aucun fichier du site modifié.
Mesures de position faites dans le navigateur intégré (émulation 375 x 812 et iframe 1280 x 800), captures Chrome sans interface dans le dossier temporaire de l'agent. Les captures Chrome sans interface à 375 px coupent le H1 : c'est un artefact de la taille minimale de fenêtre de Chrome sans interface, pas un défaut du site (la mesure dans le navigateur donne `scrollWidth` 375 px, aucun débordement).

## Résumé

1. Sur les 5 pages de service, le bouton "Discutons en visio !" est sous le premier écran, à 375 px (1 153 à 1 310 px du haut) comme à 1 280 px (785 à 945 px) ; à 375 px, même l'introduction (qui, pour qui) est sous l'écran, derrière la barre de menu.
2. Entre le bouton du haut et le pied de page, aucune incitation : environ 8 000 px de défilement sur mobile ; les études de cas n'ont aucun bouton hors pied de page.
3. Aucun témoignage sur les pages de service ; sur l'accueil, ils arrivent à 13 960 px (mobile), après le dernier bouton Calendly. Un témoignage (bioandfood.com) pointe vers un domaine qui ne résout plus.
4. La prise de rendez-vous fonctionne sans JavaScript (lien `href` vers Calendly). Calendly qualifie déjà (adresse du site, champ libre sur le type de projet) mais impose le téléphone et affiche son propre bandeau cookies avant le calendrier : 5 clics et 3 champs obligatoires jusqu'à la confirmation.
5. Le pied de page "Discutons de votre projet !" ouvre un e-mail sur l'accueil et Calendly sur les autres pages ; le lien de menu "Contact" des pages internes renvoie vers l'accueil au lieu du bloc contact de la page.

## Tableau récapitulatif

| ID | Constat | Gravité | Effort |
|---|---|---|---|
| CONV-01 | Bouton d'appel sous le premier écran sur les 5 pages de service | important | M |
| CONV-02 | Aucun appel à l'action au milieu des pages de service | important | S |
| CONV-03 | Études de cas sans appel à l'action hors pied de page | important | S |
| CONV-04 | Aucun témoignage sur les pages de service, témoignages de l'accueil loin des boutons | important | M |
| CONV-05 | Lien mort dans un témoignage : bioandfood.com | important | S |
| CONV-06 | Lien "Contact" du menu des pages internes renvoie vers l'accueil | mineur | S |
| CONV-07 | "Discutons de votre projet !" : e-mail sur l'accueil, Calendly ailleurs | mineur | S |
| CONV-08 | Calendly : téléphone obligatoire et bandeau cookies avant le calendrier | mineur | S |
| CONV-09 | Script Calendly chargé sur chaque page avant tout clic | mineur | M |
| CONV-10 | Durée et objet du premier échange absents près du bouton | mineur | S |
| CONV-11 | Pas de formulaire de contact sur le site (décision à réexaminer) | mineur | M |
| CONV-12 | Liens vers les sites clients : même onglet sur les pages de service, nouvel onglet ailleurs | mineur | S |
| CONV-13 | Lien mort dans le parcours : kowabonga.co | mineur | S |
| CONV-14 | Barre de menu mobile visible par-dessus la fenêtre Calendly | mineur | S |
| CONV-15 | CGV accessibles seulement par une fenêtre de l'accueil | mineur | M |

## Page / CTA présents / clics jusqu'au contact

Positions en pixels depuis le haut de la page (375 x 812 / 1 280 x 800). "Calendly" = fenêtre de rendez-vous ; "mailto" = lien e-mail. Premier écran = 812 px (mobile) ou 800 px (ordinateur).

| Page | CTA haut (bouton "Discutons en visio !") | CTA milieu | CTA bas (pied de page) | Dans le 1er écran ? | Clics jusqu'au contact |
|---|---|---|---|---|---|
| Accueil | 655 / 517 + 5 boutons dans les fenêtres projets | bouton À propos 6 479 / 6 532 | mailto "Discutons par mail" 15 825 / 14 334, lien e-mail | oui / oui | 1 clic (Calendly ou mailto) |
| E-commerce | 1 217 / 865 | aucun | Calendly (bouton rond) 9 528 / 6 736, mailto, "Rendez-vous en visio" | non / non | 1 clic après défilement |
| Marketplace | 1 185 / 785 | aucun | 9 199 / 6 538 | non / bord inférieur | 1 clic après défilement |
| Réservation | 1 153 / 833 | aucun | 10 000 / 7 180 | non / non | 1 clic après défilement |
| Abonnement | 1 310 / 945 | aucun | 9 157 / 6 569 | non / non | 1 clic après défilement |
| Générateur de devis | 1 200 / 865 | aucun | 9 604 / 7 194 | non / non | 1 clic après défilement |
| Méthode | 838 / 769 | aucun | 6 711 / 5 134 | non / oui (bord) | 1 clic |
| Budget et délais | 870 / 689 | aucun | 6 317 / 5 277 | non / oui | 1 clic |
| FAQ | 760 / 689 | aucun | 7 518 / 5 864 | oui (bord, sous la barre de menu) / oui | 1 clic |
| Réalisations | 647 / 610 | aucun | 3 728 / 3 310 | oui / oui | 1 clic |
| Études de cas (Kaa Couture, Jaiio mesurées ; mise en page commune aux 5) | aucun | aucun | 5 173 / 4 032 (Kaa), 4 486 / 3 531 (Jaiio) | non / non | 1 clic après tout le défilement |
| Parcours (recruteurs) | mailto dans la fiche 654 / 749 | mailto 5 302 / 3 877 | 6 355 / 4 749 | oui / oui | 1 clic (mailto) |

Après le clic sur un bouton Calendly (testé sur la page e-commerce à 375 px, sans réserver) : bandeau cookies de Calendly (1 clic à la première visite), jour (1), horaire (1), "Suivant" (1), champs obligatoires Nom, E-mail, TELEPHONE, puis "Confirmer l'événement" (1). Total : 5 clics (+1 à la première visite) et 3 champs.

Sans JavaScript : tous les boutons Calendly ont `href="https://calendly.com/dontbecool/avant-vente"` et `target="_blank"` ; ils ouvrent la page Calendly dans un nouvel onglet. Sur l'accueil, le `onclick` appelle `Calendly.initPopupWidget` sans garde (`index.html:183`) ; si le script est bloqué, l'erreur annule le `return false` et le lien s'ouvre quand même. Pas de constat.

## Comparatif de 3 formulaires statiques (sources officielles consultées le 2026-12-02)

| Critère | Formspree | Basin | Tally |
|---|---|---|---|
| Offre gratuite | 50 envois par mois, formulaires illimités, archive 30 jours, pas d'export (https://formspree.io/plans) | 1 formulaire, 50 envois par mois, conservation 30 jours (https://usebasin.com/pricing) | formulaires et envois "illimités" sous réserve de "fair usage guidelines" ; marque Tally sur l'offre gratuite (retrait réservé à Pro) (https://tally.so/pricing) |
| Première offre payante | Personal : 15 $ par mois, ou 120 $ par an | Starter : 12,50 $ par mois, facturé à l'année | Pro : 20 € par mois |
| Hébergement des données | États-Unis : "technical infrastructure in the US" (https://formspree.io/legal/privacy-policy) | sous-traitants AWS (États-Unis), DigitalOcean (Canada), Hetzner (UE) ; la page ne dit pas où vont les données d'un client donné (https://usebasin.com/gdpr) | Europe : "stored in Europe" ; Google Cloud en Belgique (https://tally.so/help/gdpr) |
| DPA | non mentionné dans la politique de confidentialité ; page `/legal/data-processing-addendum` en 404 : non vérifié | oui, https://usebasin.com/dpa, partie des conditions d'utilisation | oui, accepté avec les conditions d'utilisation (https://tally.so/help/gdpr) |
| Anti-spam | filtrage "Formshield" et reCAPTCHA sur toutes les offres | "basic spam protection" en gratuit | Cloudflare pour la protection contre les robots (https://tally.so/help/gdpr) ; détail non vérifié |
| Intégration | formulaire HTML du site qui poste vers Formspree (pas de script obligatoire) : non vérifié sur la documentation | même principe : non vérifié | formulaire hébergé par Tally, intégration par iframe ou script : non vérifié (pages d'aide en 404) |

Web3Forms : https://web3forms.com/pricing a renvoyé HTTP 403 à la lecture automatique, conditions non vérifiées.

Lecture : seul Tally affiche un hébergement en Europe et un DPA sur ses pages officielles. Tally ajoute un service tiers et un rendu différent du site, ce que Guillaume a reproché à Youform (JOURNAL, "Retour à Calendly seul"). Formspree ou Basin gardent le formulaire dans le HTML du site, mais Formspree héberge aux États-Unis et Basin ne garantit pas le lieu. Voir CONV-11.

## Constats

### CONV-01 : bouton d'appel sous le premier écran sur les 5 pages de service
- Page(s) et preuve : `_layouts/service.html:18` (`include page-hero.html ... info=info cta=true`) et `_includes/page-hero.html` : la colonne d'infos (Gestion, Coût, Délai, Mise à jour) précède l'introduction et le bouton. Mesures : à 375 x 812, introduction à 769 px (e-commerce), bouton à 1 217 px ; à 1 280 x 800, bouton à 865 px (e-commerce), 945 px (abonnement). Capture mobile : le premier écran ne montre que le fil d'Ariane, le H1 et les 4 niveaux ; la barre de menu fixe masque le début de l'introduction.
- Gravité : important
- Effort : M
- Correction proposée : sous 768 px, afficher l'introduction et le bouton avant la colonne d'infos (`order` CSS sur `.about-info` dans `css/pages.css`), ou placer la fiche Gestion / Coût / Délai sur une ligne compacte de 3 colonnes. À 1 280 px, réduire l'espace entre le H1 et la grille (environ 90 px de marge au-dessus de l'introduction) pour remonter le bouton au-dessus de 800 px. Contrôler l'ordre de lecture au clavier : un `order` CSS change l'ordre visuel sans changer l'ordre du DOM (accessibilité) ; préférer déplacer le bloc dans `page-hero.html` si possible.
- Affirmations à faire valider par Guillaume : aucune (mise en page seule).

### CONV-02 : aucun appel à l'action au milieu des pages de service
- Page(s) et preuve : `_services/*.md` : sections Pour quels projets, Pilotage, Budget, Choix techniques, Réalisations, FAQ, sans bouton. Entre le bouton du haut et celui du pied de page : 1 217 -> 9 528 px (e-commerce, mobile), 1 153 -> 10 000 px (réservation, mobile).
- Gravité : important
- Effort : S
- Correction proposée : un include `cta-inline.html` (même bouton que `page-hero.html`, même libellé "Discutons en visio !", même `href` Calendly) inséré après la section "Ce qui fait varier le budget et le délai" et après "Réalisations liées", avec une phrase courte. Aucun script ajouté.
- Affirmations à faire valider par Guillaume : la phrase d'accompagnement, par exemple "Le devis précise le budget et le délai après un premier échange en visio." (reprend `budget-et-delais.md:78-79`).

### CONV-03 : études de cas sans appel à l'action hors pied de page
- Page(s) et preuve : `_layouts/cas.html` : `{% include page-hero.html label="Étude de cas" ... cta=false %}` ; aucun bouton entre le H1 et le pied de page (Kaa Couture : premier lien Calendly à 5 173 px sur mobile). La section "À lire aussi" renvoie vers la page de service, les réalisations et la méthode, pas vers le contact.
- Gravité : important
- Effort : S
- Correction proposée : après la section Témoignage, ajouter le même include que CONV-02 ("Un projet comparable ? Discutons en visio !"), ou passer `cta=true` dans le hero si Guillaume préfère un bouton en haut.
- Affirmations à faire valider par Guillaume : le libellé d'accroche.

### CONV-04 : aucun témoignage sur les pages de service ; témoignages de l'accueil loin des boutons
- Page(s) et preuve : `_layouts/service.html` n'utilise pas `_data/testimonials.yml` (recherche "testimonials" : seul `_includes/jsonld.html` l'utilise). Accueil : curseur de témoignages (`index.html:2837`) à 13 960 px sur mobile, 12 577 px sur ordinateur ; dernier bouton Calendly visible à 6 479 / 6 532 px ; seul le pied de page (mailto) suit.
- Gravité : important
- Effort : M
- Correction proposée : afficher 1 ou 2 témoignages par type de projet sur chaque page de service, juste avant le bouton de CONV-02 (champ `project_type` à ajouter dans `_data/testimonials.yml`, include filtré). Sur l'accueil, ajouter un bouton "Discutons en visio !" sous le curseur de témoignages.
- Affirmations à faire valider par Guillaume : le rattachement de chaque témoignage à un type de projet.

### CONV-05 : lien mort dans un témoignage : bioandfood.com
- Page(s) et preuve : `index.html:2978` `<a class="link-small-underline" href="https://bioandfood.com/" target="blank">bioandfood.com</a>` ; `_data/testimonials.yml:24-25`. `curl.exe -s -o NUL -L --max-time 15 https://bioandfood.com/` : `000 ... err=Could not resolve host: bioandfood.com` (HTTPS et HTTP) ; `Resolve-DnsName bioandfood.com -Server 1.1.1.1` : aucune réponse.
- Gravité : important (preuve qui mène à une erreur)
- Effort : S
- Correction proposée : comme pour fullpranayoga.com (décision du 2026-12-02), garder "bioandfood.com" en texte et retirer le lien dans `index.html` et `url` dans `_data/testimonials.yml`. Corriger au passage `target="blank"` (10 occurrences sur l'accueil) en `target="_blank"` : `blank` ouvre un onglet nommé réutilisé.
- Affirmations à faire valider par Guillaume : que le site du client a bien fermé (et non changé d'adresse).

### CONV-06 : lien "Contact" du menu des pages internes renvoie vers l'accueil
- Page(s) et preuve : `_includes/menu-items.html` : `<a class="menu__link btn" href="/#contact" aria-label="Contact">`, partagé par toutes les pages. Chaque page interne a pourtant sa propre section `id="contact"` (`_includes/site-footer.html:6`). Depuis une page de service, le clic charge l'accueil (16 699 px, animation d'entrée qui attend les images, voir JOURNAL P7) pour atteindre un bloc qui propose un mailto, pas Calendly.
- Gravité : mineur
- Effort : S
- Correction proposée : sur les pages internes, `href="#contact"` (condition Liquid `page.url != "/"`), pour rester sur la page.
- Affirmations à faire valider par Guillaume : aucune.

### CONV-07 : "Discutons de votre projet !" : e-mail sur l'accueil, Calendly ailleurs
- Page(s) et preuve : `index.html:3584-3586` : texte "Discutons de votre projet !" et bouton `href="mailto:..." aria-label="Discutons par mail"` ; `_includes/site-footer.html` : même texte, bouton `href="{{ site.calendly }}" aria-label="Discutons en visio"`. Le bouton rond n'a aucun texte visible indiquant visio ou e-mail.
- Gravité : mineur
- Effort : S
- Correction proposée : choisir une seule cible pour ce bouton sur tout le site (Calendly, cohérent avec les autres boutons), et afficher "Discutons en visio !" comme texte. Garder l'adresse e-mail en lien texte juste en dessous, comme aujourd'hui.
- Affirmations à faire valider par Guillaume : le choix de la cible.

### CONV-08 : Calendly : téléphone obligatoire et bandeau cookies avant le calendrier
- Page(s) et preuve : test du 2026-12-02 dans le navigateur intégré, page e-commerce, 375 px, sans réservation. La fenêtre affiche "Rdv en visio", "45 min", puis un bandeau cookies de Calendly qui couvre le calendrier ("Tout refuser" / "Tout accepter"). Formulaire : "Nom *", "E-mail *", "TELEPHONE *", "URL de votre site (s'il existe déjà)", champ libre "N'hésitez pas à indiquer tout ce qui pourrait m'aider à préparer notre échange (Type de site à lancer ou Evolutions désirées, délai attendu, vos concurrents, des sites web qui vous inspirent...)".
- Gravité : mineur
- Effort : S (réglage Calendly)
- Correction proposée : rendre le téléphone facultatif (l'échange a lieu en visio) et écrire "Téléphone" en casse normale. La qualification existe déjà (adresse du site, champ libre avec type et délai) : le point "Ajouter dans Calendly les questions de qualification" du JOURNAL ("Retour à Calendly seul") peut être marqué comme fait, en accord avec la décision du 2026-12-02 de ne pas ajouter de questions. Le bandeau cookies relève de Calendly et ne se règle pas depuis le site.
- Affirmations à faire valider par Guillaume : le caractère facultatif du téléphone.

### CONV-09 : script Calendly chargé sur chaque page avant tout clic
- Page(s) et preuve : `_layouts/default.html` : `<script src="https://assets.calendly.com/assets/external/widget.js" defer></script>` et la feuille `widget.css` ; `index.html:89-93` idem. Chaque visite d'une page envoie une requête à assets.calendly.com, même sans clic.
- Gravité : mineur
- Effort : M
- Correction proposée : charger `widget.js` et `widget.css` au premier clic sur un bouton (petit script en ligne qui injecte le script puis appelle `Calendly.initPopupWidget`), en gardant le `href` pour le fonctionnement sans JavaScript. Effet attendu : une requête tierce de moins par page (gain de performance) ; la fenêtre met un peu plus de temps à s'ouvrir au premier clic. Le point RGPD (requête vers un tiers sans action de l'internaute) est à vérifier par l'agent conformité, non tranché ici.
- Affirmations à faire valider par Guillaume : aucune.

### CONV-10 : durée et objet du premier échange absents près du bouton
- Page(s) et preuve : le bouton "Discutons en visio !" (`_includes/page-hero.html`) n'est accompagné d'aucune information sur l'échange. La durée "45 min" n'apparaît que dans Calendly. Le déroulé du devis existe (`budget-et-delais.md:74-83`) mais les pages de service ne renvoient qu'à "budget et délais" en général (`_services/ecommerce.md:49`).
- Gravité : mineur
- Effort : S
- Correction proposée : sous le bouton du haut et des CTA de CONV-02, une ligne "Échange de 45 minutes en visio pour analyser vos besoins, avant le devis." avec un lien vers `/budget-et-delais/#devis`.
- Affirmations à faire valider par Guillaume : la durée de 45 minutes (lue dans Calendly le 2026-12-02), et que ce premier échange est gratuit si Guillaume veut le dire (non écrit sur le site : [À COMPLÉTER PAR GUILLAUME]).

### CONV-11 : pas de formulaire de contact sur le site (décision à réexaminer)
- Page(s) et preuve : aucune balise `<form>` dans `index.html` ni dans les gabarits ; seules voies : Calendly et `mailto:hi@dontbe.cool`. Le mailto dépend d'un logiciel de messagerie configuré sur l'appareil.
- Gravité : mineur
- Effort : M
- Correction proposée : la décision "Calendly seul" (2026-12-01) reste valable ; décision à réexaminer seulement si Guillaume veut une voie pour les visiteurs qui ne veulent pas réserver de créneau. Dans ce cas : formulaire HTML court sur la page (type de projet parmi les 5, échéance, message, e-mail) envoyé à Basin (DPA publié) ou Tally (données en Europe, DPA) ; voir le comparatif. Un formulaire tiers ajoute un service et, pour Tally, un script ou une iframe (effet sur la performance et sur l'accessibilité du formulaire à contrôler). Sinon, ajouter à côté de l'adresse e-mail la mention de copier l'adresse, pour les appareils sans messagerie.
- Affirmations à faire valider par Guillaume : la réouverture de la décision.

### CONV-12 : liens vers les sites clients : même onglet sur les pages de service, nouvel onglet ailleurs
- Page(s) et preuve : comptage dans `_site` des liens externes sans `target` : e-commerce 3, générateur de devis 3, marketplace 2, abonnement 1, réservation 1, parcours 1 ; 0 sur l'accueil, la méthode, le budget, la FAQ et les études de cas. Exemple : `_services/ecommerce.md:88` `[Menuiserie Fenêtre](https://menuiserie-fenetre.fr/)`.
- Gravité : mineur
- Effort : S
- Correction proposée : choisir une règle unique. Rester dans le même onglet est le comportement attendu par défaut (accessibilité) ; la flèche "↗" et "(site externe)" annoncent déjà la sortie. Si Guillaume préfère garder l'internaute sur le site, ajouter `{:target="_blank" rel="noopener"}` aux liens Markdown des réalisations.
- Affirmations à faire valider par Guillaume : aucune.

### CONV-13 : lien mort dans le parcours : kowabonga.co
- Page(s) et preuve : `index.html:2663` `href="https://kowabonga.co/"`. `curl.exe` : HTTPS `SEC_E_WRONG_PRINCIPAL` (certificat ne correspondant pas), HTTP `404`. Le domaine pointe vers les adresses de GitHub Pages (185.199.108-110.153).
- Gravité : mineur
- Effort : S
- Correction proposée : garder "Kowabonga" en texte et retirer le lien, ou republier une page sur ce domaine si Guillaume en a l'usage.
- Affirmations à faire valider par Guillaume : le sort du domaine.

### CONV-14 : barre de menu mobile visible par-dessus la fenêtre Calendly
- Page(s) et preuve : capture à 375 px, fenêtre Calendly ouverte depuis la page e-commerce : la barre d'icônes du menu (`.header`, `position: fixed; bottom: 2rem; z-index: 11`) reste affichée sur le bas de la fenêtre, au-dessus des dates du calendrier.
- Gravité : mineur
- Effort : S
- Correction proposée : masquer `.header` quand la fenêtre Calendly est ouverte (`body:has(.calendly-overlay) .header { display: none; }`). À vérifier : la cause exacte de la superposition (contexte d'empilement) n'a pas été établie.
- Affirmations à faire valider par Guillaume : aucune.

### CONV-15 : CGV accessibles seulement par une fenêtre de l'accueil
- Page(s) et preuve : `budget-et-delais.md:85` "Les conditions complètes figurent dans les conditions générales de vente, accessibles depuis la [section contact](/#contact)." ; pied de page : `<a ... href="/#contact">CGV et mentions légales</a>`. L'internaute qui veut lire les conditions avant de prendre rendez-vous doit charger l'accueil puis ouvrir une fenêtre.
- Gravité : mineur
- Effort : M
- Correction proposée : page `/cgv/` dédiée (contenu repris de la fenêtre de l'accueil), liée depuis la section "Comment se déroule le devis" et le pied de page.
- Affirmations à faire valider par Guillaume : aucune (contenu existant déplacé).

## Liens externes testés (2026-12-02)

`curl.exe -s -o NUL -I -L --max-time 15 -A "Mozilla/5.0"` sur les 41 adresses externes de `_site` : 36 en 200 (dont calendly.com/dontbecool/avant-vente, fab16.fabevent.org/fr/, echofab.quebec, jaiio.fr, kaacouture.com, menuiserie-fenetre.fr, marketeurope.eu, mescoursesenvrac.com, communautique.quebec, lasercleaning.ch, frenchr.com, sophiebaudin.com, juliekeraphotography.com, lesphilogynes.com, ecologisenergies.fr). Échecs : bioandfood.com (DNS, CONV-05), kowabonga.co (CONV-13). Non concluants : linkedin.com (405 en HEAD, 200 en GET), malt.fr (403 en HEAD et GET, protection contre les robots probable ; à ouvrir dans un navigateur).

## Commandes utilisées

- Captures : `chrome.exe --headless=new --disable-gpu --hide-scrollbars --virtual-time-budget=4000 --screenshot=<fichier> --window-size=375,812|1280,800 http://localhost:4001/<page>` (11 pages x 2 tailles).
- Positions : script dans le navigateur intégré, chaque page chargée dans une iframe de 375 x 812 puis 1 280 x 800, mesure de `getBoundingClientRect()` des liens `a[href*=calendly]`, `a[href^=mailto]`, de `.page-hero__intro`, du H1 et de `scrollWidth`.
- Parcours Calendly : clic sur "Discutons en visio !" (page e-commerce, 375 px), "Tout refuser" sur le bandeau cookies, choix d'un jour et d'un horaire, "Suivant", lecture du formulaire, fermeture sans confirmer.
- Liens : extraction des `href="https?://..."` de `_site/**/*.html`, puis `curl.exe -s -o NUL -I -L --max-time 15 -w "%{http_code} %{url_effective}"` ; contre-vérification en GET et `Resolve-DnsName <domaine> -Server 1.1.1.1`.
- `target` : comptage par expression régulière des liens externes sans `target` et avec `target="blank"` dans `_site`.
- Sources des formulaires : lecture des pages officielles listées dans le comparatif (WebFetch, 2026-12-02).
