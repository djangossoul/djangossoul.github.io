# Audit 4 : référencement et GEO (2026-12-02)

Branche `p7` (commit `3558739`), build `_site` du 2026-12-02 13:22, postérieur au dernier commit. Serveur local http://localhost:4001. Lecture seule : aucun fichier du site modifié.

## Résumé

1. La base technique est saine : 16 pages, 1 H1 chacune, canonical absolu et correct, meta robots `index, follow`, 16 URL dans le sitemap, JSON-LD valide (`check_jsonld.rb` : 664 vérifications, aucun problème), anciennes ancres de l'accueil toutes conservées.
2. Les dates sont figées au 2026-12-01 (sitemap, `dateModified`, "Mise à jour" affichée) alors que 8 sources ont changé le 2026-12-02 (SEO-01).
3. GEO : aucune des 20 réponses de la FAQ ne nomme Guillaume Pelletier ni dontbe.cool. Elles sont toutes à la première personne et dépendent du contexte de la page (SEO-03).
4. Le JSON-LD publie un téléphone visible nulle part (SEO-02). Deux liens externes de l'accueil sont morts : kowabonga.co et bioandfood.com (SEO-05). `/cgv` et `/mentions-legales` renvoient une 404 sans JavaScript (SEO-04).
5. Maillage : les 5 études de cas ne reçoivent que 2 liens chacune, aucun depuis l'accueil, et les pages de service ne lient pas `/faq/` dans leur contenu (SEO-08).

## Tableau récapitulatif des constats

| N° | Constat | Gravité | Effort |
|---|---|---|---|
| SEO-01 | Dates de mise à jour figées au 2026-12-01 | important | S |
| SEO-02 | Téléphone dans le JSON-LD, absent du texte visible | important | S |
| SEO-03 | Réponses FAQ à la première personne, sans nom : pas autonomes | important | M |
| SEO-04 | `/cgv` et `/mentions-legales` en 404 sans JavaScript | important | M |
| SEO-05 | Liens morts : kowabonga.co, bioandfood.com | important | S |
| SEO-06 | Aucune page 404 personnalisée | mineur | S |
| SEO-07 | Balises X (Twitter) et `og:site_name` absentes des pages internes | mineur | S |
| SEO-08 | Études de cas peu liées ; `/faq/` non liée depuis le contenu des pages de service | important | M |
| SEO-09 | `areaServed` "Grand Est" invisible sur toutes les pages | mineur | S |
| SEO-10 | Nom de l'entité "Echofab" / "échofab" incohérent | mineur | S |
| SEO-11 | Affirmations de la FAQ à faire valider (Québec "depuis 2016", générateur de devis Ecologis Énergies) | important | S |
| SEO-12 | `Person.url` pointe vers `/parcours/` sur les 16 pages | mineur | S |
| SEO-13 | `WebPage` des études de cas sans `mainEntity` vers l'`Article` | mineur | S |
| SEO-14 | Réponse délai e-commerce (Q3) non exploitable hors contexte | mineur | S |
| SEO-15 | `llms.txt` : formulation ambiguë "à Bétheny ... depuis 2016" | mineur | S |

## Tableau des 16 pages

Mesures sur `_site` (script `meta.js`, caractères comptés espaces compris). Google ne fixe aucune limite de caractères pour le titre ni pour la description : "While there's no limit on how long a `<title>` element can be, the title link is truncated [...] typically to fit the device width" (https://developers.google.com/search/docs/appearance/title-link) ; même règle pour la description (https://developers.google.com/search/docs/appearance/snippet). Les longueurs sont donc données à titre indicatif, sans constat.

OG = `og:title`, `og:description`, `og:image`, `og:url` (les 4 propriétés requises selon https://ogp.me/ : og:title, og:type, og:image, og:url ; `og:type` est présent partout). Sur toutes les pages : canonical = URL absolue de la page (correct), meta robots `index, follow, max-image-preview:large, max-snippet:-1, max-video-preview:-1`, `lang="fr"`, 1 bloc JSON-LD, `og:image` = `https://dontbe.cool/img/og-image.jpg` (1200 x 1200).

| Page | Title (car.) | Description (car.) | H1 (unique) | OG 4/4 | X (Twitter) | Sitemap | lastmod | Dernier commit de la source |
|---|---|---|---|---|---|---|---|---|
| / | 59 | 150 | Chef de projet web pour entrepreneurs | oui | oui | oui | 2026-12-01 | 2026-12-02 |
| /chef-de-projet-site-ecommerce/ | 52 | 146 | Chef de projet pour votre site e-commerce | oui | non | oui | 2026-12-01 | 2026-12-02 |
| /chef-de-projet-marketplace/ | 48 | 146 | Chef de projet pour votre marketplace | oui | non | oui | 2026-12-01 | 2026-12-02 |
| /chef-de-projet-site-reservation/ | 56 | 153 | Chef de projet pour votre site de réservation | oui | non | oui | 2026-12-01 | 2026-12-02 |
| /chef-de-projet-site-abonnement/ | 56 | 145 | Chef de projet pour votre site de contenus sur abonnement | oui | non | oui | 2026-12-01 | 2026-12-02 |
| /chef-de-projet-generateur-de-devis/ | 48 | 146 | Chef de projet pour votre générateur de devis | oui | non | oui | 2026-12-01 | 2026-12-02 |
| /methode/ | 47 | 143 | Ma méthode de pilotage de projet web | oui | non | oui | 2026-12-01 | 2026-12-01 |
| /budget-et-delais/ | 46 | 151 | Budget et délais de votre projet web | oui | non | oui | 2026-12-01 | 2026-12-01 |
| /faq/ | 53 | 149 | Questions fréquentes | oui | non | oui | 2026-12-01 | 2026-12-02 (`_data/faq.yml`) |
| /realisations/ | 43 | 133 | Réalisations | oui | non | oui | 2026-12-01 | 2026-12-01 |
| /realisations/echofab/ | 61 | 150 | échofab : un site sur abonnement pour réserver les équipements d'un fab lab | oui | non | oui | 2026-12-01 | 2026-12-02 |
| /realisations/jaiio/ | 53 | 154 | Jaiio : faire grandir une marketplace de mode de seconde main | oui | non | oui | 2026-12-01 | 2026-12-01 |
| /realisations/kaa-couture/ | 61 | 145 | Kaa Couture : un configurateur visuel pour des robes faites sur mesure | oui | non | oui | 2026-12-01 | 2026-12-01 |
| /realisations/menuiserie-fenetre/ | 61 | 155 | Menuiserie Fenêtre : du fichier de chiffrage au devis en ligne | oui | non | oui | 2026-12-01 | 2026-12-01 |
| /realisations/myyogaconnect/ | 62 | 154 | MyYogaConnect : reprendre une plateforme vidéo par abonnement | oui | non | oui | 2026-12-01 | 2026-12-02 |
| /parcours/ | 58 | 153 | Guillaume Pelletier, chef de projet web | oui | non | oui | 2026-12-01 | 2026-12-01 |

## Fichiers techniques

- **robots.txt** (`robots.txt`) : correct. Robots de recherche et d'IA autorisés, sources en commentaire, AhrefsBot/SemrushBot/DotBot bloqués, `Sitemap: https://dontbe.cool/sitemap.xml`. Le robots.txt en ligne (ancienne version) bloque encore `/img/`, `/css/`, `/js/` et impose `Crawl-delay` : corrigé par p7 dès la mise en ligne. Rappel du journal P7 : vérifier les réglages Cloudflare de blocage des robots d'IA.
- **llms.txt** (`_site/llms.txt`) : 11 liens internes, tous vers des pages existantes de `_site` ; Calendly et LinkedIn répondent 200 (linkinator). Malt répond 403 à curl (voir "Échecs liés au réseau ou aux protections anti-robots"). `/parcours/` absent, conforme à la décision de discrétion. Texte : voir SEO-15. En ligne, `https://dontbe.cool/llms.txt` renvoie 404 (p7 non déployée).
- **sitemap.xml** : 16 URL = les 16 pages, `llms.txt` exclu (`sitemap: false`). Dates : voir SEO-01. Le sitemap en ligne ne contient que `https://dontbe.cool/`.
- **Anciennes ancres** : la page en ligne utilise `#home`, `#services`, `#portfolio`, `#about`, `#resume`, `#contact` (liens et ancien BreadcrumbList JSON-LD). Les 6 identifiants existent dans `_site/index.html` de p7 : aucune redirection nécessaire. `#0` est un lien factice du thème (boutons Précédent/Suivant, retour en haut), pas une ancre à conserver.
- **Redirections du domaine** (en ligne) : `http://dontbe.cool/` et `https://www.dontbe.cool/` répondent 301 vers `https://dontbe.cool/`. `https://dontbe.cool/index.html` répond 200 ; la canonical de l'accueil pointe vers `https://dontbe.cool/`, ce qui suffit.
- **Liens cassés** : voir SEO-04 et SEO-05. Les 16 URL `https://dontbe.cool/<page>/` signalées en 404 par linkinator viennent des balises canonical, `og:url` et du JSON-LD (`Person.url`) : elles n'existent pas encore en ligne, normal avant le déploiement de p7. Elles ne sont pas des constats.

### Échecs liés au réseau ou aux protections anti-robots (non retenus comme constats)
- `https://www.malt.fr/profile/guillaumepelletier` : HTTP 403 à curl, non testé par linkinator (le lien n'est que dans le JSON-LD et `llms.txt`). C'est probablement une protection anti-robots de Malt : à ouvrir dans un navigateur.
- Le DNS de Guillaume bloque goatcounter.com et umami.is (journal P7). Aucun lien du site n'y pointe.
- kowabonga.co et bioandfood.com ont été recontrôlés par le DNS public 1.1.1.1 : leurs échecs ne viennent pas du réseau local (SEO-05).

## JSON-LD

`ruby _scripts/check_jsonld.rb` (script lu avant exécution : lecture seule de `_site`) : "16 pages, 664 vérifications. OK : aucun problème détecté." JSON valide, un `@graph` par page, `@id` reliés : `Person #guillaume` ↔ `ProfessionalService #dontbecool` (founder / worksFor), `WebSite #website` → publisher, `WebPage #webpage` → isPartOf, breadcrumb, mainEntity (services), `Service #service` → provider, `Article #article` → author, publisher, about → `#service` de la page de service correspondante. FAQPage et BreadcrumbList identiques au texte visible. Les 12 témoignages ont 12 `Review` ; Judith Fauconnier n'a pas de note, conformément à l'absence d'étoiles.

Visibilité des données des nœuds communs (script `visible.js`, texte visible hors script et commentaires) :

| Donnée JSON-LD | Visible sur |
|---|---|
| email hi@dontbe.cool, Bétheny | 16 pages |
| `streetAddress` (Paul Bert) | accueil (mentions légales) |
| `alumniOf` Polytech, Dauphine | accueil, /parcours/ |
| `areaServed` Québec | abonnement, /parcours/, cas échofab (pas l'accueil) |
| `areaServed` Suisse | abonnement, /faq/, /parcours/ |
| `areaServed` Grand Est | aucune page (SEO-09) |
| `telephone` | aucune page (SEO-02) |

## Maillage interne

Liens dans le contenu seul : hors menu, fil d'Ariane et pied de page (script `links.js`). Le menu et le pied de page lient sur chaque page les 5 services, Méthode, Budget, Réalisations, FAQ et Parcours.

| Page de service | Sœurs | Méthode | Budget | Étude de cas | FAQ | Réalisations |
|---|---|---|---|---|---|---|
| e-commerce | marketplace, devis | oui | oui | kaa-couture | non | non |
| marketplace | e-commerce, abonnement | oui | oui | jaiio | non | non |
| réservation | abonnement, e-commerce | oui | oui | echofab | non | non |
| abonnement | réservation, marketplace | oui | oui | myyogaconnect | non | non |
| devis | e-commerce, réservation | oui | oui | menuiserie-fenetre | non | non |

Matrice des liens entrants (nombre de pages sources ; contenu seul / total avec menu et pied de page) :

| Page cible | Contenu | Total | Sources (contenu) |
|---|---|---|---|
| / | 15 | 15 | toutes |
| /methode/ | 15 | 15 | toutes |
| /budget-et-delais/ | 9 | 15 | 5 services, /faq/, /, /methode/, /realisations/ |
| /realisations/ | 9 | 15 | /, /faq/, /methode/, /parcours/, 5 cas |
| /chef-de-projet-site-ecommerce/ | 8 | 15 | budget, devis, marketplace, réservation, /, méthode, réalisations, cas Kaa Couture |
| /chef-de-projet-marketplace/ | 8 | 15 | budget, abonnement, e-commerce, /, méthode, parcours, réalisations, cas Jaiio |
| /chef-de-projet-site-abonnement/ | 7 | 15 | budget, marketplace, réservation, /, parcours, réalisations, cas MyYogaConnect |
| /chef-de-projet-site-reservation/ | 6 | 15 | budget, devis, abonnement, /, réalisations, cas échofab |
| /chef-de-projet-generateur-de-devis/ | 5 | 15 | budget, e-commerce, /, réalisations, cas Menuiserie Fenêtre |
| /faq/ | 3 | 15 | budget, /, méthode |
| /parcours/ | 1 | 15 | / (choix de discrétion) |
| /realisations/echofab/ | 2 | 2 | réservation, réalisations |
| /realisations/jaiio/ | 2 | 2 | marketplace, réalisations |
| /realisations/kaa-couture/ | 2 | 2 | e-commerce, réalisations |
| /realisations/menuiserie-fenetre/ | 2 | 2 | générateur de devis, réalisations |
| /realisations/myyogaconnect/ | 2 | 2 | abonnement, réalisations |

Aucune page orpheline. Les études de cas sont les pages les moins liées (SEO-08).

## Extractibilité GEO des 20 questions d'ENTITE.md

Critère "autonome" : la réponse se comprend hors de la page et nomme Guillaume Pelletier ou dontbe.cool. Toutes les réponses viennent de `_data/faq.yml` et sont affichées sur la page de service du type et sur `/faq/` (ancre `#<id>`), avec un texte identique dans le JSON-LD FAQPage.

| Q | Page (ancre) | Extrait (début de la réponse) | Autonome |
|---|---|---|---|
| 1 | e-commerce, /faq/#ecommerce-a-z | "Je prends en charge le cadrage, le développement WooCommerce et la mise en ligne" | non (pas de nom) |
| 2 | e-commerce, #ecommerce-distance | "Oui. Je pilote des projets entièrement à distance, en visio" | non (pas de nom ; question reformulée sans "Lyon") |
| 3 | e-commerce, #ecommerce-delai | "Dans ma grille, le délai d'un site e-commerce est court." | non (pas de nom, "court" non défini : SEO-14) |
| 4 | e-commerce, #ecommerce-reims | "Je suis basé à Bétheny, dans l'agglomération de Reims." | non (pas de nom, renvoie à "la section contact du site" sans l'e-mail) |
| 5 | marketplace, #marketplace-wordpress | "La méthode courante consiste à ajouter une extension multi-vendeurs à WooCommerce" | partiel (conseil autonome, expérience non attribuée) |
| 6 | marketplace, #marketplace-dokan-wcvendors | "Les deux sont des extensions multi-vendeurs pour WooCommerce" | partiel (question passée de Sharetribe à WC Vendors) |
| 7 | marketplace, #marketplace-startup | "Pour Jaiio, j'ai rédigé le cahier des charges" | non (la question "qui" n'a pas de nom en réponse) |
| 8 | marketplace, #marketplace-budget | "Je ne publie pas de tarif. Dans ma grille, le coût d'une marketplace est élevé" | non (pas de nom) |
| 9 | réservation, #reservation-ateliers | "Je crée des sites de réservation sous WordPress avec The Events Calendar." | non (pas de nom) |
| 10 | réservation, #reservation-wordpress-saas | "Cela dépend de ce que vous vendez." | partiel (conseil autonome, expérience non attribuée) |
| 11 | réservation, #reservation-montreal | "J'accompagne des organismes québécois depuis 2016, dont Echofab." | non (pas de nom ; affirmation à valider : SEO-11) |
| 12 | réservation, #reservation-billets | "Deux options existent : un service de billetterie externe comme Weezevent" | partiel (conseil autonome) |
| 13 | abonnement, #abonnement-wordpress | "J'utilise Paid Memberships Pro." | non (pas de nom) |
| 14 | abonnement, #abonnement-pmpro-wcs | "Paid Memberships Pro réunit l'abonnement et la restriction des contenus" | partiel (comparaison autonome) |
| 15 | abonnement, #abonnement-geneve | "Je travaille en visio avec des clients en Suisse" | non (pas de nom) |
| 16 | abonnement, #abonnement-espace-membre | "Choisissez un prestataire qui cadre d'abord les niveaux d'accès" | non ("C'est ma première étape" : qui ?) |
| 17 | devis, #devis-ajouter | "Trois approches existent : un formulaire avec champs de calcul" | partiel (conseil autonome) |
| 18 | devis, #devis-simulateur | "Je développe des simulateurs sur mesure en PHP ou en React" | non (pas de nom) |
| 19 | devis, #devis-marne | "Je suis basé à Bétheny, près de Reims, dans la Marne." | non (pas de nom ; affirmation à valider : SEO-11) |
| 20 | devis, #devis-cout | "Je ne publie pas de tarif. Dans ma grille, le coût d'un générateur de devis est élevé" | non (pas de nom) |

Bilan : 0 réponse autonome sur 20 ; 6 partielles (conseil général compréhensible, mais sans attribution) ; 14 dépendantes du contexte. Le nom figure ailleurs sur la page : une phrase par page de service ("Votre interlocuteur est Guillaume Pelletier, chef de projet web à Reims", dans la section méthode) et l'introduction de `/faq/` ("Je suis Guillaume Pelletier, chef de projet web à Reims."). Les introductions sous le H1 des 5 pages de service sont aussi à la première personne, sans nom.

Questions sans réponse : aucune. Questions dont la formulation publiée s'écarte d'ENTITE.md : Q2 (Lyon retiré), Q6 (Sharetribe remplacé par WC Vendors, décision du 2026-12-02).

## Constats

### SEO-01 : dates de mise à jour figées au 2026-12-01
- Page(s) et preuve : `_services/ecommerce.md:9`, `marketplace.md:9`, `reservation.md:9`, `abonnement.md:9`, `generateur-de-devis.md:9`, `index.html:6`, `_cas/echofab.md:17`, `_cas/myyogaconnect.md:16` : `last_modified_at: 2026-12-01`. `git log -1` sur ces fichiers : derniers commits du 2026-12-02 (ex. `9fb5063` "Pages de service : facteurs en bloc compact, realisations sans doublon, Sharetribe retire", `3558739` pour `index.html`). `_data/faq.yml` modifié le 2026-12-02 (`9fb5063`, question Sharetribe remplacée), alors que `faq.md:8` reste au 2026-12-01. Conséquences dans `_site` : `<lastmod>2026-12-01T00:00:00+01:00</lastmod>` pour les 16 URL, `"dateModified": "2026-12-01"`, et "Mise à jour 01/12/2026" affiché sur les pages de service. Les études de cas ont `date: 2026-12-01` (`datePublished`) alors qu'elles ne sont pas encore en ligne. Règle Google : "Google uses the `<lastmod>` value if it's consistently and verifiably [...] accurate" (https://developers.google.com/search/docs/crawling-indexing/sitemaps/build-sitemap).
- Gravité : important
- Effort : S
- Correction proposée : au moment de la fusion, mettre `last_modified_at` à la date réelle de mise en ligne sur toutes les pages dont le contenu a changé, `faq.md` compris. Mettre `date` des études de cas à la date de publication. Option : ajouter à `check_jsonld.rb` un avertissement quand `git log -1 --format=%cs -- <source>` est postérieur à `last_modified_at`.
- Affirmations à faire valider par Guillaume : la date de mise en ligne.

### SEO-02 : téléphone dans le JSON-LD, visible sur aucune page
- Page(s) et preuve : `_includes/jsonld.html:72` `"telephone": {{ o.phone | jsonify }}`, valeur `_config.yml:28` `phone: "+33769927005"`, présente dans le JSON-LD des 16 pages. Le seul lien `tel:` de l'accueil est commenté (`index.html:1923-1925`, `<!--<h6 ...><a ... href="tel:+12127089400">`, reste du thème). Le script `visible.js` ne trouve le numéro dans le texte visible d'aucune page. Le téléphone ne figure pas dans les faits de CLAUDE.md (point déjà ouvert au journal P5). Règle Google : "Don't mark up content that is not visible to readers of the page." (https://developers.google.com/search/docs/appearance/structured-data/sd-policies).
- Gravité : important
- Effort : S
- Correction proposée : retirer la ligne `telephone` de `_includes/jsonld.html`, ou afficher le numéro dans le pied de page si Guillaume veut être appelé. Supprimer au passage le bloc commenté `tel:+12127089400` de `index.html`.
- Affirmations à faire valider par Guillaume : publier ou non le numéro.

### SEO-03 : réponses de la FAQ à la première personne, sans nom
- Page(s) et preuve : `_data/faq.yml:10` à `:130` (20 réponses liées à ENTITE.md). Exemples : `:10` "Je prends en charge le cadrage, le développement WooCommerce et la mise en ligne de votre boutique." ; `:25` "Écrivez-moi depuis la section contact du site pour présenter votre projet." ; `:47` "Pour Jaiio, j'ai rédigé le cahier des charges". Aucune réponse ne contient "Guillaume Pelletier" ni "dontbe.cool" (tableau d'extractibilité). Même constat pour les introductions sous le H1 des pages de service, par exemple la page e-commerce : "Je cadre le projet, puis je développe le site avec WooCommerce ou je coordonne les intervenants". Un passage extrait seul (réponse FAQ, `acceptedAnswer` du JSON-LD) ne dit pas qui est "je".
- Gravité : important
- Effort : M
- Correction proposée : dans les 20 réponses, nommer l'auteur dans la première phrase, sans changer le reste. Exemples :
  - Q1 : "Guillaume Pelletier (dontbe.cool), chef de projet web près de Reims, prend en charge le cadrage, le développement WooCommerce et la mise en ligne de votre boutique." ;
  - Q4 : ajouter "Écrivez à hi@dontbe.cool" à la place de "depuis la section contact du site" ;
  - Q7 : "Guillaume Pelletier a piloté la marketplace Jaiio : il a rédigé le cahier des charges [...]".

  Variante plus légère : garder "je" et ouvrir chaque réponse par "Je suis Guillaume Pelletier (dontbe.cool)" sur les 5 premières questions de chaque type seulement. Même traitement pour la première phrase de l'introduction des 5 pages de service. Le JSON-LD suit automatiquement (même source).
- Affirmations à faire valider par Guillaume : le passage à la troisième personne (ou la formule d'ouverture) et chaque réponse reformulée.

### SEO-04 : `/cgv` et `/mentions-legales` en 404 sans JavaScript
- Page(s) et preuve : `index.html:3628` `<a data-mfp-src="#portfolio-popup-10" ... href="/cgv">CGV</a>` et `index.html:3630` `href="/mentions-legales"`. linkinator : `http://localhost:4001/cgv | 404 | BROKEN` et `/mentions-legales | 404`. En ligne : `curl https://dontbe.cool/cgv` → 404 et `/mentions-legales` → 404 (signalé au journal P3). Le pied de page des pages internes renvoie vers `/#contact` (`_includes/site-footer.html:77`), où les CGV ne s'ouvrent qu'avec JavaScript.
- Gravité : important (pages de confiance inaccessibles aux robots et sans JavaScript, lien interne cassé sur l'accueil)
- Effort : M
- Correction proposée : créer `cgv.md` (permalink `/cgv/`) et `mentions-legales.md` (`/mentions-legales/`), layout `page`. Le texte vient d'un include partagé avec les fenêtres de l'accueil, pour garder une seule source. Garder `data-mfp-src` sur l'accueil, faire pointer `href` vers ces URL, et remplacer le lien `/#contact` du pied de page interne par deux liens. Ne pas les ajouter à `llms.txt`.
- Affirmations à faire valider par Guillaume : aucune (texte inchangé), sauf la date de version des CGV (journal P4).

### SEO-05 : deux liens externes morts sur l'accueil
- Page(s) et preuve :
  - `index.html:2663` `<a ... href="https://kowabonga.co/" ...>kowabonga</a>` : linkinator `0 BROKEN` ; `curl -L https://kowabonga.co/` → "SEC_E_WRONG_PRINCIPAL" (certificat ne correspondant pas au domaine) ; `curl http://kowabonga.co/` → 404. Le domaine pointe vers 185.199.108.153 (GitHub Pages) sans site publié.
  - `index.html:2978` `<a ... href="https://bioandfood.com/" target="blank">bioandfood.com</a>` (témoignage d'Antoine Spaccesi) : linkinator `0 BROKEN` ; `Resolve-DnsName bioandfood.com -Server 1.1.1.1` → "Le nom DNS n'existe pas". `target="blank"` est en plus une coquille de `_blank`.
- Gravité : important
- Effort : S
- Correction proposée : même traitement que fullpranayoga.com (journal du 2026-12-02) : garder le nom en texte simple, sans lien. Pour Kowabonga : "Kowabonga" sans lien, ou lien vers une source qui existe si Guillaume en a une.
- Affirmations à faire valider par Guillaume : retrait des deux liens ; existence d'une autre adresse pour Kowabonga.

### SEO-06 : aucune page 404 personnalisée
- Page(s) et preuve : `Test-Path _site/404.html` → False ; en ligne `https://dontbe.cool/page-inexistante` → 404 (page GitHub par défaut, sans menu ni lien vers le site). GitHub Pages accepte un fichier `404.html` ou `404.md` à la racine (https://docs.github.com/en/pages/getting-started-with-github-pages/creating-a-custom-404-page-for-your-github-pages-site). Le code 404 est le bon : "Google doesn't index URLs that return a `4xx` status code" (https://developers.google.com/search/docs/crawling-indexing/http-network-errors).
- Gravité : mineur
- Effort : S
- Correction proposée : `404.md` avec `permalink: /404.html`, layout `page`, `sitemap: false`, avec une phrase et des liens vers l'accueil, les 5 services et la FAQ.
- Affirmations à faire valider par Guillaume : le texte de la page.

### SEO-07 : balises X (Twitter) et `og:site_name` absentes des pages internes
- Page(s) et preuve : `_layouts/default.html:19-24` ne produit que `og:type`, `og:locale`, `og:title`, `og:description`, `og:url`, `og:image` ; pas de `twitter:card`, pas de `og:site_name`. Seul `index.html:59-62` a les balises `twitter:*` (et `og:image:width/height` en `:54-55`). `og:site_name` est optionnel selon https://ogp.me/ ("optional for any object and are generally recommended"). Le repli des balises X sur Open Graph n'a pas pu être vérifié : la documentation officielle (developer.x.com) a répondu HTTP 402.
- Gravité : mineur
- Effort : S
- Correction proposée : ajouter dans `default.html` `<meta property="og:site_name" content="dontbe.cool">`, `og:image:width`/`height` (1200), et `<meta name="twitter:card" content="summary_large_image">` comme sur l'accueil.
- Affirmations à faire valider par Guillaume : aucune.

### SEO-08 : études de cas peu liées, `/faq/` non liée depuis les pages de service
- Page(s) et preuve : matrice ci-dessus, script `links.js`. Chaque étude de cas reçoit 2 liens (sa page de service et `/realisations/`). L'accueil ne lie aucune étude de cas, alors qu'il cite Jaiio, Kaa Couture, MyYogaConnect, échofab et Menuiserie Fenêtre dans le portfolio et les fenêtres projets. Les pages de service ne lient `/faq/` ni `/realisations/` dans leur contenu, seulement par le menu et le pied de page (`_includes/related-links.html:14-17` n'ajoute que `/methode/` et `/budget-et-delais/`). `/chef-de-projet-generateur-de-devis/` n'est sœur que de la page e-commerce (`sisters` des 5 services, `_services/*.md:8`).
- Gravité : important
- Effort : M
- Correction proposée :
  - dans les 5 fenêtres projets de l'accueil, ajouter "Étude de cas : <client>" à côté de "Voir la page dédiée" ;
  - dans `related-links.html`, ajouter pour les services "Toutes les questions fréquentes" (`/faq/`) et "Toutes les réalisations" (`/realisations/`) ;
  - dans `_layouts/cas.html`, ajouter un lien vers une autre étude de cas ;
  - remplacer une sœur de la page réservation ou abonnement par `devis`.
- Affirmations à faire valider par Guillaume : libellés des nouveaux liens.

### SEO-09 : `areaServed` "Grand Est" visible sur aucune page
- Page(s) et preuve : `_includes/jsonld.html:18` `{ "@type": "AdministrativeArea", "name": "Grand Est" }` (repris dans `Service.areaServed`). `visible.js` : "Grand Est" absent du texte visible des 16 pages. "Québec" et "Suisse" ne sont pas non plus dans le texte visible de l'accueil. Règle citée en SEO-02 (sd-policies).
- Gravité : mineur
- Effort : S
- Correction proposée : une phrase de zone dans le pied de page partagé, par exemple "Basé à Bétheny, près de Reims (Marne, Grand Est). Projets à distance partout en France et en francophonie ; clients en France, au Québec et en Suisse." Cette phrase reprend les faits de CLAUDE.md. Sinon, retirer "Grand Est" du JSON-LD.
- Affirmations à faire valider par Guillaume : la phrase de zone.

### SEO-10 : nom de l'entité "Echofab" et "échofab"
- Page(s) et preuve : `_data/faq.yml:73` "dont Echofab. Pour Echofab, j'ai suivi plusieurs refontes" et `:99` "mes projets MyYogaConnect et Echofab" ; l'étude de cas (`_cas/echofab.md:6` `client: "échofab"`), son H1 et `llms.txt` écrivent "échofab".
- Gravité : mineur
- Effort : S
- Correction proposée : écrire "échofab" partout et ajouter un lien vers `/realisations/echofab/` dans la réponse Q11.
- Affirmations à faire valider par Guillaume : graphie officielle du client.

### SEO-11 : affirmations de la FAQ à faire valider
- Page(s) et preuve :
  - `_data/faq.yml:73` "J'accompagne des organismes québécois depuis 2016". CLAUDE.md dit "Indépendant depuis 2016" et date le premier site échofab de 2017. Aucun fait ne place un client québécois en 2016.
  - `_data/faq.yml:125` "J'ai réalisé des générateurs de devis pour un artisan menuisier et pour une entreprise de rénovation énergétique". La même source décrit Ecologis Énergies comme "un simulateur d'aides publiques" (`:120`), pas comme un générateur de devis.

  Ces phrases sont les plus susceptibles d'être reprises telles quelles par un moteur génératif.
- Gravité : important
- Effort : S
- Correction proposée : Q11 : "J'accompagne des organismes québécois, dont échofab depuis 2017" (si exact). Q19 : "J'ai réalisé un générateur de devis pour un artisan menuisier et un simulateur d'aides publiques pour une entreprise de rénovation énergétique."
- Affirmations à faire valider par Guillaume : année du premier client québécois ; nature exacte du projet Ecologis Énergies.

### SEO-12 : `Person.url` pointe vers `/parcours/` sur toutes les pages
- Page(s) et preuve : `_includes/jsonld.html:41` `"url": "{{ base }}/parcours/"`, présent dans le JSON-LD des 16 pages (linkinator le relève sur 16 pages sources). La page recruteurs devient l'URL de référence de la personne pour tout lecteur de données structurées. CLAUDE.md prévoit une visibilité discrète (page liée seulement depuis "Mon parcours" et le pied de page), et `llms.txt` l'exclut.
- Gravité : mineur
- Effort : S
- Correction proposée : décision à prendre. Garder (la page décrit bien la personne), ou mettre `"url": "https://dontbe.cool/"` et laisser `/parcours/` lié uniquement par le HTML.
- Affirmations à faire valider par Guillaume : le choix.

### SEO-13 : `WebPage` des études de cas sans `mainEntity`
- Page(s) et preuve : `_includes/jsonld.html:103-105` n'ajoute `mainEntity` que pour `page.collection == "services"`. Sur les 5 études de cas, `#webpage` n'est pas relié à `#article` (l'Article a `mainEntityOfPage`, `:162`, en texte et non en `@id`).
- Gravité : mineur
- Effort : S
- Correction proposée : ajouter `{%- elsif page.collection == "cas" %}, "mainEntity": { "@id": "{{ page.url | absolute_url }}#article" }` ; pour `/faq/`, `mainEntity` vers `#faq`.
- Affirmations à faire valider par Guillaume : aucune.

### SEO-14 : réponse sur le délai e-commerce (Q3) non exploitable hors contexte
- Page(s) et preuve : `_data/faq.yml:20` "Dans ma grille, le délai d'un site e-commerce est court." "Court" n'a de sens que comparé à la grille de la page. Une question "combien de temps" reçoit une réponse sans repère. Aucune durée ne peut être ajoutée sans fait validé (CLAUDE.md : niveaux qualitatifs).
- Gravité : mineur
- Effort : S
- Correction proposée : donner un repère relatif tiré de la grille : "Le site e-commerce fait partie, avec le site de réservation, des deux types de projets au délai le plus court de ma grille (court, contre moyen ou long pour les autres)." Si Guillaume accepte de publier un ordre de grandeur en semaines, l'ajouter : [À COMPLÉTER PAR GUILLAUME].
- Affirmations à faire valider par Guillaume : la phrase, et la publication éventuelle d'un ordre de grandeur.

### SEO-15 : `llms.txt`, formulation ambiguë sur Bétheny et 2016
- Page(s) et preuve : `llms.txt:12` "Guillaume Pelletier travaille en micro-entreprise à Bétheny, dans l'agglomération de Reims (Marne, Grand Est), depuis 2016." La phrase peut se lire "installé à Bétheny depuis 2016". CLAUDE.md dit seulement "Indépendant depuis 2016" et "Bétheny 51450".
- Gravité : mineur
- Effort : S
- Correction proposée : "Guillaume Pelletier est chef de projet web indépendant depuis 2016. Il travaille en micro-entreprise à Bétheny, dans l'agglomération de Reims (Marne, Grand Est)."
- Affirmations à faire valider par Guillaume : aucune nouvelle (reprise des faits), sauf si l'adresse date aussi de 2016.

## Points sans constat
- H1 : 1 par page sur les 16 pages ; aucun `aria-level="1"` parasite.
- Canonical et `og:url` : absolus, identiques à l'URL de la page, pas de barre finale manquante.
- Meta robots : aucune page en `noindex`.
- Anciennes ancres de l'accueil : toutes conservées.
- `og:image` (1200 x 1200) : même image sur toutes les pages. C'est acceptable, et une image par type de projet serait un plus éventuel.

## Commandes utilisées

Depuis `C:\Users\Guillaume\Documents\GitHub\djangossoul.github.io` (lecture seule) :
- `git branch --show-current`, `git log -1 --format='%ci %h'`, `git log -1 --format='%ci %h %s' -- <fichier>` et `git log --since='2026-12-02 00:00' -- <fichier>` pour chaque source.
- `ruby _scripts/check_jsonld.rb` → "16 pages, 664 vérifications. OK : aucun problème détecté."
- `node <scratchpad>\agent4\meta.js _site` (title, description, canonical, H1, OG, X, robots, sitemap, lastmod).
- `node <scratchpad>\agent4\visible.js _site` (données JSON-LD visibles, liens internes).
- `node <scratchpad>\agent4\links.js _site` (liens du contenu seul, matrice des entrants).
- `node <scratchpad>\agent4\entity.js _site` (phrases qui nomment Guillaume Pelletier, texte sous le H1).
- `Select-String` sur `index.html`, `_includes/*.html`, `_services/*.md`, `_data/*.yml`, `_config.yml`.

Depuis `<scratchpad>\agent4` :
- `npx --yes linkinator http://localhost:4001 --recurse --format json --timeout 15000 --retry-errors-count 1` (v8.1.0) : 257 liens, 19 en échec (16 URL dontbe.cool non encore en ligne, `/cgv`, `/mentions-legales`, kowabonga.co, bioandfood.com).
- `curl.exe` sur https://dontbe.cool/, `/robots.txt`, `/sitemap.xml`, `/llms.txt`, `/cgv`, `/mentions-legales`, `/index.html`, `/404.html`, `/page-inexistante`, `http://dontbe.cool/`, `https://www.dontbe.cool/`, https://kowabonga.co/, la page Malt.
- `Resolve-DnsName kowabonga.co|bioandfood.com -Server 1.1.1.1`.
- Sources officielles lues le 2026-12-02 : developers.google.com (sd-policies, build-sitemap, title-link, snippet, http-network-errors), docs.github.com (page 404 personnalisée), ogp.me. La page developer.x.com n'est pas lisible (HTTP 402). pages.github.com/versions (jekyll-redirect-from 0.16.0 et jekyll-sitemap 1.4.0 listés, page datée du 2025-08-13) a été lue, mais aucune correction proposée ne l'utilise.

`<scratchpad>` = `C:\Users\GUILLA~1\AppData\Local\Temp\claude\c38ff29ddb6d68ec\87ba1f4d-373e-475a-89de-dfc7c98a157d\scratchpad`
