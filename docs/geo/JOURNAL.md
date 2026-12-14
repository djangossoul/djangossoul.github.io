# Journal du chantier GEO dontbe.cool

## P0 : contexte créé (2026-12-01)

### Fait
- Branche `geo` créée depuis `main`.
- `CLAUDE.md` créé à la racine (il n'existait pas) avec le contexte du chantier : objectif, faits autorisés, règles de rédaction, règles de travail.
- `docs/geo/JOURNAL.md` créé (ce fichier).
- `docs/geo/ETAT-DES-LIEUX.md` créé : structure du dépôt, contenu SEO de `index.html`, robots.txt, sitemap.xml, écarts avec les faits.

### Reste à compléter par Guillaume
- Lien Malt.
- ~~Hébergement réel de dontbe.cool~~ : confirmé le 2026-12-01, GitHub Pages depuis `main` / `(root)`, domaine `dontbe.cool`. Le `.htaccess` est donc sans effet.
- Accord pour ajouter un `Gemfile` et un `_config.yml` minimal (voir point bloquant ci-dessous).
- Conserver ou non le numéro de téléphone et les délais chiffrés présents dans le JSON-LD.

### Points à vérifier
- **Bloquant pour la règle de fin de phase** : `bundle exec jekyll build` n'a pas pu être exécuté. Le dépôt n'a ni `Gemfile` ni `_config.yml`, et aucune gem Jekyll n'est installée sur le poste. Le site est un `index.html` statique.
- La FAQ JSON-LD publie des montants en euros, contraire à la règle "aucun montant publié".
- L'adresse JSON-LD (Reims 51100) diffère des faits (Bétheny 51450).
- Si GitHub Pages passe le dépôt dans Jekyll, `CLAUDE.md` et `docs/geo/` risquent d'être publiés sur le site tant qu'aucune exclusion n'est configurée. La branche `geo` n'est pas poussée, donc rien n'est publié pour l'instant.
- Les modifications locales de `index.html` et le fichier `TODO.txt` existaient avant le chantier. Ils ne sont pas inclus dans le commit P0.

## P0 bis : exclusion des fichiers de travail (2026-12-01)

### Fait
- Hébergement précisé : GitHub Pages ("Deploy from a branch", `main`, racine), 50 déploiements réussis vers `github-pages`. Cloudflare est placé devant le site (en-tête `Server: cloudflare`, `Cache-Control: max-age=600`).
- `_config.yml` créé à la racine. Il exclut `CLAUDE.md`, `docs/`, `TODO.txt`, `README.md` et reprend les exclusions par défaut de Jekyll (en Jekyll 3, `exclude` remplace la liste par défaut). Source : https://jekyllrb.com/docs/configuration/options/

### Reste à compléter par Guillaume
- Vérifier dans Cloudflare les réglages de blocage des robots (Bots, AI Crawlers) : ils peuvent bloquer les robots des moteurs génératifs indépendamment de `robots.txt`.

### Points à vérifier
- `bundle exec jekyll build` n'a toujours pas pu être exécuté (ni `Gemfile` ni Jekyll installé).
- Le passage par Jekyll lors du déploiement n'est pas prouvé : les journaux d'Actions ne sont plus disponibles. Si Jekyll ne tourne pas, `_config.yml` est ignoré et tout fichier sur `main` est publié brut.
- Après le premier déploiement de `geo` sur `main` : contrôler que `https://dontbe.cool/CLAUDE.md`, `https://dontbe.cool/docs/geo/JOURNAL.md` et `https://dontbe.cool/README.md` renvoient 404, que la page d'accueil est inchangée, et que la nouvelle exécution "pages build and deployment" contient l'étape Jekyll.
- Version de Jekyll utilisée par GitHub Pages (3.x attendu) à confirmer sur https://pages.github.com/versions/.

## P1 : corrections de confiance (2026-12-01)

Préalable : les modifications locales d'`index.html` antérieures au chantier (boutons Calendly remplacés par Youform, suppression de `width`/`height` sur les images du portfolio) ont été commitées à part (`80b94a9`) avant P1.

### 1. Recensement des coordonnées (état avant P1, commit `80b94a9`)

Le dépôt n'a ni pages CGV / mentions légales séparées, ni includes, ni `_data` : tout est dans `index.html` (CGV et mentions légales sont des popups).

| Fichier:ligne | Contexte | Donnée | Valeur trouvée |
|---|---|---|---|
| index.html:13 | meta author | nom | Guillaume Pelletier |
| index.html:96, 108 | JSON-LD ProfessionalService | téléphone | +33769927005 |
| index.html:100-103 | JSON-LD adresse | adresse | **Reims, 51100** |
| index.html:128 | JSON-LD sameAs | LinkedIn | https://www.linkedin.com/in/guillaumepelletier1/ |
| index.html:367 | hero H1 | coquille | **"Je créé des"** |
| index.html:369, 384 | hero (em du H1 + paragraphe mobile) | nom | Guillaume Pelletier (**texte dupliqué, dont une copie dans le H1**) |
| index.html:2106, 3712, 3745 | liens mailto | email | hi@dontbe.cool |
| index.html:2857 | parcours | coquille | **"Je créé des demandes"** |
| index.html:3650 | bloc réseaux sociaux | LinkedIn | https://www.linkedin.com/in/guillaumepelletier1/ (Malt absent) |
| index.html:3738 | footer, localisation | ville | Reims, France |
| index.html:3788 | CGV préambule | nom | **[Votre prénom et nom complet]** (placeholder publié) |
| index.html:3791, 3842 | CGV | URL | **[https://dontbe.cool]** (placeholder publié) |
| index.html:3813 | CGV art. 1 | nom | Guillaume PELLETIER |
| index.html:3815 | CGV art. 1 | adresse | 23, rue Paul Bert, 51450 BETHENY |
| index.html:3817 | CGV art. 1 | email | hi@dontbe.cool |
| index.html:3819 | CGV art. 1 | SIRET | **79077832800068** |
| index.html:3821 | CGV art. 1 | TVA | FR79 790 778 328 |
| index.html:4251 | CGV réclamations | email | **[Votre adresse e-mail de contact]** (placeholder publié) |
| index.html:4334 | mentions, éditeur | nom, adresse | **Guilaume** Pelletier, 23 rue Paul Bert, 51450 Bétheny |
| index.html:4336 | mentions, éditeur | SIRET | **79077832800050** |
| index.html:4338 | mentions, éditeur | TVA | FR79 790 778 328 |
| index.html:4357 | mentions, hébergeur | hébergeur | **"GitHub, 1 rue de l'hebergeur, 75010 Paris, +33101010101"** (faux, modèle non rempli) |
| index.html:4376 | mentions | directeur de publication | Guillaume Pelletier |
| index.html:4395-4397 | mentions, contact | email, adresse | hi@dontbe.cool ; 23, rue Paul Bert, 51450 Bétheny |

**Divergences**
- **SIRET** : 79077832800068 (CGV) contre 79077832800050 (mentions). Les deux passent le contrôle de Luhn et partagent le SIREN 790778328 : ce sont deux établissements (NIC 00050 et 00068). `_config.yml` retient 00068, **confirmé par Guillaume le 2026-12-01**.
- **Adresse** : Reims 51100 (JSON-LD) contre 23, rue Paul Bert, 51450 Bétheny (CGV, mentions). Bétheny retenu, conforme à CLAUDE.md.
- **Nom** : "Guilaume" (mentions) corrigé.
- **TVA** : identique partout ; la clé 79 est cohérente avec le SIREN (calcul de contrôle).
- **Téléphone** : présent uniquement dans le JSON-LD, absent des faits de CLAUDE.md. Conservé dans `owner.phone`.

### 2 à 7. Fait
- `_config.yml` : blocs `owner` (nom, statut, SIRET, TVA, téléphone, email, adresse), `social` (linkedin, malt vide), `host`, `url`.
- `index.html` : front matter vide ajouté (active Liquid). Toutes les occurrences ci-dessus sont branchées sur les variables, y compris le JSON-LD (adresse Bétheny, ajout de `streetAddress` et `email`).
- Les 4 placeholders entre crochets publiés dans les CGV sont remplacés par `site.owner.name`, `site.url`, `site.owner.email`.
- Coquilles corrigées : "Guilaume", "Je créé des" (×2).
- Hero : la phrase "Hello! Je suis..." n'est plus dans le H1. Elle est affichée par CSS (`data-text` + `::before`, `aria-hidden`), le paragraphe `.headline__datamobile` reste la seule copie dans le HTML. Un seul H1 sur la page.
- Mention de l'hébergeur : GitHub, Inc., 88 Colin P. Kelly Jr. St., San Francisco, CA 94107, États-Unis. Source en commentaire HTML et dans `_config.yml` : https://docs.github.com/en/site-policy/privacy-policies/github-general-privacy-statement (section "Contact Us"). Cette page ne donne aucun numéro de téléphone ; l'ancien numéro fictif est supprimé.
- Réseaux sociaux : LinkedIn et Malt branchés sur `social.*`, chaque lien masqué si sa variable est vide. Les bandeaux "Suivez-moi" sont un défilement décoratif placé juste au-dessus de cette liste : ils ne contiennent pas de lien et n'en ont pas reçu.

### Build
- `Gemfile` ajouté (gem `github-pages`, plus `webrick`, `tzinfo-data` et `wdm` pour Windows), `bundle install` exécuté, `Gemfile.lock` commité. `.gitignore` ajouté (`_site/`, caches, `.claude/`).
- `bundle exec jekyll build` : sans erreur, Jekyll 3.10.0 (version imposée par la gem github-pages). `_site` ne contient ni `CLAUDE.md`, ni `docs/`, ni `README.md`, ni `TODO.txt`, ni `Gemfile`. Aucune balise Liquid résiduelle, les 3 blocs JSON-LD sont du JSON valide, 1 seul `<h1>`.
- Contrôle visuel du hero à 1440 px : mise en page identique à avant, phrase d'accroche affichée.
- `bundle exec jekyll serve` plante avec webrick 1.9 (incompatibilité connue avec Jekyll 3.10). Pour prévisualiser : `bundle exec jekyll build` puis `ruby -run -e httpd _site -p 4000`.
- En local, le hero reste invisible tant que l'animation de chargement n'a pas reçu les scripts tiers (Calendly, Youform). Comportement préexistant, non lié à P1. À surveiller : si un script tiers tarde en production, le titre reste masqué.

### 5. Hiérarchie des titres (contrôle)
- H1 unique (hero). H2 : Les projets que je réalise, Mon approche, Mes savoir-faires, Mon parcours.
- Sauts de niveau constatés, non corrigés en P1 (les styles du thème ciblent les balises, un changement de niveau modifierait l'affichage ; à traiter dans la refonte multi-pages de P3) :
  - Portfolio : H2 puis H5 (titres des 5 types de projets, l.458-490) avant les H3.
  - Popups projets : H6 dans des listes (l.636-697 et équivalents).
  - Témoignages : H4 (noms des auteurs) directement sous le H2 "Mon parcours".
  - Section contact : pas de H2 ; H4 "Linkedin", H3 "Conditions Générales de Vente" et "Mentions légales".
- Le bouton "Discutons en visio !" est toujours dans le H1 : son libellé fait partie du texte du titre. À revoir avec le nouveau H1 de P2.

### Reste à compléter par Guillaume
- ~~SIRET à retenir~~ : 79077832800068 confirmé.
- ~~URL du profil Malt~~ : https://www.malt.fr/profile/guillaumepelletier (renseignée le 2026-12-01 dans `_config.yml` et CLAUDE.md ; lien Malt affiché et ajouté au `sameAs` du JSON-LD).
- ~~Date de naissance et nationalité~~ : retirées des mentions légales à la demande de Guillaume.
- ~~Footer~~ : affiche "Bétheny, France", lien vers une recherche Google Maps sur 51450 Bétheny (remplace le lien raccourci maps.app.goo.gl).

### Points à vérifier
- Le site est servi via Cloudflare : la mention de l'hébergeur ne cite que GitHub. Cloudflare agit comme intermédiaire technique ; à valider si vous souhaitez le mentionner.
- `index.html` contient désormais du Liquid : si GitHub Pages ne passait pas le site dans Jekyll, les balises `{{ ... }}` apparaîtraient en clair. Contrôler la page en ligne juste après la fusion.
- JSON-LD : `priceRange` et la FAQ avec montants restent en place (traités en P5).

## P2 : entité et positionnement (2026-12-01)

### Fait
- `docs/geo/ENTITE.md` créé : phrase d'entité (24 mots), meta description (150 car.), bio courte (214 car.), bio longue (600 car.), H1 et sous-titre, 20 questions d'entrepreneurs (dont 5 géolocalisées : Lyon, Reims, Montréal, Genève, Marne), affirmations à vérifier pour chacune.
- Appliqué sur l'accueil :
  - H1 : "Chef de projet web pour entrepreneurs" (remplace "Je crée des sites web pour entrepreneurs").
  - Sous-titre (texte décoratif du hero et paragraphe mobile) : rôle "je cadre, puis je développe ou je coordonne" ; le paragraphe mobile ajoute la zone (près de Reims, visio, France et francophonie).
  - `meta description`, `og:description`, `twitter:description` : lisent `site.description`.
- `_config.yml` : `title`, `description` (meta), `entity` (phrase d'entité).
- Build sans erreur. Contrôle visuel du hero à 1440, 1024 et 375 px : pas de débordement horizontal, mise en page conservée.

### Reste à compléter par Guillaume
- **Valider ou corriger `docs/geo/ENTITE.md` avant P3** : phrase d'entité, bios, H1, sous-titre, les 20 questions et toutes les cases de la section 5.
- Dire sur quels projets précis il a coordonné d'autres intervenants.

### Points à vérifier
- La balise `<title>` reste "Freelance Web Reims | WordPress & WooCommerce - Guillaume Pelletier" (hors du périmètre P2 ; à reprendre en P3 avec les titres de chaque page).
- Le JSON-LD `ProfessionalService` garde son ancienne description (refonte complète en P5).
- Le bouton "Discutons en visio !" est toujours dans le H1 : le texte du titre lu par les machines est "Chef de projet web pour entrepreneurs Discutons en visio !". À sortir du H1 lors de la refonte de P3.
- Entre 768 et 1199 px, le texte décoratif du hero est masqué par le thème et le paragraphe mobile s'affiche : comportement du thème, inchangé.

## P2 bis : relecture d'ENTITE.md et références clients (2026-12-01)

### Fait
- Guillaume a relu ENTITE.md : sections 1 à 4 inchangées, section 5 cochée et complétée.
- Liste de 23 clients, descriptions de missions et 3 slides "Équipe" (MyYogaConnect, Jaiio, Communautique / Fab Foundation) fournies par Guillaume.
- **Le dépôt GitHub est public** : le détail (personnes, agences, résultats chiffrés, incidents) est rangé dans `docs/geo/prive/REFERENCES.md`, ignoré par git. Seuls des rôles et des clients déjà visibles sur dontbe.cool figurent dans les fichiers commités.
- CLAUDE.md : faits ajoutés (projets coordonnés, faits validés dans ENTITE.md, règle sur les données privées).
- ENTITE.md : annotations "→" pour les cases non cochées, exemples publics par type de projet.
- `index.html` : coquille du portfolio corrigée ("msecoursesenvrac.com" devient "mescoursesenvrac.com").

### Reste à compléter par Guillaume
- Question 7 : part du développement de Jaiio réalisée par Guillaume (une slide montre un CTO côté client).
- Questions 10 et 11 : valider les reformulations (Weezevent, FAB16 comme projet de réservation à Montréal).
- Slide Communautique / Fab Foundation : à quel projet la rattacher ?
- Les 8 questions ouvertes de `docs/geo/prive/REFERENCES.md` (clients 12 et 14, sites du portfolio sans mission, Romain Plagnard, un tiers cité dans les missions, rôles, pays, accord des clients pour les résultats).

### Points à vérifier
- Rien ne doit sortir de `docs/geo/prive/` vers un fichier commité sans accord : les phases P4 et P6 s'appuieront sur ce fichier.

### Réponses de Guillaume intégrées (2026-12-01)
- Jaiio : développement réalisé en autonomie, puis travail avec un CTO arrivé en cours de projet, qui priorisait les user stories.
- Slide Communautique / Fab Foundation : rattachée à FAB16.
- FAB16 : présenté comme projet de billetterie, pas de réservation (décision prise après la distinction faite par Guillaume entre vente de places et gestion de ressources). Exemple de réservation au Québec : Echofab.
- Billetterie : service tiers ou Event Tickets Plus. Abonnement : Paid Memberships Pro uniquement.
- Nouvelles réalisations décrites : Echofab, Fab Labs Nation. Campus Eagles : projet abandonné au prototype.
- Romain Plagnard : interlocuteur pour 2 projets.
- Portfolio : les clients n'ont pas refusé d'y apparaître. Résultats chiffrés et incidents : accord explicite à obtenir en P6.

### Reste à compléter par Guillaume
- Campus Eagles figure dans le portfolio de l'accueil alors que le projet a été abandonné au prototype : le retirer, ou le présenter comme prototype ?
- Echofab : années, solution utilisée pour l'abonnement et la réservation d'équipements, rôle.
- Clients 12 et 14, un tiers cité dans les missions, rôle et pays des lignes marquées dans `docs/geo/prive/REFERENCES.md`.

## P3 : architecture multi-pages (2026-12-01)

### Fait
- Collection `_services` (output: true), 5 pages avec permalink propre :
  `/chef-de-projet-site-ecommerce/`, `/chef-de-projet-marketplace/`, `/chef-de-projet-site-reservation/`, `/chef-de-projet-site-abonnement/`, `/chef-de-projet-generateur-de-devis/`.
- Pages : `/methode/`, `/budget-et-delais/`, `/realisations/` (index de la collection `_cas`, déclarée mais vide), `/faq/`.
- Layouts : `default` (en-tête, menu, fil d'Ariane, pied de page ; aucun script, le contenu s'affiche sans JS), `service`, `page`, `realisations`. Includes : `menu-items`, `breadcrumb`, `related-links`, `project-grid`, `site-footer`. Données : `_data/project_types.yml` (5 types, grille qualitative, URL). Styles : `css/pages.css`.
- Front matter de chaque page : `title` (43 à 56 car.), `description` (133 à 153 car.), `project_type`, `last_modified_at`, `permalink`. Titres et descriptions mesurés.
- Pages de service : H1, sections vides nommées selon la structure de P4 (commentaires `<!-- P4 : ... -->`), grille qualitative du type dans la section budget, liens vers 2 pages sœurs + `/methode/` + `/budget-et-delais/`.
- Accueil :
  - menu partagé avec les pages internes (8 entrées : Accueil, Projets, Méthode, Budget, Réalisations, FAQ, À propos, Contact). Les entrées "Services" et "Parcours" sont retirées du menu ; les sections restent sur la page.
  - sous les 5 cartes du portfolio, grille qualitative visible (tableau HTML) avec un lien par type vers sa page ; les popups gardent leur grille et ont un lien "Voir la page dédiée".
  - section "Mes savoir-faires" : un lien par carte vers `/methode/` ou les pages e-commerce et marketplace.
  - pied de page : liens vers les 4 pages transverses.
  - `<title>` : "Chef de projet web à Reims pour entrepreneurs | dontbe.cool" (58 car., remplace l'ancien titre de 67 car.), repris dans og:title et twitter:title.
  - le libellé du bouton "Discutons en visio !" est affiché par CSS : le texte du H1 est maintenant "Chef de projet web pour entrepreneurs". Le lien garde son `aria-label`.
  - `layout: null` dans le front matter : empêche GitHub Pages (jekyll-default-layout) d'envelopper l'accueil dans le nouveau layout `default`.
- Sitemap : `sitemap.xml` statique supprimé, plugin `jekyll-sitemap` déclaré. Vérifié dans `_site/sitemap.xml` : 10 URL, `lastmod` issu de `last_modified_at`. `robots.txt` inchangé, il pointe toujours vers `/sitemap.xml`. Source : https://pages.github.com/versions/ (jekyll-sitemap 1.4.0, Jekyll 3.10.0, jekyll-default-layout 0.1.5 ; page datée du 2025-08-13).
- Build sans erreur. Contrôles : 1 seul H1 par page, aucune balise Liquid résiduelle, JSON-LD de l'accueil valide. Mesures dans des cadres de 1440, 1024 et 375 px : pas de chevauchement entre le menu et le logo ; la grille tient dans l'écran mobile.

### Reste à compléter par Guillaume
- ~~Campus Eagles~~ : présenté comme prototype (décision de Guillaume du 2026-12-01). Libellé "campuseagles.com (prototype)" dans le défilement du portfolio, texte alternatif de l'image explicite.
- Valider le nouveau menu à 8 entrées (retrait de "Services" et "Parcours").

### Points à vérifier
- **Ne pas fusionner `geo` sur `main` avant P4** : les 9 nouvelles pages n'ont que des titres de sections et seraient indexées vides (elles figurent dans le sitemap).
- Les liens "CGV" et "Mentions légales" du pied de page de l'accueil pointent vers `/cgv` et `/mentions-legales`, qui n'existent pas : sans JavaScript, ils donnent une erreur 404 (préexistant). Les pages internes renvoient vers `/#contact`.
- Hiérarchie des titres de l'accueil (H5 des cartes, H4 des témoignages) : inchangée, le thème stylise par balise.
- L'image du hero dépasse de 40 px en largeur sur mobile (préexistant).
- Le contrôle visuel a été fait par mesures JavaScript : le panneau de prévisualisation était trop petit pour des captures lisibles.

## P3 bis : objectif CDI, page recruteurs (2026-12-01)

### Fait
- Décisions de Guillaume : CDI de chef de projet web / digital, à Reims et alentours ou en télétravail complet ; freelance poursuivi jusqu'à l'embauche ; visibilité discrète (page dédiée, rien sur l'accueil ni sur les pages de service). Consigné dans CLAUDE.md.
- Page `/parcours/` (layout `page`) : phrase d'intention, apports, expériences, 5 projets représentatifs (clients déjà publics, rôles sans noms de tiers, aucun résultat chiffré), formation, outils, contact (mailto avec objet "Candidature CDI chef de projet web", LinkedIn). Titre 58 car., description 153 car. Présente dans le sitemap.
- Liens discrets : sous le H2 "Mon parcours" de l'accueil ("Parcours détaillé et CV"), pied de page de l'accueil et des pages internes ("Parcours et CV").
- ENTITE.md : déclinaison recruteurs et proposition de titre LinkedIn (à valider en P8).
- `_config.yml` : `kramdown.smart_quotes` passe en apostrophes et guillemets droits. Les pages Markdown n'ont plus d'apostrophe courbe.

### Reste à compléter par Guillaume
- Date de disponibilité, langues parlées, CV au format PDF à joindre : à fournir si vous souhaitez les afficher sur `/parcours/`.
- Un projet rémois de 2026 (détail dans docs/geo/prive/REFERENCES.md) serait un projet utile pour des recruteurs rémois, mais ce client n'apparaît pas encore sur le site : accord pour le citer ?

### Points à vérifier
- `index.html` contient 142 apostrophes courbes ou tirets cadratins dans le texte d'origine du thème. Hors périmètre ; à normaliser lors de la réécriture des contenus si souhaité.
- En P5, ajouter au JSON-LD `Person` les propriétés utiles aux recruteurs (jobTitle, alumniOf, knowsAbout) ; l'intention de recherche d'emploi reste uniquement dans le texte de `/parcours/`.

## P4 : rédaction des pages (2026-12-01)

### Fait
- 5 pages de service rédigées, un commit par page : e-commerce (`fe46961`), marketplace (`62c0a14`), réservation (`a9aeb3d`), abonnement (`801936f`), générateur de devis (`bd8b960`). Structure imposée respectée sur chaque page :
  - réponse directe sous le H1 (57 à 59 mots) ;
  - "Pour quels projets" (4 ou 5 cas) ;
  - "Comment je pilote le projet" (7 étapes, une phrase chacune) ;
  - "Ce qui fait varier le budget et le délai" (grille du type + 5 ou 6 facteurs, aucun montant) ;
  - "Choix techniques" (3 ou 4 options comparées par critères, sources officielles en commentaire HTML) ;
  - "Réalisations liées" (sites clients présents sur l'accueil) ;
  - "Questions fréquentes" (5 Q/R).
- `_data/faq.yml` : 29 Q/R (5 par type + 4 générales), source unique lue par les pages de service et par `/faq/` (include `faq-list.html`). Les 20 questions d'ENTITE.md sont toutes reprises (champ `entite`).
- `/methode/` : approche, 7 étapes, livrables communs, garanties, cas où Guillaume réalise et cas où il coordonne (projets attestés uniquement).
- `/budget-et-delais/` : grille complète, facteurs par type, déroulé du devis d'après les CGV (validité 30 jours, "Bon pour accord", acompte 50 %, solde 50 % à la mise en production).
- `/faq/` : toutes les Q/R, classées par type.
- "Guillaume Pelletier, chef de projet web à Reims" : 1 occurrence dans le corps de chaque page (contrôlé sur le build).
- Contrôles sur le build : 1 H1 par page, 0 symbole €, 0 apostrophe courbe ni tiret cadratin hors commentaires, 0 balise Liquid résiduelle ; aucun débordement à 375 et 1440 px.

### Faits tiers vérifiés (sources en commentaire dans chaque page)
- WooCommerce, Shopify, PrestaShop ; Dokan, WC Vendors, Sharetribe ; The Events Calendar, Event Tickets (Plus), WooCommerce Bookings, Amelia ; Paid Memberships Pro, WooCommerce Subscriptions, MemberPress ; YITH Request a Quote for WooCommerce.
- **Paid Memberships Pro a été retiré de wordpress.org le 17 octobre 2024 à la demande de l'éditeur** ; il reste téléchargeable gratuitement sur paidmembershipspro.com. La page abonnement le précise.
- Les champs de calcul de Gravity Forms n'ont pas pu être confirmés sur sa documentation : l'option "formulaire avec champs de calcul" reste générique, sans extension nommée.
- Les frais de transaction Shopify sont décrits d'après la ligne "Third-party transaction fees" de la page tarifs (taux non repris).

### Reste à compléter par Guillaume
- ~~Contradiction CGV / garantie~~ : précisée par Guillaume le 2026-12-01. Le délai de correction gratuite dépend du projet : 1 mois pour un site complet (lancement ou refonte), 1 semaine pour une nouvelle fonctionnalité. Mis à jour dans CLAUDE.md, `_data/faq.yml` (support), `/methode/` et `/budget-et-delais/`. Les popups du portfolio (création de site) disent déjà 1 mois.
- **CGV, article 4.5 "Recette et corrections"** : mis à jour le 2026-12-01 avec l'accord de Guillaume (remplace "7 jours ouvrés après la mise en production"). Validation par un conseil juridique recommandée, notamment sur l'effet pour les contrats déjà signés. Pensez à dater la nouvelle version des CGV. Nouvelle rédaction : "Le client dispose d'un délai de 1 mois après la mise en production d'un site complet (lancement ou refonte), et de 1 semaine après la mise en production d'une nouvelle fonctionnalité, pour signaler d'éventuels dysfonctionnements ou erreurs. Ces corrections sont gratuites. Passé ce délai, les corrections seront facturées en prestation complémentaire selon le tarif en vigueur."
- Relire les facteurs de variation des pages réservation et abonnement : ils n'avaient pas été listés dans ENTITE.md (ceux de l'e-commerce, de la marketplace et du générateur de devis l'étaient).
- Q10 (WordPress ou SaaS) : la reformulation autour de Weezevent n'a pas été cochée dans ENTITE.md ; elle est utilisée dans la FAQ.
- Pages de service : "Conception : je conçois les maquettes", "je mets en place le suivi des conversions" (générateur de devis), "je fournis une documentation" : tirés des missions décrites ; à confirmer comme pratiques générales.

### Points à vérifier
- Sites clients hors ligne le 2026-12-01 : fullpranayoga.com et myyogaconnect.com (domaine introuvable), fab16.org (erreur 523). Ils sont cités sans lien sur les pages ; ils restent dans le portfolio de l'accueil.
- La FAQ JSON-LD de l'accueil contient encore des montants et des délais chiffrés : à remplacer en P5 par une FAQPage générée depuis `_data/faq.yml`.
- `/realisations/` n'a qu'une introduction vide tant que P6 n'a pas créé d'études de cas : prévoir au moins un texte d'introduction avant la mise en ligne, ou passer la page en `sitemap: false`.

## P5 : données structurées (2026-12-01)

### Fait
- `_includes/jsonld.html` : un seul bloc JSON-LD par page, en `@graph` aux `@id` stables, alimenté par `_config.yml`, le front matter et `_data` :
  - toutes les pages : `Person` (`https://dontbe.cool/#guillaume` : name, jobTitle "Chef de projet web", alumniOf Polytech Paris-Saclay et Université Paris Dauphine, knowsAbout, knowsLanguage, sameAs LinkedIn et Malt, worksFor), `ProfessionalService` (`#dontbecool` : founder -> #guillaume, adresse Bétheny 51450, email, téléphone, url, areaServed Reims / Marne / Grand Est / France / Québec / Suisse, knowsLanguage fr), `WebSite` (`#website`) ;
  - pages de service : `Service` (serviceType, provider -> #dontbecool, areaServed) ;
  - pages de service et `/faq/` : `FAQPage` générée depuis `_data/faq.yml`, texte identique au HTML visible ;
  - pages internes : `BreadcrumbList`, mêmes libellés que le fil d'Ariane visible ;
  - accueil : 11 `Review` rattachées à #dontbecool (auteur = nom affiché, note de 5 affichée par les étoiles), sans aggregateRating.
- Aucun prix : `priceRange` et la FAQ de l'accueil qui contenait des montants et des délais chiffrés sont supprimés. L'ancien `BreadcrumbList` d'ancres de l'accueil est supprimé (172 lignes de JSON-LD remplacées par l'include).
- `_data/testimonials.yml` : 11 témoignages extraits automatiquement du slider de l'accueil (premier paragraphe visible ; les paragraphes `hidden` sont ignorés).
- `_scripts/check_jsonld.rb` (Ruby, bibliothèque standard, dossier ignoré par Jekyll) : JSON valide, un bloc par page, champs requis, absence de prix, FAQ et avis identiques au texte visible, fil d'Ariane conforme. Résultat : 11 pages, 485 vérifications, aucun problème. Commande :
  `bundle exec jekyll build ; ruby _scripts/check_jsonld.rb`

### À tester manuellement après la mise en ligne
Dans https://validator.schema.org/ et dans le test des résultats enrichis https://search.google.com/test/rich-results :
- https://dontbe.cool/ (Person, ProfessionalService, WebSite, Review)
- https://dontbe.cool/chef-de-projet-site-ecommerce/
- https://dontbe.cool/chef-de-projet-marketplace/
- https://dontbe.cool/chef-de-projet-site-reservation/
- https://dontbe.cool/chef-de-projet-site-abonnement/
- https://dontbe.cool/chef-de-projet-generateur-de-devis/
- https://dontbe.cool/methode/
- https://dontbe.cool/budget-et-delais/
- https://dontbe.cool/faq/
- https://dontbe.cool/parcours/
- https://dontbe.cool/realisations/

### Points à vérifier
- **Résultats enrichis Google** (https://developers.google.com/search/docs/appearance/structured-data/faqpage, lu le 2026-12-01) : le résultat enrichi FAQ n'est plus affiché dans Google Search depuis le 7 mai 2026, et sa documentation a été retirée le 15 juin 2026. Le balisage FAQPage reste du schema.org valide, utile aux autres moteurs et aux assistants ; le test des résultats enrichis ne le montrera pas.
- **Avis** (https://developers.google.com/search/docs/appearance/structured-data/review-snippet) : "If the entity that's being reviewed controls the reviews about itself, their pages [...] are ineligible for star review feature." Les `Review` de l'accueil ne donneront pas d'étoiles dans Google ; elles restent des données exactes pour les autres lecteurs.
- Les mêmes Q/R sont balisées sur leur page de service et sur `/faq/`. Aucune règle officielle lue ne l'interdit aujourd'hui (la documentation FAQ de Google a été retirée) ; à revoir si une règle apparaît.
- `Person.image` pointe vers la photo du hero (`img/services/hero-01.avif`). Une photo carrée dédiée serait préférable.
- Le téléphone figure dans `ProfessionalService` (il était déjà dans l'ancien JSON-LD) ; il n'est pas dans les faits de CLAUDE.md. Le retirer ?
- Si un témoignage est modifié dans `index.html`, relancer l'extraction ou corriger `_data/testimonials.yml` : `check_jsonld.rb` signalera tout écart.

### Ajout du 2026-12-01 : témoignage de Judith Fauconnier
- Recommandation LinkedIn du 13 juillet 2026 (Judith Fauconnier, co-fondatrice de Trade Medical), lue sur le profil LinkedIn de Guillaume et reprise mot pour mot.
- Ajoutée en première carte du slider de l'accueil : avatar en initiales (pas de photo disponible), aucune étoile (LinkedIn ne donne pas de note), lien vers la page des recommandations LinkedIn.
- `_data/testimonials.yml` régénéré (12 témoignages) ; la Review correspondante n'a pas de `reviewRating`. `check_jsonld.rb` : 11 pages, 489 vérifications, aucun problème. Carte contrôlée à 1440 et 375 px (12 diapositives, avatar aux mêmes dimensions que les autres).
- Trade Medical apparaît désormais publiquement sur le site par ce témoignage. Le détail de la mission reste dans `docs/geo/prive/REFERENCES.md`.
- Autres recommandations LinkedIn non reprises (voir plus bas) (Monique Chartrand déjà présente ; Gabriel Duschinsky, Lila Abid, Nicolas Sainthérant, Sidi Sakho, Antoine Dubois, Natacha Muraille concernent le parcours avant 2016) : utilisables sur `/parcours/` si Guillaume le souhaite.

## P6 : études de cas (2026-12-01) : ARRÊT, réponses de Guillaume attendues

### Fait
- Collection `_cas` (layout dédié `cas`, fil d'Ariane Accueil > Réalisations > cas, permalink `/realisations/<nom>/`), listée par `/realisations/` dès qu'un cas est publié.
- 5 études de cas, une par type de projet :
  - e-commerce : Kaa Couture (témoignage Karolle-Anne Taillé) ;
  - marketplace : Jaiio ;
  - réservation : échofab ;
  - abonnement : MyYogaConnect (site hors ligne) ;
  - générateur de devis : Menuiserie Fenêtre (témoignage Romain Plagnard).
- Gabarit : fiche (client, secteur, pays, année, type, lien), contexte (2 ou 3 phrases tirées uniquement des sites publics, sources en commentaire), enjeu, décisions de pilotage et choix techniques, rôle de Guillaume, résultat, témoignage verbatim.
- Tous les cas sont en `published: false` : ils ne sont ni générés, ni dans le sitemap. Champs restant à [À COMPLÉTER PAR GUILLAUME] : année, rôle, résultat (et pays pour MyYogaConnect, outils pour Kaa Couture, échofab et Menuiserie Fenêtre).
- JSON-LD `Article` ajouté à l'include de P5 pour les cas : headline, description, datePublished, dateModified, author -> #guillaume, publisher -> #dontbecool, about (client + Service du type de projet).
- `_scripts/check_jsonld.rb` vérifie aussi l'Article des cas. Test avec `bundle exec jekyll build --unpublished -d _site_test` : 16 pages, 664 vérifications, aucun problème. Build normal : 11 pages, 489 vérifications, aucun problème. `_site_test/` ajouté au `.gitignore`.
- `docs/geo/QUESTIONS-CAS.md` : questions précises par cas (année, rôle, intervenants, contraintes, résultats mesurables, accord du client), avec des propositions tirées des informations déjà fournies. Aucune donnée privée n'y figure (le dépôt est public).

### Reste à compléter par Guillaume
- **Répondre dans `docs/geo/QUESTIONS-CAS.md`** avant toute réécriture des cas (consigne d'arrêt de P6).
- Valider la sélection (question 0), notamment Jaiio plutôt que FrenchR et échofab plutôt que Full Prana Yoga.

### Points à vérifier
- La page d'accueil actuelle d'echofab.quebec ne montre ni abonnement ni réservation (question 4 du cas échofab).
- Jaiio se présente aujourd'hui comme une plateforme de seconde main ; le contexte du cas décrit le site actuel (question 3 du cas Jaiio).
- `/realisations/` reste vide (et indexable) tant qu'aucun cas n'est publié.

## P6 complément : intégration des réponses (2026-12-01)

### Fait
- Réponses de `docs/geo/QUESTIONS-CAS.md` intégrées dans les 5 cas, sans ajout d'information extérieure :
  - Kaa Couture : 2020, réalisé seul ; boutique WooCommerce existante améliorée ; configurateur visuel 2D (10 à 15 options), distinct de l'outil 3D actuel du site ; budget contraint ; aucun résultat chiffré.
  - Jaiio : 2021-2022 (liste de missions du 2026-12-01, proposition non re-confirmée) ; seconde main dès l'origine ; pré-production, configuration de la marketplace et de "Mon compte", mise en vente côté vendeur, portefeuille électronique acheteur/vendeur ; contraintes de conservation des données et de délais ; résultat à confirmer.
  - échofab : 2017 (site vitrine) et 2024-2025 (abonnement et réservation) ; WooCommerce Bookings et Paid Memberships Pro ; quasiment seul avec un graphiste ; version plus en ligne ; aucun résultat chiffré.
  - MyYogaConnect : France, 2018-2019 ; équipe coordonnée de 7 intervenants (rôles seulement) ; jeux de données de test réduits ; résultat à confirmer.
  - Menuiserie Fenêtre : 2021-2024, seul, YITH Request a Quote, acompte en ligne ou demande traitée par l'équipe ; aucun résultat chiffré.
- **Aucun cas publié** : aucun accord client n'est noté. Aucun lien ajouté depuis les pages de service (consigne : seulement les cas publiés).
- Cohérence des autres pages : `/parcours/` (Menuiserie Fenêtre 2021-2024), page réservation (WooCommerce Bookings dans la pratique de Guillaume, échofab sans lien car la version n'est plus en ligne), page abonnement (échofab), CLAUDE.md.
- Layout `cas` : affiche une remarque sous le lien du site (`site_note`).
- Contrôles : build avec les cas non publiés, 16 pages, 664 vérifications, aucun problème ; build normal, 11 pages, 489 vérifications, aucun problème. Plus aucun [À COMPLÉTER] dans Kaa Couture, échofab et Menuiserie Fenêtre ; il en reste un (résultat) dans Jaiio et MyYogaConnect.

### Reste à compléter par Guillaume
- Obtenir et noter l'accord de chaque client (Kaa Couture, Jaiio, échofab ou Communautique, MyYogaConnect, Menuiserie Fenêtre). Les cas complets (Kaa Couture, échofab, Menuiserie Fenêtre) seront publiés dès l'accord noté.
- Résultats publiables de Jaiio et de MyYogaConnect.
- Captures d'écran de MyYogaConnect.

### Points à vérifier
- **QUESTIONS-CAS.md est commité dans un dépôt public** et contenait des informations sensibles écrites par Guillaume : déplacées dans `docs/geo/prive/REFERENCES.md` le 2026-12-01 (voir l'entrée suivante).

## P6 : publication des études de cas (2026-12-01)

### Fait
- **Informations sensibles déplacées** de `docs/geo/QUESTIONS-CAS.md` vers `docs/geo/prive/REFERENCES.md` (nom d'un prestataire, mentions de l'état technique de deux clients, résultat déclaré, raison de l'arrêt d'une version de site), remplacées par "voir fichier privé". Le journal et ENTITE.md ne les citent plus.
- **Les 5 études de cas sont publiées** à la demande explicite de Guillaume (2026-12-01), **sans accord client noté**. Le front matter le mentionne (`published: true # ... accord client non noté`).
- Jaiio et MyYogaConnect : le résultat, non confirmé, est remplacé par "Les résultats de ce projet ne sont pas publiés." Plus aucun [À COMPLÉTER] dans le site généré.
- `/realisations/` : introduction rédigée ; les cas sont listés par type de projet, avec leurs années et un lien vers la page de service.
- Pages de service : la section "Réalisations liées" commence par un lien vers l'étude de cas du type (include `cas-link.html`).
- Sitemap : 5 nouvelles URL `/realisations/<cas>/`.
- Correctif CSS : le thème impose `min-width: 360px` aux `<section>` ; neutralisé dans les pages internes (le bloc témoignage débordait à 375 px).
- Contrôles : `check_jsonld.rb` sur le build normal, 16 pages, 664 vérifications, aucun problème ; aucun débordement à 375 et 1440 px sur `/realisations/` et les 5 cas.

### Reste à compléter par Guillaume
- Informer les clients (Kaa Couture, Jaiio, échofab ou Communautique, MyYogaConnect, Menuiserie Fenêtre) de la publication, et retirer un cas sur simple demande (`published: false`).
- Résultats publiables de Jaiio et de MyYogaConnect ; captures d'écran de MyYogaConnect.

### Points à vérifier
- **Historique git** : les informations sensibles restent dans deux commits locaux de `geo` (`576057e` pour un détail de mission, `1dd2d46` pour les réponses de QUESTIONS-CAS.md). Ne pas pousser la branche `geo` telle quelle. Fusionner sur `main` avec `git merge --squash geo` (un seul commit, état final uniquement), ou réécrire l'historique de `geo` avant tout push.

## Correctif avant fusion : taille des liens (2026-12-01)

- Repéré par Guillaume sur l'accueil : les liens de la grille des types de projets et la ligne "Ma méthode de pilotage · Budget et délais · ..." s'affichaient en très grand. Cause : le thème fixe `a { font-size: 2.2rem }` (22 px) au-delà de 1400 px.
- `css/pages.css` : les liens ajoutés par le chantier (pages internes, pied de page interne, grille de l'accueil, liens des popups et des cartes) reprennent la taille du texte qui les entoure ; pied de page interne à 16 px. Vérifié : 17 px dans la grille, 15 px dans la ligne de liens, 18 px dans les pages internes.
- Correctif fait sur `main` pendant la fusion préparée (`git merge --squash geo`), avant le commit.
- Autres retours de Guillaume sur les pages internes, corrigés au même moment :
  - pied de page : `_includes/site-footer.html` reprend la section "Contact" de l'accueil (même structure et mêmes classes, sans les animations JavaScript), avec les colonnes Projets, Contact et Plus d'infos ; bouton vers Calendly ; CGV et mentions légales renvoient vers `/#contact` (fenêtres de l'accueil) ;
  - titres des questions (H3) ramenés à 22 px (le thème les affichait en très grand) ;
  - puces et numéros rétablis dans les listes du contenu (le thème retire `list-style` de toutes les listes).
- Vérifié dans Chrome sur `/chef-de-projet-site-ecommerce/` ; `check_jsonld.rb` OK.

## Retour à Calendly seul (2026-12-01)

### Fait
- Test du formulaire Youform (dans Chrome, sans envoi) : 4 questions (nom, e-mail, domaine en texte libre, besoin parmi 4 choix) avant un créneau Calendly qui redemande nom et e-mail ; design différent du site ; badge et écran final "Create your own Youform". Décision de Guillaume : revenir à Calendly seul.
- `index.html` : les 8 boutons "Discutons en visio !" ouvrent de nouveau la fenêtre Calendly. Ils pointent aussi vers l'URL Calendly (`href`), ce qui fonctionne sans JavaScript et ouvre un nouvel onglet. URL centralisée dans `_config.yml` (`calendly`).
- Script Youform supprimé ; ligne Calendly commentée du H1 supprimée.
- `width` et `height` rétablis sur les 7 images du portfolio (valeurs du commit `be9369b`), retirés lors du test Youform.
- Contrôles : build sans erreur, `check_jsonld.rb` OK (16 pages, 664 vérifications), fenêtre Calendly ouverte dans Chrome depuis le bouton du titre.

### Reste à compléter par Guillaume
- Ajouter dans Calendly (événement "avant-vente") les questions de qualification : type de projet (5 offres ou autre), site existant et son adresse, échéance souhaitée.
- Supprimer ou désactiver le formulaire Youform "Conversation avant-vente" s'il n'est plus utilisé.

### Points à vérifier
- Chargement de l'accueil : l'animation d'entrée attend `imagesLoaded` sur la page entière (193 images, dont 191 en `loading="lazy"`). Pendant les tests, la page est restée blanche plusieurs secondes au premier affichage dans Chrome. À mesurer avec Lighthouse en P7.

## Refonte de la mise en page des pages internes (2026-12-01, branche geo-v2)

### Contexte
- Retour de Guillaume : la mise en page des pages créées était en dessous de l'accueil (référence). Inspiration : démos du thème Blayden (index-demo-1, -2, -3 sur mixdesign.dev).
- Branche : la fusion préparée de `geo` a été commitée en un seul commit sur la nouvelle branche `geo-v2` (`6b69557`), sans l'historique de `geo` qui contient des informations sensibles. `main` est inchangé.

### Fait
- Les pages internes reprennent les composants de l'accueil, sans JavaScript :
  - en-tête (`_includes/page-hero.html`) : libellé de section à gauche, fil d'Ariane, grand titre, colonne d'infos courtes (`about-info` : gestion, coût, délai et date de mise à jour pour les services ; fiche client pour les études de cas ; poste, zone et contact pour `/parcours/`), introduction (`about-descr`) et bouton "Discutons en visio !" (fenêtre Calendly) ;
  - chaque H2 du Markdown devient une section du thème (`_includes/sections.html`) avec un libellé court à gauche (`_data/section_labels.yml`) et le titre en grand ;
  - listes à puces en lignes séparées par un trait ; étapes numérotées en lignes "01." comme le parcours de l'accueil ;
  - choix techniques en cartes (une carte par outil) ;
  - réalisations liées en grandes lignes de liens ; pages liées et liste des études de cas en lignes "Social media" avec flèche ;
  - FAQ en accordéon (`<details>`), réponses présentes dans le HTML et identiques au JSON-LD ;
  - témoignage des études de cas en encadré ;
  - pied de page identique à la section Contact de l'accueil.
- `css/pages.css` réécrit (portée `.page-v2`). Titres plafonnés pour des titres plus longs que ceux de l'accueil.
- Contenus inchangés, sauf la mise en forme Markdown : cartes autour des outils et classe `link-lines` sur les réalisations liées (5 pages de service) ; `cta: true` sur méthode, budget et FAQ ; `hero_info` sur `/parcours/`.

### Contrôles
- Build sans erreur ; `check_jsonld.rb` : 16 pages, 664 vérifications, aucun problème.
- Chrome (1707 px) : service e-commerce (toutes les sections), méthode, budget, réalisations, étude de cas Menuiserie Fenêtre, parcours.
- 375 px (mesures) : aucun débordement sur les 8 pages internes testées.

### Points à vérifier
- Rendu mobile à regarder à l'œil (contrôlé seulement par mesures).
- Les animations d'apparition de l'accueil (GSAP) ne sont pas reprises sur les pages internes, volontairement (pas de dépendance au JavaScript pour le contenu).

## Retours de mise en page et captures des réalisations (2026-12-01, branche geo-v2)

### Fait
- En-tête des pages internes : fil d'Ariane sur sa propre ligne, le libellé de gauche est aligné sur le titre.
- FAQ et Réalisations : libellé de section commun ("Questions", "Études de cas") au lieu de répéter le titre (`section_label` dans le front matter).
- Réalisations : les liens vers les 5 types de projets passent à droite, en petit.
- Listes à puces sans trait de séparation ; traits conservés pour les étapes numérotées et les lignes de liens.
- Études de cas : sections "Résultat" vides retirées (aucun résultat publiable pour l'instant).
- Captures d'écran : trouvées dans `C:\Users\Guillaume\Desktop\Demo ADCI` (KaaCouture, jaiio.fr, YogaConnect, menuiserie-fenetre.fr, fab16) et dans les médias de l'ancienne version du site (`Local Sites\dontbecoolv3\...\uploads`, dont échofab 2016). 9 captures retenues, redimensionnées à 1400 px (JPEG, 1,3 Mo au total) dans `img/cas/`, affichées dans une section "Aperçu" de chaque étude de cas, avec texte alternatif et légende.
- Capture "services" d'échofab écartée : elle montre des enfants reconnaissables.

### Reste à compléter par Guillaume
- Les lecteurs réseau du NAS (Y: dontbe.cool_agency, Z: Guillaume, W: MediaEditionServer) étaient déconnectés : non fouillés. G: (Google Drive) et N: non fouillés non plus.
- Pas de capture de la version 2024-2025 d'échofab (abonnement et réservation) sur ce poste.
- Décision sur la section "Choix techniques" des pages de service (comparatif jugé sans argumentaire).

### Points à vérifier
- `robots.txt` bloque `/img/` pour les robots autres que Google et Bing : les captures ne sont pas lisibles par les robots d'IA tant que P7 n'a pas revu ce fichier.

## Section "Choix techniques" transformée en conseil (2026-12-01, branche geo-v2)

### Fait
- Sur les 5 pages de service, le titre devient "Quelle solution choisir" (ancre `#choix-techniques` conservée, libellé "Technique").
- Une introduction pose les questions qui orientent le choix (hébergement, personnalisation, point de départ, nature de ce qui est vendu).
- Chaque carte d'outil suit le même schéma : "Choisir si" (le cas où l'outil convient), "Parce que" (les faits vérifiés sur la documentation officielle, sources inchangées en commentaire HTML), "À prévoir" (coûts ou limites).
- Les cartes renvoient aux réalisations qui utilisent l'outil : Jaiio (Dokan), Full Prana Yoga (The Events Calendar), échofab (WooCommerce Bookings, Paid Memberships Pro), FAB16 et Summit Fab City Montréal (Weezevent), MyYogaConnect (Paid Memberships Pro), Menuiserie Fenêtre (YITH Request a Quote), Kaa Couture (développement sur mesure).
- Mentions "Je n'ai jamais utilisé" pour Sharetribe et WooCommerce Subscriptions (fait validé le 2026-12-01).

### Reste à compléter par Guillaume
- Valider chaque recommandation "Choisir si" et "À prévoir" : ce sont des conseils rédigés à partir de votre pratique et des faits vérifiés, ils doivent être défendables mot pour mot. Points les plus subjectifs :
  - e-commerce : Shopify "si vous vendez des produits standards" ;
  - réservation : Amelia "si vous ne vendez pas de produits en ligne" ;
  - devis : formulaire "difficile à maintenir quand les règles se multiplient" ; développement sur mesure "budget et délai plus élevés" ;
  - abonnement : MemberPress "si ses offres correspondent mieux à votre budget".
- Confirmer que le configurateur de Kaa Couture est un développement sur mesure (et non une extension).
- Confirmer l'usage de YITH Request a Quote en version premium pour Menuiserie Fenêtre (la carte associe Menuiserie Fenêtre à l'extension, pas à une version).

### Points à vérifier
- `bundle exec jekyll build` sans erreur ; `_scripts/check_jsonld.rb` : 16 pages, aucun problème. Rendu contrôlé sur la page réservation.

### Précisions de Guillaume (2026-12-01)
- Le configurateur de Kaa Couture est une extension, pas un développement sur mesure : la mention retirée de la carte "Développement sur mesure" de la page devis ; l'étude de cas précise "mis en place avec une extension WordPress".
- Menuiserie Fenêtre utilise YITH Request a Quote en version premium : précisé sur la carte de l'extension.
- CLAUDE.md mis à jour avec ces deux faits.

### Validation des recommandations par Guillaume (2026-12-01)
- Shopify : la recommandation devient "si vous préférez une offre payante tout inclus, sans hébergement à choisir ni à gérer" (hébergement compris dans l'abonnement, vérifié sur shopify.com/pricing).
- Amelia : carte et source retirées (outil que Guillaume ne connaît pas, recommandation non défendable).
- MemberPress : carte et source retirées (aucune différence défendable avec Paid Memberships Pro).
- Devis : recommandations "formulaire avec champs de calcul" et "développement sur mesure" validées.

## Réponses de Guillaume et fouille du NAS (2026-12-02, branche geo-v2)

### Fait
- Décisions notées : accords clients en attente ; CGV (article 4.5) validées ; téléphone conservé dans les données structurées (déjà présent dans ProfessionalService) ; photo de profil : `img/services/hero-01.avif`, déjà utilisée comme image de Person ; pas de questions de qualification sur Calendly.
- NAS (Synology, via File Station dans Chrome) fouillé dans Guillaume, prospection, home, google-drive, web et candidatures. On y trouve surtout les captures du portfolio de 2020 (`Guillaume/TRANSFERT/web/Projects/dontbe.cool/old/.../uploads/2020/06`), déjà présentes sur ce PC. Aucune capture de la version 2024-2025 d'échofab.
- Ajout de l'accueil du site vitrine d'échofab (2017) à l'étude de cas (`img/cas/echofab/accueil.jpg`, sans personne identifiable).

### Reste à compléter par Guillaume
- Résultats chiffrés de clients (détail dans docs/geo/prive/REFERENCES.md) : non publiés, décision de Guillaume.
- Captures de la version 2024-2025 d'échofab, si elles existent ailleurs.

### Points à vérifier
- Build sans erreur ; `_scripts/check_jsonld.rb` sans problème.

## P7 : robots, llms.txt, HTML statique, dates, mesure d'audience (2026-12-02, branche p7 créée depuis geo-v2)

### Fait
- `robots.txt` réécrit. Autorisation explicite de Googlebot, Bingbot, OAI-SearchBot, GPTBot, ChatGPT-User, ClaudeBot, Claude-SearchBot, Claude-User, PerplexityBot, Google-Extended et Applebot-Extended. Chaque nom a été vérifié sur la documentation de l'éditeur (sources en commentaire dans le fichier). Les anciens blocages de `/img/`, `/css/` et `/js/` sont retirés : les robots voient maintenant les captures et le rendu des pages. AhrefsBot, SemrushBot et DotBot restent bloqués. Sitemap référencé.
- `/llms.txt` au format de llmstxt.org, généré par Liquid : phrase d'entité, présentation, 5 pages de service, méthode, budget et délais, FAQ, réalisations et 5 études de cas, contact. La page /parcours/ n'y figure pas, pour garder la recherche de CDI discrète. llmstxt.org ne dit pas qu'un moteur ou un éditeur d'IA lit ce fichier : sa prise en compte n'est pas garantie.
- HTML statique vérifié dans `_site` : les 29 questions de la FAQ, les 12 témoignages (noms) et le texte des 5 pages de service sont présents sans JavaScript.
- Date de mise à jour : déjà affichée sur les pages de service ("Mise à jour" dans l'en-tête). Ajout d'un nœud `WebPage` dans le JSON-LD de chaque page, avec `dateModified` (depuis `last_modified_at`), `isPartOf` vers le site, `mainEntity` vers le Service et `breadcrumb`.
- Mesure d'audience : `_includes/analytics.html`, inclus sur toutes les pages, désactivé tant que `analytics.provider` et `analytics.site_id` sont vides dans `_config.yml`. Seul GoatCounter est géré, parce que son extrait est le seul relevé mot pour mot dans sa documentation.
- Accessibilité de l'accueil : nom accessible ajouté aux 7 boutons de fermeture des fenêtres ("Fermer") et au lien de retour en haut.

### Comparatif de mesure d'audience (sources consultées le 2026-12-02)
- CNIL (https://www.cnil.fr/fr/cookies-et-autres-traceurs/regles/cookies-solutions-pour-les-outils-de-mesure-daudience, page du 4 juillet 2025). Un outil est exempté de consentement s'il sert uniquement à la mesure d'audience, pour le compte exclusif de l'éditeur, s'il produit seulement des statistiques anonymes, sans recoupement avec d'autres traitements, sans suivi de la navigation sur d'autres sites. La page ne nomme aucun outil. Elle renvoie à un outil d'auto-évaluation (PDF). Aucun des trois outils n'est donc "validé CNIL" : c'est la configuration qui compte.
- GoatCounter (https://www.goatcounter.com/) : gratuit pour un usage raisonnable, y compris une petite ou moyenne entreprise, avec dons possibles ; open source, auto-hébergeable ; pas de cookie ni de stockage persistant de données personnelles ; données chez Hetzner en Finlande et en Allemagne (https://www.goatcounter.com/help/privacy).
- Plausible (https://plausible.io/, /data-policy) : à partir de 9 $ par mois (offre Starter, 10 000 pages vues) ; données dans l'UE ; pas de cookie ni d'identifiant persistant.
- Umami (https://umami.is/pricing, https://docs.umami.is/docs/faq) : offre Hobby gratuite (100 000 événements par mois, 1 site, 6 mois de conservation), Pro à 20 $ par mois ; auto-hébergeable ; le traceur n'utilise pas de cookie. Lieu d'hébergement de l'offre cloud non trouvé.
- Recommandation : GoatCounter. Gratuit, hébergé dans l'UE, sans cookie, suffisant pour un site de cette taille. À vérifier avec l'outil d'auto-évaluation de la CNIL avant de retirer toute mention de consentement.
- Remarque : le réseau de Guillaume bloque goatcounter.com et umami.is (résolution DNS en 0.0.0.0, probablement un bloqueur de publicité). Ses propres visites ne seront pas comptées, et il faudra autoriser le domaine pour ouvrir le tableau de bord.

### Reste à compléter par Guillaume
- Google Search Console : ajouter la propriété de domaine dontbe.cool, la valider par un enregistrement DNS TXT chez Cloudflare, soumettre https://dontbe.cool/sitemap.xml.
- Bing Webmaster Tools : importer le site depuis Search Console (ou valider par DNS), soumettre le sitemap.
- GoatCounter : créer le compte, puis renseigner `analytics.provider: "goatcounter"` et `analytics.site_id: "<code>"` dans `_config.yml`.
- Cloudflare : vérifier que les réglages qui bloquent les robots d'IA ("Block AI bots", robots.txt géré par Cloudflare) sont désactivés, sinon ils contredisent ce robots.txt.
- Robots d'entraînement (GPTBot, ClaudeBot, Google-Extended, Applebot-Extended) : ils sont autorisés, comme le demandait le plan. Les retirer si vous ne voulez pas que le contenu serve à entraîner des modèles ; cela ne change pas la présence dans les moteurs de recherche.

### Points à vérifier
- Lighthouse non lancé : il faut télécharger le paquet npm `lighthouse` (accord demandé). Contrôle manuel fait sur 4 pages : langue, titre, description, viewport, canonical, un seul H1, aucune image sans alt, aucun identifiant en double. Reste sur l'accueil des sauts de niveau de titres (H5 et H6 du thème) et la performance (193 images attendues par l'animation d'entrée).
- Après mise en ligne : lire https://dontbe.cool/robots.txt et https://dontbe.cool/llms.txt, relancer Lighthouse sur le site réel.

### Lighthouse (2026-12-02, Lighthouse 12.8.2 via npx, mobile, sur le serveur local)
- Paquet npm `lighthouse` téléchargé avec l'accord de Guillaume, exécuté depuis un dossier temporaire (rien d'ajouté au dépôt).
- Premier passage : SEO 100 partout ; accessibilité 91 (accueil) et 89 (page e-commerce).
- Corrections :
  - nom accessible sur les 8 liens du menu (`aria-label` repris du libellé) et sur les liens Précédent/Suivant de l'accueil ;
  - contraste : les libellés, en-têtes du tableau des projets et notes passent de `--t-muted` (#797D83, contraste 4,12) à `--t-medium` du thème (#44474A en clair, #AEB5C5 en sombre).
- Après corrections : accueil accessibilité 98, SEO 100, bonnes pratiques 100 ; e-commerce, FAQ et étude de cas Kaa Couture : accessibilité 98, SEO 100, bonnes pratiques 100.
- Reste : `heading-order` (titres H6 des fiches d'informations et titres du thème qui sautent des niveaux). Faible impact, non corrigé.
- Performance (locale, non représentative) : accueil 55 (premier affichage 13 s, 4,9 Mo), pages internes 57-58 (premier affichage 8 s). Le serveur local ne compresse pas les fichiers, ce qui compte pour l'essentiel des pertes ; GitHub Pages et Cloudflare compressent. Autres pistes : CSS inutilisé (plugins-min.css, main-min.css), police Google Fonts bloquante, animation d'entrée de l'accueil qui attend 193 images.
- À refaire sur le site en ligne (PageSpeed Insights ou Lighthouse) avant de décider d'un chantier de performance.

### Ordre des titres (2026-12-02)
- Les libellés en h6 (fiches d'informations des pages internes, listes de fonctionnalités des fenêtres projets, légendes des outils sur l'accueil) passent en `role="presentation"` : ce ne sont pas des titres. L'apparence ne change pas (le thème les met en forme par leur balise).
- Les vrais titres placés au mauvais niveau gardent leur rôle avec un niveau corrigé : noms des projets du portfolio (h5, `aria-level="3"`) et diplômes du parcours (h4, `aria-level="3"`).
- Plus aucun saut de niveau sur 9 pages contrôlées. Lighthouse : accessibilité 100 et SEO 100 sur l'accueil, la page e-commerce et l'étude de cas Kaa Couture.

### Menu : distinction entre sections de l'accueil et pages (2026-12-02)
- Choix de Guillaume : "Pages d'abord, Contact à la fin". Nouvel ordre : Accueil, Projets | Méthode, Budget, Réalisations, FAQ | À propos, Contact.
- Deux traits verticaux discrets (`li.menu__divider`, masqué aux lecteurs d'écran) séparent les groupes, sur ordinateur (menu en haut) comme sur mobile (barre d'icônes en bas).
- Contrôlé : rendu clair et sombre sur ordinateur ; barre mobile de 338 px dans un écran de 375 px, sans débordement ; le surlignage au défilement (ScrollSpy de Bootstrap) fonctionne toujours pour À propos et Contact.

### Points à vérifier
- Au défilement, le lien Projets ne se surligne pas sur la section Portfolio. Ce problème n'est pas lié au changement de menu (ScrollSpy basé sur les liens) : à vérifier sur le site actuel.

### Surlignage du lien Projets au défilement (2026-12-02)
- Cause : le ScrollSpy de Bootstrap 5.3.2 (initialisé dans `js/app-min.js`) n'active un lien que si 10 % de la section est visible (seuil par défaut `[.1,.5,1]`), dans les 60 % supérieurs de l'écran (`rootMargin: 0px 0px -40%`). La section Portfolio mesure 3 534 px : il fallait un écran de plus de 590 px de haut, et plus encore sur mobile où la section est plus haute. Le problème existait avant le changement de menu.
- Correction : `threshold:[0]` ajouté à l'initialisation du ScrollSpy dans `js/app-min.js` (fichier du thème) ; le lien s'active dès que la section entre dans la zone.
- Vérifié dans Chrome (écran de 791 px) : Projets, À propos et Contact s'activent en descendant, À propos, Projets et Accueil en remontant.
- À noter : en cas de mise à jour du thème Blayden, reporter cette modification dans `js/app-min.js`.

### Défilement des fenêtres projets de l'accueil (2026-12-02)
- Symptôme : dans les fenêtres Ecommerce, Marketplace, etc. (Magnific Popup), la molette ne faisait pas défiler le contenu. Problème déjà présent sur le site en ligne.
- Cause : le thème donne à `.popup` `overflow: hidden` (pour les coins arrondis) et `overscroll-behavior: contain`. Le bloc devient une zone de défilement qui ne peut pas défiler et retient la molette au lieu de la transmettre à `.mfp-container`.
- Correction dans `css/pages.css` : `.popup { overflow: clip; overscroll-behavior: auto; }`. `overflow: clip` coupe le contenu de la même façon sans créer de zone de défilement.
- Vérifié dans Chrome : les fenêtres Ecommerce et Marketplace défilent à la molette, la page derrière ne bouge pas, les coins arrondis sont conservés.
- Remarque : le texte de ces fenêtres (antérieur au chantier) contient des formulations marketing ("croissance exponentielle", "géants comme Amazon") contraires aux règles de rédaction du chantier. À reprendre si Guillaume le souhaite.

### Retours sur l'accueil (2026-12-02)
- Grille des types de projets : sous-titre "Gestion, coût et délai par type de projet" ajouté au-dessus du tableau (lecteurs et moteurs comprennent ce que compare le tableau).
- Fenêtres projets, "Ma solution" : libellés avant les deux-points en gras, sur leur propre ligne, avec un espace entre les éléments (`css/pages.css`).
- Cartes savoir-faire : liens déplacés en bas de carte et soulignés ; illustration limitée à 16-20rem de haut, titre et marges réduits.
- Titres de section (h2) de l'accueil réduits (9,6rem au lieu de 14rem sur grand écran). Les pages internes ne changent pas.
- Défilement automatique des logos clients ralenti : durée de base 20 s -> 32 s dans `js/app-min.js` (à reporter en cas de mise à jour du thème).
- Lien "Parcours détaillé et CV" : souligné, plus grand, avec une flèche.
- "Mes expériences pro" synchronisée avec le CV de septembre 2026, sans liste de missions : intitulés et dates du CV, ligne "Réalisations : ... avant rachat ou levée de fonds" retirée (évoquait des résultats clients non validés), lien vers /realisations/.
- Cursor remplacé par Claude Code (lien https://claude.com/product/claude-code vérifié, HTTP 200) avec une icône générique de terminal, pas de logo de marque. `img/icons/icon-cursor.svg` supprimé.
- Témoignages : hauteur des cartes libre avec hauteur minimale ; le texte de Trade Medical tient dans la carte.
- Vérifié : build sans erreur, `_scripts/check_jsonld.rb` OK, rendu contrôlé dans Chrome.
- Reste à compléter par Guillaume : le CV mentionne une certification PSPO en cours et des outils (Redmine, Notion, Miro, n8n, Copilot) absents du site. Les ajouter à /parcours/ si souhaité.

### Capture Trade Medical à côté du témoignage (2026-12-02)
- Capture de la page d'accueil de https://trade-medical.fr/ prise le 2026-12-02 avec Chrome sans interface (1440 x 1500 px, cookies non essentiels refusés), enregistrée dans `img/works/portfolio-trade-medical.fr-accueil.jpg` (181 Ko), ajoutée à la carte du témoignage de Judith Fauconnier avec un texte alternatif descriptif.
- Vérifié : build sans erreur, rendu contrôlé dans Chrome.
- Point à vérifier par Guillaume : la capture montre des annonces publiées par des utilisateurs de Trade Medical (photos de matériel). Remplacer la capture si le client préfère une autre vue.

### Pages de service : hiérarchie de "Réalisations liées" (2026-12-02)
- Le lien vers l'étude de cas était un paragraphe séparé, plus petit que les liens de la liste. `_includes/cas-link.html` produit maintenant le premier élément de la liste `.link-lines` ("Kaa Couture, étude de cas détaillée : un configurateur visuel..."), avec la même taille et les mêmes séparateurs que les autres réalisations. Le h1 du cas est découpé au premier " : ".
- Les 5 pages de service placent l'include juste avant le premier élément de la liste.
- Vérifié : build sans erreur, `check_jsonld.rb` OK, liens à 30 px dans Chrome sur la page e-commerce.

### Page e-commerce : carte PrestaShop retirée (2026-12-02)
- Demande de Guillaume : PrestaShop paraissait trop proche de WooCommerce, sans bénéfice clair. Aucun argument propre défendable : carte et source retirées.
- Carte WooCommerce : ajout de "la boutique fait partie de votre site WordPress : pages, blog, produits et commandes se gèrent dans la même interface" (source déjà citée : "open-source ecommerce platform for WordPress").
- Vérifié : build sans erreur, `check_jsonld.rb` OK, 2 cartes affichées dans Chrome.

### Page e-commerce : doublon Kaa Couture retiré (2026-12-02)
- Dans "Réalisations liées", la ligne "Kaa Couture" (lien vers kaacouture.com) est retirée à la demande de Guillaume : l'étude de cas en tête de liste suffit.

### Liens internes et externes distingués sur tout le site (2026-12-02)
- `css/pages.css` : tout lien http(s) qui ne pointe pas vers dontbe.cool reçoit une flèche "↗" après le texte. Les liens internes restent sans flèche. Exclus : boutons (.btn, dont "Discutons en visio !"), cartes d'outils (logos), liens sociaux, et la classe `.no-ext` pour un cas particulier. Les lecteurs d'écran entendent "(site externe)" à la place de la flèche.
- Les 15 flèches écrites à la main (14 dans `index.html`, 1 dans `_includes/site-footer.html`) sont retirées : elles feraient doublon, et 10 liens externes de l'accueil n'en avaient pas.
- Vérifié dans Chrome : 25 liens fléchés sur l'accueil, 5 sur la page e-commerce (réalisations clientes, adresse, rendez-vous en visio) ; l'étude de cas, lien interne, n'a pas de flèche. Build sans erreur, `check_jsonld.rb` OK.

- (2026-12-02) Flèche retirée du lien "Rendez-vous en visio" du pied de page (classe `no-ext`), à la demande de Guillaume.


### Études de cas : fiche client en grille, mention MyYogaConnect retirée (2026-12-02)
- MyYogaConnect : ligne "Site hors ligne (domaine myyogaconnect.com introuvable le 2026-12-01)" retirée (demande de Guillaume : la raison est connue et relève de l'histoire du client, non publiée sans accord). Le champ `site_status` et son affichage dans `_layouts/cas.html` sont supprimés.
- Les 5 études de cas : la fiche client (client, secteur, pays, année, type, site) passe en grille sous l'introduction (`page-hero.html`, `info_side="below"`) au lieu d'une longue colonne à côté d'un texte court, qui laissait un grand espace blanc.
- Vérifié dans Chrome (MyYogaConnect, échofab), build sans erreur, `check_jsonld.rb` OK.

### Pages de service : facteurs de budget, réalisations, Sharetribe (2026-12-02)
- Facteurs de budget et de délai (5 pages) : liste marquée `{: .factor-list}`, affichée dans un cadre distinct, sur deux colonnes à partir de 768 px, texte plus compact (169 px de haut au lieu d'environ 250 sur la page réservation).
- Réalisations liées :
  - abonnement : doublon MyYogaConnect retiré (l'étude de cas le couvre), échofab lié à https://www.echofab.quebec/ (HTTP 200 le 2026-12-02) ;
  - réservation : doublon échofab retiré. Full Prana Yoga et FAB16 / Summit Fab City Montréal restent sans lien : fullpranayoga.com et summitfabcity-montreal.quebec n'ont plus d'enregistrement DNS, fab16.org renvoie une erreur Cloudflare 523 (vérifié via le DNS 1.1.1.1 le 2026-12-02).
- Marketplace : carte Sharetribe et sa source retirées (demande de Guillaume). Introduction réécrite autour de Dokan et WC Vendors. Question FAQ "Dokan ou Sharetribe" remplacée par "Dokan ou WC Vendors" (id `marketplace-dokan-wcvendors`, toujours rattachée à la question 6 d'ENTITE.md).
- Vérifié : build sans erreur, `check_jsonld.rb` OK, aucune mention de Sharetribe hors commentaires dans le site généré, rendu de la liste contrôlé dans Chrome.

### Points à vérifier par Guillaume
- L'accueil lie encore fullpranayoga.com (portfolio et témoignage), fab16.org, fabcity-montreal.com et summitfabcity-montreal.quebec, qui ne répondent plus. Retirer ces liens ou les remplacer, selon ce que tu sais de ces sites.

### Liens vers des sites qui ne répondent plus (2026-12-02)
- Accueil : les deux liens vers fullpranayoga.com (témoignage d'Aurore Guillot, en double) sont remplacés par le texte "Full Prana Yoga". Le défilement des captures affiche "Full Prana Yoga", "fab16.fabevent.org", "Fab City Montréal" et "Summit Fab City Montréal" au lieu des anciens domaines.
- `_data/testimonials.yml` : organisation "Full Prana Yoga", url retirée.
- Page réservation : FAB16 lié à https://fab16.fabevent.org/fr/ (adresse donnée par Guillaume, HTTP 200 le 2026-12-02).
- Vérifié : aucun lien vers fullpranayoga.com, fab16.org, fabcity-montreal.com ni summitfabcity-montreal.quebec dans le site généré ; build sans erreur ; `check_jsonld.rb` OK.
- (2026-12-02, correction) Guillaume préfère garder les domaines d'origine, preuves de projets qui ont existé : le défilement affiche de nouveau fullpranayoga.com, fab16.org, fabcity-montreal.com et summitfabcity-montreal.quebec, et le témoignage d'Aurore Guillot "Fondatrice de fullpranayoga.com". Seuls les liens cliquables vers fullpranayoga.com restent retirés, car le site ne répond plus.

## Audit multi-agent (2026-12-02, branche p7)

### Fait
- Branche : audit fait sur `p7` et non sur `geo` (choix de Guillaume) : `geo` n'a pas les 23 commits P7.
- Build sans erreur ; `check_jsonld.rb` : 16 pages, 664 vérifications, aucun problème. Serveur local `ruby -run -e httpd _site -p 4001` (`jekyll serve` plante avec webrick 1.9).
- Outils via npx, hors dépôt : Lighthouse 12.8.2, pa11y 10.0.0, linkinator 8.1.0, Chrome headless. Gemfile et package.json non modifiés.
- `docs/geo/audit/` : PAGES.md (16 pages), 5 rapports (contenus 28 constats, accessibilité 19, conversion 15, SEO et GEO 15, performance 12), contre-vérification (6-verification.md : 38 constats bloquants ou importants rejoués, 26 confirmés, 11 à nuancer, 1 décision existante, 0 infirmé, 1 nouveau bloquant), SYNTHESE.md (constats confirmés dédupliqués, arbitrages, lots A, B, C, 24 décisions).
- Aucune modification du site. L'audit s'est interrompu une fois sur une limite d'usage, puis a repris là où il s'était arrêté.

### Reste à compléter par Guillaume
- Cocher les lots et remplir les 24 lignes "Décision" de `docs/geo/audit/SYNTHESE.md`.
- Les 3 bloquants : promesses de revenus garantis dans les fenêtres projets de l'accueil (CONT-01) ; écran de chargement de l'accueil lié à toutes les images, permanent sans JavaScript ou si une image échoue (PERF-01, VERIF-01) ; focus clavier invisible (A11Y-01).

### Points à vérifier
- La performance a été mesurée en local (sans compression) et sur l'accueil en ligne (version antérieure à p7). Remesurer les pages de service et /faq/ après leur mise en ligne.
- Malt répond 403 aux outils (protection anti-robots probable) : lien à ouvrir dans un navigateur.
- Les mineurs non contre-vérifiés sont listés en fin de lot C : revérifier chacun avant correction.

## Décisions de l'audit (2026-12-02, branche p7)

### Fait
- Guillaume a rempli les 24 décisions de `docs/geo/audit/SYNTHESE.md`, puis précisé les décisions 3, 7, 12, 13 et 14 (section 6 de la synthèse).
- CLAUDE.md mis à jour : indépendant depuis septembre 2016 ; 4 à 10 projets par an ; assujetti à la TVA ; master co-délivré avec l'École des Mines ; Kowabonga de janvier à août 2016 ; Claude Code dans la stack ; organisation Kanban, livraisons progressives pour les nouvelles fonctionnalités, provisionnement et déploiement si l'hébergement n'est pas infogéré, suivi des conversions avec Google Analytics ; garantie "livraison dans le délai du devis" remplacée par des délais indicatifs ; téléphone non publié ; e-mail seul moyen de contact des CGV ; MyYogaConnect (développeurs mobiles et consultant Google Ads en agence) ; échofab (graphiste) ; Communautique depuis septembre 2016 ; coordination possible en réservation ; FAB16 2019-2021 et format hybride ; Full Prana Yoga en réservation avec The Events Calendar et Event Tickets Plus ; Ecologis Énergies = simulateur d'aides ; rencontre en personne limitée à l'agglomération de Reims ; Jaiio de juin 2021 à octobre 2022 ; contexte du témoignage Kaa Couture ; branche de travail `p7`.

### Reste à compléter par Guillaume
- Cocher les lots A, B et C à appliquer.

### Points à vérifier
- Décision 1 (supprimer l'écran de chargement) remplace la correction minimale proposée en arbitrage C1.
- Décision 23 (retirer le téléphone du JSON-LD) annule la décision du 2026-12-02 qui le conservait.
- Décision 20 : Google Analytics sur les sites clients ; le site dontbe.cool reste prévu avec GoatCounter (P7).

## 2026-12-02 : lots A et B de l'audit appliqués (branche p7)

Fait :
- Lot A : écran de chargement retiré, 5 fenêtres projets réécrites (facteurs de coût et de délai, délais indicatifs, bugs 1 mois / 1 semaine), CGV (micro-entreprise, e-mail seul contact, TVA), téléphone retiré du JSON-LD, liens morts en texte simple, target="_blank" rel="noopener", commentaires internes en Liquid.
- Pages de service : nom et zone dans l'introduction, témoignage par type et bouton au milieu, lien vers /faq/ sous la FAQ. Études de cas : bouton de contact et section "Un projet comparable ?".
- /cgv/ et /mentions-legales/ créées (même texte que les fenêtres, includes legal-cgv.html et legal-mentions.html), liées depuis le pied de page de toutes les pages.
- Fenêtres projets de l'accueil : focalisables au clavier (Entrée, Espace), contour de focus visible, lien vers l'étude de cas du type.
- Défilement automatique arrêté : témoignages et rangée des sites réalisés (défilement manuel). Bandeau "Suivez-moi" arrêté si prefers-reduced-motion.
- plugins-min.css : Font Awesome, Vegas et graisses Phosphor Bold, Duotone, Thin retirés (870 Ko vers 420 Ko).
- CSS et JS versionnés (?v= date du build).
- Build OK, check_jsonld OK (18 pages, 718 vérifications), vérification navigateur : accueil, fenêtre au clavier, service, /cgv/, /mentions-legales/, aucune erreur console.

Reste à compléter par Guillaume :
- Relire les 5 fenêtres projets et les pages /cgv/ et /mentions-legales/.

Points à vérifier :
- Remesurer les performances en ligne après déploiement (PERF-03).
- campuseagles.com (prototype) retiré de la rangée des sites réalisés le 2026-12-02, à la demande de Guillaume (règle de CLAUDE.md). L'image img/works/portfolio-campuseagles.com-* reste dans le dépôt.
- Les fichiers de polices inutilisés (fonts/Fontawesome, Phosphor Bold/Duotone/Thin) restent dans le dépôt.

## 2026-12-02 : lot C de l'audit appliqué (branche p7)

Fait :
- Contenus : libellés des types de projets de l'accueil alignés sur _data/project_types.yml ; apostrophes droites, "Article n :", accents ("Élevé", "À propos", "Édition"), fautes ("savoir-faire", "spécifiques", "WooCommerce") ; "Bétheny, agglomération de Reims" ; mentions : "https://dontbe.cool" ; master "co-délivré avec l'École des Mines" sur l'accueil ; bloc de témoignages vide retiré de la fenêtre Abonnement.
- Pages : marketplace sans "plateforme hébergée" (Dokan cité) ; phrase de tarif propre à chaque type ; générateur de devis (carte sur mesure, suivi des conversions "proposé" avec Google Analytics) ; réservation : description avec coordination ; échofab "deux versions du site", année courte dans /realisations/ ; phrases de plus de 25 mots découpées (garantie, Jaiio, abonnement, parcours) ; FAQ Q3 autonome ; llms.txt reformulé ; liens vers les sites clients en nouvel onglet partout.
- Accessibilité : h6 role="presentation" remplacés par des paragraphes .h6-like (84) ; pied de page hors de <main>, balisé <footer> ; lien "Aller au contenu" ; id "me-contacter" sur /parcours/ ; boutons des témoignages sans lien "#0", messages Swiper en français ; "Mode sombre" avec aria-checked mis à jour ; "Voir les projets" ; "En voir +" précisé pour les lecteurs d'écran ; logo alt="" avec aria-label ; viewport sans maximum-scale ; introduction de l'accueil lisible au-dessus de la photo en mobile et exposée aux lecteurs d'écran au-delà de 1200 px ; zones tactiles élargies (thème, fil d'Ariane, grille).
- Conversion : Calendly chargé au premier clic (_includes/calendly.html), aucune requête avant ; "Discutons de votre projet !" vers Calendly sur l'accueil comme ailleurs ; menu masqué quand la fenêtre Calendly est ouverte.
- SEO : page 404.html ; og:site_name et balises X sur les pages internes ; Person.url vers l'accueil (/parcours/ reste lié par le HTML seulement) ; mainEntity des études de cas et de /faq/ ; dates de mise à jour au 2026-12-02 et règle ajoutée à CLAUDE.md.
- Performance : Typed.js et Masonry retirés de libs.min.js (604 Ko vers 570 Ko, `node --check` OK) ; width/height sur l'image du hero et les icônes (rendu identique, contrôlé) ; 20 fichiers de polices inutilisés supprimés (Font Awesome, Phosphor Bold, Duotone, Thin, 7,5 Mo).
- Build OK, check_jsonld OK (19 pages, 745 vérifications), vérification navigateur : accueil (fenêtres, témoignages, Calendly au clic, pied de page), service, 404, mobile 375 px.

Reste à compléter par Guillaume :
- Calendly : rendre le téléphone facultatif (CONV-08).

Points à vérifier :
- Remesurer les performances en ligne après déploiement.
- La page 404 ne se voit qu'en ligne (le serveur local ne la sert pas).
- css/plugins.css (source non minifiée, non chargée) référence encore les polices supprimées.
- Non traités : PERF-06 (icônes en SVG), PERF-07 (images), logo dans le header (A11Y-09).

## 2026-12-02 : fenêtres CGV et mentions retirées de l'accueil (branche p7)

Fait :
- Décision de Guillaume (PERF-12, arbitrage C9) : les fenêtres n°10 (CGV) et n°12 (mentions légales) sont retirées de l'accueil. Les liens du pied de page mènent directement à /cgv/ et /mentions-legales/, qui gardent leur texte dans _includes/legal-cgv.html et _includes/legal-mentions.html.
- Build OK, check_jsonld OK (19 pages, 745 vérifications). Accueil : 2 199 éléments dans le DOM (2 511 mesurés par l'audit avant les lots), plus aucun texte des CGV dans la page.

Points à vérifier :
- Remesurer les performances en ligne après déploiement.
## 2026-12-02 : durée du rendez-vous près des boutons (branche p7)

Fait :
- Validé par Guillaume (CONV-10) : "Rendez-vous de 45 minutes en visio." sous les boutons "Discutons en visio !" : en-têtes et milieu des pages internes (include cta-button.html), pied de page de toutes les pages, accueil (hero mobile, texte d'accroche du hero sur grand écran, 5 fenêtres projets, section À propos, pied de page). Durée dans _config.yml (`calendly_duree`) et dans les faits de CLAUDE.md.
- Build OK, check_jsonld OK, vérification navigateur (fenêtre projet, pied de page, page marketplace).

Points à vérifier :
- Si la durée change dans Calendly, modifier `calendly_duree` dans _config.yml.
## 2026-12-02 : libellés sous les icônes du menu (branche p7)

Fait :
- Décision de Guillaume (A11Y-18) : sous 1200 px, chaque icône de la barre de menu affiche son libellé (Accueil, Projets, Méthode, Budget, Réalisations, FAQ, À propos, Contact), en 9,5 px sur mobile et 11 px sur tablette. Sous 400 px, la barre est centrée. Le menu texte du grand écran ne change pas. CSS seul (css/pages.css), aucun changement de HTML.
- Vérification navigateur : 360 px (barre de 17 à 343 px, sans débordement), 375 px, 768 px, 1280 px.
## 2026-12-02 : alignements, boutons ronds, défilement des clients, À lire aussi réduit (branche p7)

Fait :
- Alignements : fil d'Ariane placé dans la colonne du titre (_includes/page-hero.html), liens et séparateurs centrés verticalement ; CGV et mentions légales passées dans la grille standard (cgv.html, mentions-legales.html). À 1440 px, fil d'Ariane, titres, textes et liens commencent tous à x = 322 ; à 375 px, à x = 40 (pages e-commerce, CGV, Jaiio, Parcours).
- Demande de Guillaume : tous les boutons "Discutons en visio !" reprennent le bouton rond du haut de l'accueil (btn-circle-text hover-circle, "Discutons / en visio !") : _includes/cta-button.html (en-têtes et milieu des pages internes, études de cas) et section À propos de l'accueil. Effet au survol sur les pages internes : _includes/button-hover.html (reprise sans jQuery de la section "Buttons Hover Effect" et de la détection touch / no-touch de js/app.js), chargé par _layouts/default.html. Il active aussi l'effet du bouton flèche du pied de page des pages internes.
- Demande de Guillaume : défilement automatique des sites réalisés rétabli sur l'accueil (items--gsap). Il reste arrêté si le visiteur a demandé moins d'animations (prefers-reduced-motion) ; la rangée se fait alors défiler à la main. Le slider des témoignages reste arrêté.
- Page 404 : plus de section À lire aussi (related-links.html n'affiche plus la section quand elle n'a aucun lien).
- Section À lire aussi réduite sur toutes les pages (#pages-liees) : titre 2,4 / 2,8 rem, liens 1,8 / 2 rem, marges réduites. La liste des études de cas de /realisations/ garde sa taille.
- Build OK, check_jsonld OK (19 pages, 745 vérifications), vérification navigateur (survol, taille des boutons 140 px à 1440 px, défilement actif).

Reste à compléter par Guillaume :
- Outils de /parcours/ : aucun CV trouvé dans le dépôt. Fournir le CV pour comparer la liste (WordPress, WooCommerce, Dokan, The Events Calendar, Paid Memberships Pro, PHP, React, Jekyll, GitHub Actions, Ansible, Figma, Trello, Claude Code).

Points à vérifier :
- Défilement automatique : le critère WCAG 2.2.2 demande un moyen de mettre en pause une animation de plus de 5 secondes (audit A11Y-04). Seule la préférence système l'arrête aujourd'hui.
## 2026-12-02 : outils de /parcours/ alignés sur le CV, FAB16 sans l'Espagne (branche p7)

Fait :
- Comparaison avec le CV de Guillaume (septembre 2026, fichier local hors dépôt). Ajoutés sur /parcours/ à sa demande : Redmine, Notion, Miro, SQL, Symfony, n8n. Non publiés : Copilot, certification Professional Scrum Product Owner en cours, résultats chiffrés des clients (décision déjà prise).
- FAB16 : coordination Canada et États-Unis, sans l'Espagne (précision de Guillaume) : parcours.md, methode.md, CLAUDE.md ; note ajoutée dans docs/geo/ENTITE.md.
- Build OK, check_jsonld OK.

Points à vérifier :
- Le CV indique Canada/USA pour FAB16 : cohérent avec le site désormais.
## 2026-12-02 : pied de page réduit, survol des liens À lire aussi (branche p7)

Fait :
- Demande de Guillaume : bloc "Discutons de votre projet !" du pied de page deux fois moins haut sur toutes les pages (css/pages.css, règles #contact) : espace au-dessus, texte, bouton flèche et marges réduits de moitié. Mesure à 1440 px sur une page de service : 501 px avant, environ 245 px après.
- Survol des liens À lire aussi (et de la liste des études de cas de /realisations/) : le fond devient sombre, mais le texte restait sombre, car le thème n'inverse la couleur que des balises h4. Le défaut est apparu avec button-hover.html (classe no-touch). Texte inversé et décalage au survol, comme sur l'accueil.
- Recensement des sur-titres (libellés de gauche) : 77 sur 122 répètent tout ou partie du titre (21 identiques, 56 inclus). Décision attendue de Guillaume.
- Build OK, vérification navigateur (survol, pied de page accueil et page de service à 1440 px).
## 2026-12-02 : sections des pages internes numérotées (branche p7)

Fait :
- Décision de Guillaume : les libellés de gauche des sections des pages internes deviennent des numéros (01, 02…), car ils répétaient les titres. _includes/sections.html (compteur commun à tous les appels d'un même layout : la numérotation des études de cas va de 01 à 07). _data/section_labels.yml et les réglages section_label (faq.md, realisations.md) supprimés, devenus inutiles.
- En-tête de /realisations/ : libellé "Portfolio" (comme la section des projets de l'accueil), au lieu de "Réalisations" qui répétait le titre.
- Les libellés des en-têtes restent : type de projet (pages de service), "Étude de cas", "Parcours", "FAQ", "Méthode", "Budget et délais", "CGV", "Mentions". L'accueil n'est pas modifié.
- Build OK, check_jsonld OK, vérification navigateur (étude de cas Jaiio à 1440 px). Recensement : plus aucun libellé de section identique ou inclus dans son titre.

Décision de Guillaume : les libellés des en-têtes restent tels quels (pages de service, Méthode, Budget et délais, Mentions légales).
## 2026-12-02 : contrôle avant publication (branche p7)

Fait :
- Guillaume a rendu le champ téléphone facultatif dans Calendly.
- Contrôle avant le push de main (37 commits) : build sans avertissement, check_jsonld OK (19 pages, 745 vérifications). Contrôle des 19 pages produites : liens internes, ancres et images présents, un seul h1 par page, title et meta description présents, aucun id en double, aucune image sans alt, aucune apostrophe courbe ni tiret cadratin, aucun texte "à compléter", aucun téléphone ni e-mail personnel. sitemap.xml (18 adresses, sans la 404), robots.txt, llms.txt et CNAME présents ; aucun fichier de travail publié (docs, CLAUDE.md, TODO.txt).
- Liens externes : 36 répondent. LinkedIn et Malt bloquent les robots (codes 999 et 403), ce qui est normal. Les racines fonts.googleapis.com et fonts.gstatic.com répondent 404, ce qui est normal (préconnexion).
- Dépôt public : le journal citait des résultats chiffrés de clients, un tiers et un client non publié. Ces mentions sont remplacées par un renvoi au fichier privé.

Points à vérifier :
- ecologisenergies.fr : la connexion sécurisée échoue depuis le poste de travail (erreur Windows SEC_E_INTERNAL_ERROR). Ouvrir le lien dans un navigateur pour confirmer que le site répond.
- Les anciennes versions du journal, avec ces mentions, restent dans l'historique des commits.
## 2026-12-02 : lien Ecologis Énergies retiré, historique regroupé (branche p7)

Fait :
- D'après Guillaume, ecologisenergies.fr n'est probablement plus en ligne : le programme d'aide que le site mettait en avant n'existe plus. Lien retiré de la page Générateur de devis ; le nom du client et la description de la mission restent. Sur l'accueil, la rangée des sites réalisés affiche toujours "ecologisenergies.fr" et sa capture, sans lien.
- Build OK, check_jsonld OK, contrôle avant publication OK (61 liens externes).
- Décision de Guillaume : les commits de main non poussés sont regroupés en un seul, pour que l'historique publié ne contienne pas les anciennes versions du journal. L'historique détaillé reste en local sur la branche p7-historique, à ne jamais pousser. p7 repart de main.

Points à vérifier :
- Retirer "ecologisenergies.fr" de la rangée de l'accueil si le site est bien hors ligne.
## 2026-12-03 : après la mise en ligne (branche p7)

Fait (par Guillaume) :
- Sitemap soumis dans Google Search Console et dans Bing Webmaster Tools.
- Cloudflare, Security > Settings > AI Crawler and Agent access policies : Search, Training et Agents sur "Allow (do not block)", agents personnels sur Allow, Bot Preference Sync désactivé. Bot Fight Mode désactivé. AI Crawl Control > Crawlers : aucun robot bloqué. Le robots.txt servi en ligne est celui du dépôt, sans ajout de Cloudflare (contrôlé le 2026-12-03).
- Source des libellés : https://developers.cloudflare.com/bots/additional-configurations/block-ai-bots/ et https://developers.cloudflare.com/bots/additional-configurations/managed-robots-txt/ (pages du 2026-11-02, lues le 2026-12-03).

Reste à compléter par Guillaume :

## 2026-12-03 : GoatCounter activé (branche p7)

Fait :
- Compte GoatCounter créé par Guillaume, code du site "dontbecool". `_config.yml` : `analytics.provider: "goatcounter"`, `site_id: "dontbecool"`. L'extrait produit par `_includes/analytics.html` est identique à celui affiché par GoatCounter ; il est présent sur les 19 pages générées.
- Mentions légales : section "Mesure d'audience" (GoatCounter, statistiques anonymes, aucun cookie, pas de données personnelles conservées, hébergement en Finlande et en Allemagne, aucun traceur publicitaire), affichée seulement quand GoatCounter est actif. `last_modified_at` de /mentions-legales/ au 2026-12-03.
- Le réseau de Guillaume bloquait goatcounter.com et gc.zgo.at (DNS 192.168.1.210 et .211 en 0.0.0.0) : règles d'autorisation à ajouter dans le bloqueur DNS.
- Build OK, check_jsonld OK.

Reste à compléter par Guillaume :
- Fusionner p7 dans main et pousser, puis vérifier dans le tableau de bord GoatCounter que les visites arrivent.
- Dans GoatCounter, ignorer ses propres visites si souhaité.

Points à vérifier :
- Contrôler la configuration avec l'outil d'auto-évaluation de la CNIL (exemption de consentement).
- (2026-12-03, après le push) Vérifié en ligne : script présent sur /, /faq/ et /mentions-legales/ ; une visite depuis Chrome envoie /count (réponse 200) ; le tableau de bord affiche les 2 visites de test (/ et /faq/, Chrome, Windows, France). Le bloqueur DNS laisse désormais passer gc.zgo.at et goatcounter.com.

## 2026-12-03 : Lighthouse sur le site en ligne (branche p7)

Fait (Lighthouse 12 via npx, Chrome headless, depuis le poste de Guillaume, 2026-12-03) :

| Page | Perf. | Access. | Bonnes pratiques | SEO | FCP | LCP |
|---|---|---|---|---|---|---|
| Accueil, mobile | 63 | 96 | 100 | 100 | 5,0 s | 6,5 s |
| Accueil, ordinateur | 94 | 100 | 100 | 100 | 1,0 s | 1,4 s |
| E-commerce, mobile | 81 | 96 | 100 | 100 | 3,4 s | 3,8 s |
| E-commerce, ordinateur | 99 | 100 | 100 | 100 | 0,7 s | 0,9 s |
| Marketplace, mobile | 82 | 96 | 100 | 100 | 3,5 s | 3,6 s |
| FAQ, mobile | 83 | 100 | 100 | 100 | 3,3 s | 3,7 s |
| Kaa Couture, mobile | 82 | 95 | 100 | 100 | 3,4 s | 3,7 s |

Constats :
- Pages internes, mobile : les 3 feuilles CSS (plugins-min.css 60 Ko, main-min.css 16 Ko, pages.css 7 Ko) bloquent l'affichage, environ 2,2 s de gain estimé.
- Accueil, mobile : l'élément principal (LCP) est la photo du hero ; elle se charge vite (0,5 s) mais attend 2,6 s avant de démarrer et 2,9 s après pour s'afficher (animation d'entrée). libs.min.js : 114 Ko de JavaScript inutilisé. 2 215 éléments dans la page.
- Accessibilité accueil : les 5 cartes de projets (role="button") n'ont pas de nom accessible (aria-command-name).
- Contraste signalé sur le libellé des boutons ronds (texte #151617 sur fond noir) : probablement mesuré pendant l'animation du bouton, à vérifier.
- Étude Kaa Couture : accueil.jpg et configurateur.jpg sont servies plus grandes que nécessaire (environ 370 Ko à gagner).

Points à vérifier :
- Les mesures Lighthouse depuis le navigateur sans interface ont pu compter quelques visites dans GoatCounter.

## 2026-12-03 : corrections issues de Lighthouse (branche p7)

Fait :
- Accueil : les 5 cartes de projets (role="button") ont un nom accessible, par exemple aria-label="Site e-commerce, voir le détail" (audit aria-command-name).
- Contraste : vrai défaut, pas un faux positif. Le bouton rond au milieu des pages de service et des études de cas prenait la règle des liens du contenu (texte sombre, souligné, sur le fond noir du bouton en mobile, contraste 1,15). Règle de css/pages.css limitée aux liens qui ne sont pas des boutons (a:not(.btn)). Vérifié : texte clair sur fond noir, sans soulignement.
- Études de cas : une version de 700 px est générée à côté de chaque capture (nom-700.jpg, JPEG qualité 80, 10 fichiers, de 21 à 86 Ko au lieu de 67 à 282 Ko). _layouts/cas.html sert les deux tailles (srcset, sizes "(min-width: 992px) 33vw, 80vw") ; le lien ouvre toujours l'original. Vérifié : un téléphone de 375 px charge la version de 700 px.
- last_modified_at au 2026-12-03 sur les 5 pages de service et les 5 études de cas (bouton corrigé).
- Build OK, check_jsonld OK.

Points à vérifier :
- Pour une nouvelle capture d'étude de cas, générer aussi la version -700.jpg (script de redimensionnement System.Drawing, largeur 700, qualité 80), sinon l'image ne s'affiche pas.
- Relancer Lighthouse en ligne après le push.

## 2026-12-03 : Lighthouse après les corrections (branche p7)

Fait (même protocole que la mesure du matin, après le push des corrections) :

| Page | Perf. avant -> après | Access. avant -> après | LCP avant -> après | Poids |
|---|---|---|---|---|
| Accueil, mobile | 63 -> 69 | 96 -> 100 | 6,5 s -> 5,8 s | 1 078 Ko |
| Accueil, ordinateur | 94 -> 95 | 100 | 1,4 s | 1 078 Ko |
| E-commerce, mobile | 81 -> 82 | 96 -> 100 | 3,8 s -> 3,7 s | 386 Ko |
| E-commerce, ordinateur | 99 | 100 | 0,9 s -> 0,8 s | 386 Ko |
| Marketplace, mobile | 82 -> 80 | 96 -> 100 | 3,6 s -> 3,9 s | 386 Ko |
| FAQ, mobile | 83 | 100 | 3,7 s -> 3,6 s | 387 Ko |
| Kaa Couture, mobile | 82 -> 83 | 95 -> 100 | 3,7 s | 830 -> 520 Ko |

- Accessibilité à 100 sur les 7 mesures ; bonnes pratiques et SEO à 100 partout.
- Les écarts de performance de quelques points (accueil 63 -> 69, marketplace 82 -> 80) relèvent surtout de la variation normale d'une mesure à l'autre : les corrections ne visaient pas la vitesse, sauf les images de l'étude de cas (310 Ko de moins).

Reste (chantier plus lourd, non engagé) :
- Pages internes : les 3 feuilles CSS bloquent l'affichage (environ 2 s de gain estimé en mobile).
- Accueil mobile : animation d'entrée qui retarde la photo du hero, 114 Ko de JavaScript inutilisé dans libs.min.js, 2 215 éléments.

## 2026-12-03 : CSS des pages internes allégé (branche p7)

Fait :
- Nouveau script _scripts/purge_internal_css.rb : il garde, dans plugins-min.css et main-min.css, les seules règles utilisées par les 18 pages internes de _site (Nokogiri, sélecteurs testés sans leurs pseudo-classes ; classes ajoutées en JavaScript gardées d'office). Résultat dans css/internal-theme.css.
- _layouts/default.html charge css/internal-theme.css à la place de plugins-min.css et main-min.css. L'accueil garde les fichiers complets.
- CSS bloquant des pages internes : 525 Ko -> 62 Ko non compressés, 72 Ko -> 10 Ko compressés (plus pages.css, 6,5 Ko compressés).
- Feuille Google Fonts chargée sans bloquer le rendu (media="print" puis "all", avec une copie en noscript). La police reste en display=swap.
- Vérification : 72 captures pleine page (18 pages, 375 et 1440 px, thème clair et sombre) identiques à l'octet près avant et après. JSON-LD : OK. Aucun contenu visible modifié, donc pas de changement de last_modified_at.

Points à vérifier :
- Relancer `bundle exec ruby _scripts/purge_internal_css.rb` après `jekyll build` quand un gabarit, un include, une page interne ou le CSS du thème change, puis rebuilder. Une nouvelle classe du thème absente du fichier généré ne serait pas stylée.
- Relancer Lighthouse en ligne après le push (le serveur local ne compresse pas, la mesure locale n'est pas représentative).

## 2026-12-03 : Lighthouse après l'allègement du CSS des pages internes (branche p7)

Fait (même protocole, site en ligne, Lighthouse 12) :

| Page | Perf. avant -> après | FCP avant -> après | LCP avant -> après | Poids |
|---|---|---|---|---|
| E-commerce, mobile | 82 -> 95 | 3,4 s -> 1,9 s | 3,7 s -> 2,6 s | 386 -> 322 Ko |
| E-commerce, ordinateur | 99 | 0,6 s | 0,8 s | 386 -> 322 Ko |
| Marketplace, mobile | 80 -> 89 | 2,7 s | 3,9 s -> 3,1 s | 386 -> 322 Ko |
| FAQ, mobile | 83 -> 90 | 2,7 s | 3,6 s -> 3,0 s | 387 -> 323 Ko |
| Kaa Couture, mobile | 83 -> 90 | 2,7 s | 3,7 s -> 3,0 s | 520 -> 456 Ko |

- Accessibilité, bonnes pratiques et SEO à 100 sur les 5 mesures.
- Le blocage restant vient des deux petites feuilles (internal-theme.css 11 Ko et pages.css 7 Ko compressés) : il s'agit surtout du temps de connexion simulé, pas de leur poids.

Reste (optionnel) :
- Intégrer ces deux feuilles dans le head des pages internes supprimerait les deux requêtes bloquantes, au prix d'un HTML plus lourd et sans cache entre les pages.
- Accueil mobile : inchangé (animation d'entrée, JavaScript inutilisé, 2 215 éléments).

## 2026-12-03 : vitesse de l'accueil, polices d'icônes réduites (branche p7)

Constat (Lighthouse mobile en ligne, accueil à 69, LCP 5,8 s) :
- Pas d'animation qui cache la photo du hero : le retard vient de la concurrence réseau et du JavaScript.
- Les trois polices d'icônes Phosphor (normale, Fill, Light) pesaient 310 Ko, en priorité très haute, pour 15 icônes utilisées.
- La photo du hero était préchargée en priorité basse.

Fait :
- Nouveau script _scripts/subset_phosphor.rb (Ruby seul, sans outil externe) : il relève les icônes ph-* de toutes les pages de _site et écrit des polices réduites à ces icônes dans fonts/Phosphor/subset/ (WOFF). 310 Ko -> 11 Ko pour les trois.
- css/plugins-min.css : les trois @font-face Phosphor pointent vers fonts/Phosphor/subset/. css/internal-theme.css régénéré.
- index.html : préchargement de la photo du hero en priorité haute (fetchpriority="high").
- Vérifications : les 45 icônes (15 x 3 graisses) dessinées avec la police d'origine et la police réduite sont identiques au pixel près ; 72 captures des pages internes identiques à l'octet près ; JSON-LD OK.

Points à vérifier :
- Quand une page utilise une nouvelle icône Phosphor, relancer dans l'ordre : jekyll build, `bundle exec ruby _scripts/subset_phosphor.rb`, `bundle exec ruby _scripts/purge_internal_css.rb`, jekyll build. Le script s'arrête avec un message si une icône est inconnue.
- Relancer Lighthouse en ligne après le push.

Non fait (gain incertain ou risque de changement visible) :
- Images des cartes de projets (5 x 45 à 60 Ko en 1 536 px, chargées en fond CSS) : des versions plus petites seraient moins nettes sur les écrans de téléphone haute densité.
- libs.min.js (185 Ko, dont 114 Ko inutilisés selon Lighthouse) : retirer des bibliothèques du paquet minifié demande de tester toutes les animations de l'accueil.
- 6 icônes de la section savoir-faire en AVIF plus grandes que leur affichage (64 Ko) : pas d'outil AVIF installé.

## 2026-12-03 : Lighthouse après la réduction des polices d'icônes (branche p7)

Fait (site en ligne, Lighthouse 12 ; l'accueil mobile mesuré deux fois, car il varie d'une mesure à l'autre) :

| Page | Perf. avant -> après | FCP | LCP avant -> après | Poids avant -> après |
|---|---|---|---|---|
| Accueil, mobile (2 mesures) | 69 -> 79 et 72 | 3,4 s -> 3,5 s | 5,8 s -> 4,0 s et 5,2 s | 1 078 -> 788 Ko |
| Accueil, ordinateur | 95 -> 97 | 0,8 s | 1,4 s -> 1,1 s | 1 078 -> 788 Ko |
| E-commerce, mobile | 95 -> 97 | 1,8 s | 2,6 s -> 2,4 s | 322 -> 117 Ko |
| FAQ, mobile | 90 -> 98 | 1,7 s | 3,0 s -> 2,0 s | 323 -> 118 Ko |

- Accessibilité, bonnes pratiques et SEO à 100 sur les 5 mesures.
- Pages internes : 117 Ko au total, contre 386 Ko le matin.

Reste (accueil mobile) :
- Premier affichage à 3,5 s : plugins-min.css (57 Ko compressés) et main-min.css bloquent le rendu. Une purge comme celle des pages internes demanderait de garder les classes ajoutées par les scripts (Swiper, Magnific Popup, GSAP), avec un test de chaque interaction.
- libs.min.js : environ 2 s d'exécution simulée sur mobile, qui retardent l'affichage de la photo du hero (1,5 s de "render delay").

## 2026-12-03 : P8, P9, pause du bandeau, CNIL, image de partage, allègement de libs.min.js (branche p7)

Décisions de Guillaume (notées dans CLAUDE.md) :
- Pas de demande d'accord aux clients : les résultats chiffrés et les incidents ne seront pas publiés. La tâche est close.
- ecologisenergies.fr affiche que le domaine est à vendre : le domaine reste en texte seul.
- Les témoignages viennent du profil LinkedIn, du profil Malt et de Trustpilot.

Fait :
- Accessibilité (WCAG 2.2.2) : bouton "Mettre en pause le défilement" au-dessus des deux bandeaux défilants de l'accueil (_includes/marquee-toggle.html, styles dans css/pages.css, logique dans js/app-min.js). Un clic arrête ou relance les deux bandeaux ; aria-pressed et libellé suivent l'état. Le bouton reste caché si le visiteur a demandé moins d'animations (pas de défilement). Testé : arrêt, reprise, synchronisation des deux boutons, thèmes clair et sombre.
- Icônes Phosphor : _scripts/subset_phosphor.rb relève aussi les icônes ajoutées par js/app*.js (pause et play). Polices régénérées (18 glyphes).
- CNIL : docs/geo/CNIL-GOATCOUNTER.md. Les 4 conditions d'exemption de consentement sont remplies. Mentions légales : ajout de "Les statistiques ne sont partagées avec aucun tiers."
- Image de partage : img/og-image.jpg était l'image publicitaire du thème Blayden ("Personal Portfolio & Resume HTML Template"), affichée à chaque partage du site. Remplacée par img/og-dontbecool.jpg (1200 x 630, titre du site, nom, zone, types de projets, photo). Balises og:image (hauteur 630) et image du ProfessionalService mises à jour ; ancienne image supprimée.
- Photo carrée : img/guillaume-pelletier.jpg (340 x 340, recadrée sur le visage depuis la photo du hero), utilisée comme image de la personne dans le JSON-LD à la place de hero-01.avif.
- Vitesse de l'accueil : Vegas, particles.js et PhotoSwipe retirés de js/libs.min.js (fin du fichier, inutilisés) : 570 -> 496 Ko non compressés. js/gallery-init.js et le gabarit HTML de PhotoSwipe retirés de l'accueil. Tests : fenêtres de projets (Magnific Popup), carrousel de témoignages (Swiper), mode sombre, retour en haut, bandeaux ; aucune erreur dans la console.
- Purge du CSS de l'accueil : non faite. Lighthouse n'estime qu'environ 160 ms de gain (feuilles déjà préchargées), pour un risque élevé (classes ajoutées par Swiper, Magnific Popup et GSAP).
- P8 : docs/geo/PRESENCE-EXTERNE.md. Contenu de chaque champ LinkedIn et Malt, fiche Google Business Profile (avec la question d'éligibilité), 15 annuaires et plateformes vérifiés en ligne, modèle de message facultatif aux clients, 6 sujets d'articles LinkedIn.
- P9 : docs/geo/suivi/requetes.csv (les 20 questions d'ENTITE.md ; la question 6 suit la FAQ actuelle, "Dokan ou WC Vendors"), docs/geo/suivi/releves.csv (en-têtes seuls), _scripts/rapport_citations.rb (écrit docs/geo/suivi/rapport.md). Script en Ruby et non en Python : Python n'est pas installé sur le poste. Testé sur des données fictives hors du dépôt.
- index.html et mentions-legales.html : last_modified_at au 2026-12-03.

Procédure de relevé mensuel (P9) :
1. Le premier jour ouvré du mois, ouvrir chaque moteur en navigation privée, sans compte connecté quand c'est possible : ChatGPT, Claude, Perplexity, Gemini, Google (AI Overviews), Copilot.
2. Poser les 20 questions de requetes.csv telles quelles, une conversation neuve par question.
3. Pour chaque réponse, ajouter une ligne à releves.csv : date (AAAA-MM-JJ, la même pour tout le relevé), moteur (nom exact de la liste ci-dessus), requete_id, cite (oui si dontbe.cool ou Guillaume Pelletier est nommé ou lié), url_citee, concurrents_cites (séparés par des points-virgules), extrait (une phrase, entre guillemets).
4. Lancer `ruby _scripts/rapport_citations.rb`, relire docs/geo/suivi/rapport.md, commiter les deux fichiers.

Référents à suivre dans GoatCounter : dans le panneau des référents (Referrers), surveiller chatgpt.com, perplexity.ai, claude.ai, gemini.google.com et copilot.microsoft.com. Ce sont les visites qui arrivent depuis une réponse d'un moteur génératif. Noter chaque mois leur nombre à côté du relevé.

Reste à compléter par Guillaume (synthèse de tout le dépôt) :
- Aucun [À COMPLÉTER PAR GUILLAUME] dans les pages publiées du site.
- docs/geo/PRESENCE-EXTERNE.md:36 : secteur LinkedIn, à choisir dans la liste.
- docs/geo/PRESENCE-EXTERNE.md:110 : expériences de 2008 à 2013, si elles figurent sur LinkedIn.
- docs/geo/PRESENCE-EXTERNE.md:149 et :219 : autres langues et niveaux.
- docs/geo/PRESENCE-EXTERNE.md:173 : tarif journalier Malt.
- docs/geo/PRESENCE-EXTERNE.md:229 : disponibilité Malt.
- docs/geo/PRESENCE-EXTERNE.md:248, :254, :255 : créer ou non la fiche Google Business Profile ; communes de la zone ; horaires.
- docs/geo/PRESENCE-EXTERNE.md:294 : adresse de la page Trustpilot.
- docs/geo/PRESENCE-EXTERNE.md:335 : original de la photo ou nouvelle photo, 800 x 800 px au moins.
- docs/geo/CNIL-GOATCOUNTER.md:31 : durée de conservation des données dans les réglages de GoatCounter.
- docs/geo/ENTITE.md:99, :105, :142 : marqueurs historiques de P2, déjà tranchés par les annotations "→" et les faits de CLAUDE.md ; rien à faire.
- docs/geo/ETAT-DES-LIEUX.md:58, :61, :87 : constats de P0, traités depuis (délais qualitatifs, téléphone retiré, Gemfile et _config.yml ajoutés) ; rien à faire.
- docs/geo/audit/*.md : propositions de l'audit, traitées dans les entrées précédentes.

Points à vérifier :
- Après le push : partager https://dontbe.cool dans un message LinkedIn privé ou dans l'inspecteur de publication de LinkedIn pour voir la nouvelle image d'aperçu. LinkedIn garde l'ancienne en cache quelques jours.
- Relancer Lighthouse sur l'accueil.

## 2026-12-03 : réponses de Guillaume sur les profils, Trustpilot et GoatCounter (branche p7)

Fait :
- Trustpilot (https://fr.trustpilot.com/review/dontbe.cool, adresse donnée par Guillaume) : ajouté à _config.yml (social.trustpilot), au JSON-LD du ProfessionalService (sameAs) et à l'accueil, sous "Mes recommandations" : "Recommandations recueillies sur LinkedIn, Malt et Trustpilot." avec les trois liens. La page Trustpilot refuse les lectures automatiques (HTTP 403) : lien non vérifié par un robot.
- PRESENCE-EXTERNE.md : tarif journalier et disponibilité Malt non affichés ; langues reprises du CV ; expériences de 2008 à 2013 laissées telles qu'elles sont sur LinkedIn ; adresse Trustpilot.
- CNIL-GOATCOUNTER.md : GoatCounter n'a pas de réglage de durée de conservation (vérifié par Guillaume). La recommandation de 25 mois n'est pas suivie automatiquement ; ce n'est pas une condition de l'exemption. Aucune durée ajoutée aux mentions légales.
- CLAUDE.md : ces décisions ajoutées aux faits.
- index.html : last_modified_at déjà au 2026-12-03.

Reste à compléter par Guillaume :
- PRESENCE-EXTERNE.md : secteur LinkedIn (ligne 36) ; Google Business Profile, créer ou non la fiche, zone et horaires (lignes 248 à 255) ; photo d'au moins 800 x 800 px (ligne 335).
- CNIL-GOATCOUNTER.md : suppression manuelle annuelle des statistiques de plus de 25 mois, ou écart accepté.

## 2026-12-03 : Lighthouse après l'allègement de libs.min.js (branche p7)

Fait (site en ligne, Lighthouse 12 ; accueil mobile mesuré trois fois) :

| Page | Perf. | FCP | LCP | Poids | Éléments |
|---|---|---|---|---|---|
| Accueil, mobile (3 mesures) | 83, 72, 72 (avant : 79 et 72) | 2,5 à 3,5 s | 3,9 à 5,3 s | 756 à 763 Ko (avant : 788) | 2 206 (avant : 2 215) |
| Accueil, ordinateur | 97 | 0,8 s | 1,1 s | 763 Ko | 2 206 |
| FAQ, mobile | 97 | 1,7 s | 2,4 s | 118 Ko | 447 |

- Accessibilité, bonnes pratiques et SEO à 100 sur les 5 mesures, bouton pause et ligne des sources de témoignages compris.
- JavaScript inutilisé estimé : 114 -> 90 Ko.
- L'accueil mobile varie de plus de 10 points d'une mesure à l'autre : le gain de l'allègement est réel en poids mais se lit mal dans le score.
- Vérifié en ligne : img/og-dontbecool.jpg et img/guillaume-pelletier.jpg répondent (HTTP 200), og:image pointe vers la nouvelle image, gallery-init.js n'est plus chargé.

Reste (accueil mobile, gain incertain) : purge du CSS du thème, retrait de Bootstrap (seul ScrollSpy est utilisé), réduction du nombre d'éléments (2 206).

## 2026-12-03 : vérification des profils, vitesse de l'accueil, relevé de citations (branche p7)

Fait :
- Profils LinkedIn et Malt relus en ligne (lecture seule, rien modifié), comparés à PRESENCE-EXTERNE.md et aux faits de CLAUDE.md.
  - LinkedIn conforme : titre (version sans CDI), lieu, site, section Infos (une phrase d'accroche ajoutée par Guillaume en tête), expérience dontbe.cool avec les 5 projets représentatifs, services, recherche de CDI visible des recruteurs seulement.
  - Malt conforme : titre (version courte), description, expérience dontbe.cool, 5 compétences en tête (E-commerce, Marketplace, WordPress, WooCommerce, Gestion de projet web).
- Accueil, Bootstrap JS retiré de js/libs.min.js (80 Ko bruts) : seul bootstrap.ScrollSpy servait. Remplacé dans js/app-min.js par une vingtaine de lignes : le lien de la dernière section passée au-dessus de 60 % de la fenêtre reçoit la classe active (comme rootMargin -40 %), un clic fait défiler en douceur (sans animation si le visiteur demande moins d'animations). Attention : Bootstrap était collé à SplitType sur la même ligne ; la coupe s'arrête à la fin du bundle Bootstrap (après "Tooltip:...}})),"). libs.min.js : 161 -> 138 Ko gzip.
- Accueil, CSS du thème réduit : _scripts/purge_internal_css.rb accepte l'argument "home" et écrit css/home-theme.css à partir de l'accueil seul (537 -> 118 Ko bruts), avec une liste blanche pour les classes posées en JavaScript (Magnific Popup mfp-*, SplitType, pin-spacer, classes de Modernizr et de détection du navigateur, is-hidden, is-visible). index.html charge ce fichier au lieu de plugins-min.css et main-min.css, qui restent les sources.
- Accueil, Google Fonts chargée sans bloquer le rendu (media="print" puis "all", avec noscript), comme sur les pages internes.
- Vérifié : captures pleine page identiques au pixel près sur ordinateur (1350 px, clair et sombre) ; sur mobile (412 px), les écarts avant/après sont exactement ceux de deux captures successives sans changement (zones animées). Menu actif sur Accueil, Projets, À propos, Contact et entre deux sections ; clic sur un lien du menu ; fenêtre de projet (Magnific Popup) ; bouton pause des bandeaux ; bascule clair/sombre. Aucune erreur de console.
- Lighthouse mobile en local (fichiers non compressés, à titre de comparaison seulement) : performance 56 -> 62, FCP 8,6 -> 5,5 s, LCP 10,4 -> 7,5 s, poids 1 811 -> 1 324 Kio.
- Relevé de citations : docs/geo/suivi/releves.csv ne contient que l'en-tête. Aucun relevé à analyser ; rien n'a été inventé.

Reste à compléter par Guillaume :
- Premier relevé de citations : poser les 20 questions de docs/geo/suivi/requetes.csv aux moteurs, une ligne par réponse dans releves.csv, puis `ruby _scripts/rapport_citations.rb`.
- LinkedIn :
  - Kowabonga commence en février 2016 sur LinkedIn, en janvier 2016 dans les faits du site.
  - Recherche de CDI : lieux "Reims, sur site, hybride" ; le télétravail complet n'y figure pas.
  - Formation : "Polytech'Paris-Sud" sur LinkedIn et "Polytech Paris-Sud" sur Malt, "Polytech Paris-Saclay" sur le site et dans le JSON-LD. Choisir un nom et l'utiliser partout.
  - Facultatif : "Diplôme co-délivré avec l'École des Mines" dans la description de Dauphine ; compétences épinglées orientées CDI (aucun outil : choix possible) ; section Sélection composée de posts et non des liens du site.
- Malt :
  - Le tarif journalier est affiché sur le profil public, alors que la décision était de ne pas l'afficher. Le masquer si Malt le permet, sinon noter que Malt l'impose.
  - Langues différentes de LinkedIn (anglais "complète" sur Malt, "fonctionnelle" sur LinkedIn ; allemand absent de Malt). Les aligner sur le CV.
  - Préférence "En télétravail uniquement" : une rencontre en personne est possible dans l'agglomération de Reims.
  - Expériences : MyYogaConnect est intitulée "Développeur web" et ne mentionne pas la coordination ; Kowabonga et F.Iniciativas absentes.
  - Compétences au-delà des 5 premières anciennes (Vidéo, Email marketing, PHP 5) ; Paid Memberships Pro, The Events Calendar et Cahier des charges absents. Catégories : trois catégories de développeur, aucune de gestion de projet.
  - Portfolio non vérifié : Malt le masque aux visiteurs non connectés.

Points à vérifier :
- Après le push : relancer Lighthouse en ligne sur l'accueil (mobile et ordinateur) et ouvrir l'accueil sur un téléphone.
- js/app.js (source non minifiée, non chargée par le site) appelle encore bootstrap.ScrollSpy : il n'est plus à jour par rapport à app-min.js.
- À chaque changement de l'accueil ou du thème : relancer `bundle exec ruby _scripts/purge_internal_css.rb home`, sinon une nouvelle classe peut rester sans style.

## 2026-12-03 : profils corrigés par Guillaume, relecture (branche p7)

Fait :
- Relu en ligne après les corrections de Guillaume :
  - LinkedIn : Kowabonga commence en janvier 2016 ; la formation s'appelle Polytech Paris-Saclay.
  - Malt : la formation s'appelle Polytech Paris-Saclay ; les expériences sont dontbe.cool, Kowabonga (janvier à août 2016) et F.Iniciativas (septembre 2013 à décembre 2015), avec les textes de PRESENCE-EXTERNE.md ; MyYogaConnect et Communautique ne figurent plus. Lieu de travail : "Accepte de travailler sur site", Reims (jusqu'à 10 km).
- Réponses de Guillaume reportées dans CLAUDE.md et PRESENCE-EXTERNE.md :
  - LinkedIn n'a pas d'option de télétravail complet dans les lieux de la recherche de CDI. La section Infos et /parcours/ le précisent déjà.
  - Le tarif journalier reste affiché sur Malt : c'est un critère pour apparaître dans les résultats de recherche (aide Malt lue le 2026-12-03, source en commentaire). Son montant n'est écrit ni sur le site ni dans le dépôt.
- Aide Malt sur le lieu de travail lue : jusqu'à cinq villes, périmètre de 10 à 50 km, aucune zone si le travail se fait uniquement à distance. Elle ne dit pas si une zone sur site retire le profil des recherches de missions à distance.
- Aucune page du site modifiée.

Reste à compléter par Guillaume :
- Malt, lieu de travail : vérifier dans l'éditeur si la mention "Travaille majoritairement à distance", visible avant le changement, peut être gardée avec la zone de Reims.
- Malt, langues : l'anglais est "capacité professionnelle complète" sur Malt et "fonctionnelle" sur LinkedIn ; l'allemand ("capacité professionnelle limitée" sur LinkedIn) manque sur Malt.
- Malt, facultatif : compétences au-delà des 5 premières (Vidéo, Email marketing, PHP 5) ; catégories uniquement de développeur.

## 2026-12-03 : Lighthouse après le retrait de Bootstrap et la réduction du CSS de l'accueil (branche p7)

Fait (site en ligne, Lighthouse 12, après vérification que home-theme.css, le nouveau app-min.js et le nouveau libs.min.js sont servis ; accueil mobile mesuré trois fois) :

| Page | Perf. | FCP | LCP | Poids | Éléments |
|---|---|---|---|---|---|
| Accueil, mobile (3 mesures) | 83, 77, 78 (avant : 83, 72, 72) | 2,8 à 2,9 s (avant : 2,5 à 3,5) | 3,7 à 4,7 s (avant : 3,9 à 5,3) | 683 Ko (avant : 756 à 763) | 2 206 |
| Accueil, ordinateur | 97 (avant : 97) | 0,7 s | 1,2 s | 683 Ko | 2 206 |
| FAQ, mobile | 97 | 1,7 s | 2,4 s | 118 Ko | 447 |

- Accessibilité, bonnes pratiques et SEO à 100 sur les 5 mesures.
- Accueil mobile : CSS inutilisé estimé 13 Ko (avant : plus de 100 Ko) ; JavaScript inutilisé 75 Ko (avant : 90 Ko) ; CSS bloquant : home-theme.css (19 Ko compressés) et pages.css (8 Ko).
- Le score mobile reste variable d'une mesure à l'autre. Le gain se lit surtout en poids (-75 Ko) et sur le LCP.

Reste (accueil mobile) :
- LCP : 57 % du temps de la photo du hero est du "Render Delay" (environ 2,7 s sur une mesure). La photo est chargée tôt mais peinte tard. [Corrigé dans l'entrée suivante : il n'y a pas d'animation d'entrée ; la cause est l'exécution des scripts.]
- JavaScript : 75 Ko inutilisés dans libs.min.js (Modernizr, ajaxChimp, Observer de GSAP, imagesLoaded, en partie). Gain faible, coupe délicate (bibliothèques collées sur une même ligne).
- 2 206 éléments : réduction possible seulement en touchant au contenu de l'accueil.

## 2026-12-03 : scripts de l'accueil chargés après l'affichage de la photo du hero (branche p7)

Correction de l'entrée précédente : l'accueil n'a pas d'animation d'entrée. Les classes loading__fade et loading__item n'ont aucune règle CSS, et app-min.js ne contient pas de loader. Le "Render Delay" du LCP venait de l'exécution de libs.min.js et app-min.js (GSAP, SplitType, bandeaux, ScrollTrigger) : en mobile simulé, environ 1,5 s de travail non attribué et 1 s de style et de mise en page occupaient le fil principal avant que la photo soit peinte. Modernizr a été mesuré à part : 10 à 20 ms, non retenu.

Fait :
- index.html : les deux balises script defer sont remplacées par un petit script qui les ajoute (async = false, ordre gardé) quand la photo du hero est chargée et que la page a été peinte une première fois (entrée "first-contentful-paint"), puis après une image. Repli : chargement au bout de 4 s quoi qu'il arrive. Premier essai sur le seul événement load de la photo : sans effet, car la photo se charge avant que le CSS laisse peindre la page.
- index.html, en tête : le thème choisi avec le bouton clair/sombre (localStorage "template.theme") est appliqué avant le premier affichage, puisque app-min.js arrive plus tard. Le thème du système était déjà géré par le CSS (prefers-color-scheme).
- Toutes les animations concernées sont sous la ligne de flottaison ; le parallaxe de la photo part de 0 en haut de page.
- Vérifié en local : menu actif sur les 4 sections, découpage des titres (82 caractères), bouton pause des bandeaux, fenêtre de projet, bouton haut de page, thème mémorisé, mobile et ordinateur ; captures pleine page sur ordinateur identiques au pixel près à la version précédente (clair et sombre).
- Lighthouse mobile en local (fichiers non compressés, 2 mesures chacune) : performance 60-62 -> 74, FCP 5,5-5,9 -> 3,8 s, LCP 7,5-7,8 -> 4,8 s, TBT 100-110 -> 90 ms. Les scripts sont maintenant demandés après le LCP observé.

Points à vérifier :
- Après le push : Lighthouse en ligne sur l'accueil (mobile et ordinateur).
- Sur un vrai téléphone : le menu, les popups et les bandeaux répondent dès les premières secondes (ils attendent maintenant la première peinture de la page).
## 2026-12-03 : Lighthouse après le chargement différé des scripts de l'accueil (branche p7)

Fait (site en ligne, Lighthouse 12, après vérification que la nouvelle page d'accueil est servie ; accueil mobile mesuré trois fois) :

| Page | Perf. | FCP | LCP | TBT | Poids |
|---|---|---|---|---|---|
| Accueil, mobile (3 mesures) | 91, 88, 84 (avant : 83, 77, 78) | 1,9 à 2,0 s (avant : 2,8 à 2,9) | 3,2 à 3,7 s (avant : 3,7 à 4,7) | 120 à 240 ms | 684 Ko |
| Accueil, ordinateur | 99 (avant : 97) | 0,6 s | 0,8 s (avant : 1,2) | 10 ms | 684 Ko |
| FAQ, mobile | 96 | 1,8 s | 2,4 s | 0 ms | 118 Ko |

- Accessibilité, bonnes pratiques et SEO à 100 sur les 5 mesures.
- Depuis le début du chantier, accueil mobile : 69 -> 84 à 91.

Reste (accueil mobile, gains faibles) : 75 Ko de JavaScript inutilisé dans libs.min.js ; 2 206 éléments ; Render Delay du LCP encore de 1,5 à 2,1 s en simulation (pages.css et home-theme.css bloquent l'affichage).

Point à vérifier : sur un vrai téléphone, le menu, les popups et les bandeaux répondent dès les premières secondes.

## 2026-12-03 : Google Business Profile, GoatCounter, secteur LinkedIn, app.js retiré (branche p7)

Fait :
- Google Business Profile : la fiche existe déjà (précisé par Guillaume). Zone de service : Reims, Bétheny, Tinqueux, Saint-Brice-Courcelles, Cormontreuil. Horaires : du lundi au vendredi, de 9 h à 17 h. Reporté dans PRESENCE-EXTERNE.md (section 3) et dans CLAUDE.md.
- GoatCounter : Guillaume accepte l'écart avec la recommandation de 25 mois de la CNIL (pas de suppression annuelle). Reporté dans CNIL-GOATCOUNTER.md et CLAUDE.md. Les mentions légales restent sans durée de conservation.
- Secteur LinkedIn : le champ "Secteur" se trouve dans la fenêtre "Modifier le résumé" (crayon de la section d'introduction), plus bas que le titre. Lu sans rien enregistrer : la valeur actuelle est "Technologie, information et Internet". Elle convient. Source : https://www.linkedin.com/help/linkedin/answer/a595160 (aide LinkedIn, champ "Industry" de la fenêtre d'intro).
- js/app.js supprimé : source non minifiée, jamais chargée par le site, restée à l'ancienne version (bootstrap.ScrollSpy). js/app-min.js est la seule version à modifier. Le commentaire de _includes/button-hover.html pointe désormais vers app-min.js (commentaire Liquid, pas de changement visible).

Reste à compléter par Guillaume :
- Adresse publique de la fiche Google Business Profile : à fournir si elle doit être ajoutée au JSON-LD (sameAs), comme Trustpilot.
- Premier relevé de citations (docs/geo/suivi/).
- Photo d'au moins 800 x 800 px.

## 2026-12-03 : fiche Google Business Profile ajoutée au JSON-LD (branche p7)

Fait :
- Lien de partage donné par Guillaume (share.google). Il redirige vers une recherche Google sur l'entité /g/11q7z_vlfb. L'adresse Google Maps stable de la fiche en a été tirée : https://maps.google.com/?cid=2286681716504063883. Vérifiée dans Chrome : elle ouvre la fiche "dontbe.cool", dont le site web est dontbe.cool.
- _config.yml : social.google_business. _includes/jsonld.html : le sameAs du ProfessionalService liste Trustpilot et la fiche Google (sur toutes les pages, le bloc étant commun).
- check_jsonld.rb : 19 pages, aucun problème. Aucun contenu visible modifié, donc pas de last_modified_at.
- PRESENCE-EXTERNE.md : adresse de la fiche dans la section 3 et dans le tableau des annuaires.

## 2026-12-03 : premier relevé de citations (branche p7)

Fait :
- Relevé fait par Claude dans le navigateur intégré de l'application, sans compte, le 2026-12-03. Les 20 requêtes de docs/geo/suivi/requetes.csv, une nouvelle conversation par requête. Résultats dans releves.csv, rapport dans rapport.md.
- dontbe.cool n'est cité dans aucune des 46 réponses relevées : ChatGPT 0/20, Google AI Overviews 0/20, Gemini 0/6.
- Concurrents les plus cités : La Fabrique du Net (5), Codeur.com (4), IMPAAKT et La Main Web (3). Sur les requêtes locales, les moteurs citent des agences rémoises et des plateformes de freelances (Malt, Codeur.com).
- Colonne concurrents_cites : prestataires nommés dans la réponse (ChatGPT, Gemini) ; pour Google, sources de l'Aperçu IA et premiers résultats naturels quand ce sont des prestataires. Les éditeurs de logiciels et les tutoriels ne sont pas comptés comme concurrents ; ils sont notés dans l'extrait.
- _scripts/rapport_citations.rb : lecture des CSV par File.read puis CSV.parse. CSV.read échouait sur Windows avec un fichier en fins de ligne CRLF ("Any value after quoted field isn't allowed"). Vérifié sur une copie CRLF du relevé.

Moteurs non relevés :
- Perplexity : sans compte, la question renvoie vers l'inscription.
- Copilot : la page demande un compte Microsoft ("gratuit avec un compte Microsoft connecté").
- Claude.ai : redirection vers la page de connexion.
- Gemini, requêtes 7 à 20 : après 6 réponses, la réponse suivante est grisée et la page demande de se connecter. Le blocage n'a pas été contourné.

Biais à garder en tête pour comparer les relevés :
- Sans compte, ChatGPT et Gemini localisent par l'adresse IP (Reims). Sur des requêtes sans lieu, ChatGPT propose des prestataires rémois. Un relevé fait depuis une autre ville donnerait d'autres noms.
- Les réponses varient d'une session à l'autre : un relevé est un instantané, pas une mesure stable.

Reste à compléter par Guillaume :
- Relevé avec ses comptes (Perplexity, Copilot, Claude, Gemini au-delà de 6 questions), s'il veut couvrir ces moteurs. Même format, même date pour toutes les lignes d'un relevé.
- Prochain relevé : dans un mois environ, pour mesurer l'évolution.

Points à vérifier : aucun.

## 2026-12-03 : relevé de citations complété avec les comptes de Guillaume (branche p7)

Fait :
- Relevé fait par Claude dans le Chrome de Guillaume, avec ses comptes, le 2026-12-03. Même méthode : une nouvelle conversation par requête.
- Pour limiter la personnalisation : Claude.ai en mode incognito (sans mémoire ni historique) ; Gemini en discussion temporaire (réactivée avant chaque requête). Perplexity et Copilot n'ont pas été mis en mode privé.
- Résultat : dontbe.cool est cité 1 fois sur 109 réponses (relevé de l'après-midi compris). Perplexity, requête 4 (chef de projet web à Reims, e-commerce) : Guillaume Pelletier (dontbe.cool) est recommandé en premier comme interlocuteur unique, avec dontbe.cool en source, devant IMPAAKT, La Main Web, Pixodeo et Zetruc.
- Aucune citation chez Claude (0/20), Copilot (0/19), Gemini (0/20, requêtes 1 à 6 sans compte, 7 à 20 avec compte). Sur la même requête 4, Copilot, Claude et Gemini citent des agences rémoises (La Main Web, IMPAAKT, Zetruc, Octopus Web, Netcreative, Reims Digital, Axomedia, Farman Communication).
- Concurrents les plus cités sur l'ensemble : Codeur.com, IMPAAKT et La Fabrique du Net (6), La Main Web (5), Zetruc (4), Malt (3).
- Les freelances nommés par leur prénom (Claude, requête 19 ; Copilot, requête 11) ne sont pas reportés nommément dans releves.csv.

Non relevé :
- Perplexity, requêtes 11 à 20 : limite de recherches gratuites atteinte après 10 requêtes ("access will reset in a few hours").
- Copilot, requête 20 : vérification "Verify you are human" affichée. Elle n'a pas été cochée par Claude.

Biais à garder en tête :
- La citation de Perplexity peut être influencée par le compte : le nom de Guillaume figure dans le profil. dontbe.cool est cité comme source web, ce qui montre que la page est trouvée par la recherche. À confirmer par une requête sans compte ou depuis un autre compte.
- Claude a répondu sans recherche web sur la plupart des requêtes (connaissances du modèle) ; il a cherché sur la requête 4.

Reste à compléter par Guillaume :
- Perplexity, requêtes 11 à 20, après la remise à zéro du quota : à ajouter à releves.csv avec la date 2026-12-03 pour rester dans le même relevé.
- Copilot, requête 20 : cocher la vérification dans l'onglet Copilot, puis poser la question.

Points à vérifier : la citation Perplexity de la requête 4 sans être connecté à son compte.

## 2026-12-04 : relevé de citations terminé (branche p7)

Fait :
- Perplexity, requêtes 11 à 20, et Copilot, requête 20 : posées le 2026-12-04 dans le Chrome de Guillaume, avec ses comptes, une nouvelle conversation par requête. Copilot n'a pas redemandé de vérification humaine.
- Lignes datées 2026-12-03 dans releves.csv, pour qu'elles restent dans le même relevé que les 109 autres réponses (le rapport regroupe par date).
- Aucune nouvelle citation. Relevé complet : 1 citation sur 120 réponses (6 moteurs x 20 requêtes), Perplexity, requête 4.
- Concurrents les plus cités : Codeur.com et La Fabrique du Net (7), IMPAAKT et La Main Web (6), Zetruc (4), Malt (3).
- Freelances nommés par leur prénom (Perplexity, requêtes 11 et 19) : reportés par le nom de leur site ou de leur structure, pas par leur nom.

Reste à compléter par Guillaume :
- Vérifier la citation Perplexity de la requête 4 sans son compte (fenêtre de navigation privée ou autre compte).
- Prochain relevé vers début janvier 2027, mêmes requêtes.

Points à vérifier : aucun.

## 2026-12-04 : vérification de la citation Perplexity sans compte (branche p7)

Fait :
- Guillaume a posé la requête 4 ("Je cherche un chef de projet web à Reims pour créer mon site e-commerce, qui contacter ?") à Perplexity sans son compte, le 2026-12-04, et a transmis une capture.
- dontbe.cool n'est pas cité. La réponse recommande Netcreative, MarkB Solutions, FlashKode, La Main Web et Audexcom (11 sources). Elle s'ouvre sur une carte de fiches locales avec note et horaires (Netcreative 4,8 sur 68 avis, MarkB Solutions 4,3 sur 15, FlashKode 5 sur 29).
- Conclusion : la citation du relevé du 2026-12-03 n'est pas confirmée sans compte. Elle peut venir du profil Perplexity de Guillaume ou de la variabilité des réponses. La ligne reste dans releves.csv telle qu'elle a été observée ; le taux de citation sans compte est donc de 0 sur 120.
- Constat : sur les requêtes locales, Perplexity met en avant des fiches d'établissement avec avis. Les avis publiés sur la fiche Google Business Profile de dontbe.cool sont la piste la plus directe pour apparaître dans ce bloc. Non vérifié : la source exacte des fiches affichées par Perplexity.

Reste à compléter par Guillaume :
- Demander des avis clients sur la fiche Google Business Profile (les clients qui ont déjà laissé un témoignage sur LinkedIn, Malt ou Trustpilot).
- Prochain relevé vers début janvier 2027 ; refaire la requête 4 sur Perplexity avec et sans compte.

Points à vérifier : aucun.

## 2026-12-04 : vitesse de l'accueil sur mobile (branche p7)

Constat (site en ligne, Lighthouse 12 mobile, 2 mesures) : performance 95 et 89, FCP 1,9 à 2,1 s, LCP 2,4 à 3,5 s, TBT 100 ms. Pistes signalées : CSS bloquant (home-theme.css et pages.css, 0,6 à 0,8 s de gain estimé), images trop grandes (135 Ko : icônes de la section outils, photo du hero), 75 Ko de JavaScript inutilisé dans libs.min.js.

Méthode de comparaison : deux builds (avant : commit 45c9809 ; après : copie de travail), servis en local avec compression gzip (http-server -g via npx, fichiers .gz générés), Lighthouse mobile 3 fois chacun sur /index.html. Sans compression, la mesure locale est faussée.

Fait :
- css/pages.css : sous 768 px, les cinq cartes de projets de l'accueil prennent leur visuel d'environ 1000 px (fichiers déjà présents dans img/portfolio) au lieu de 1536 px. Poids de la page : 676 -> 574 Kio. Score et temps inchangés (91-92, FCP 2,4-2,5 s, LCP 2,9 s) : ces images n'étaient pas sur le chemin du premier affichage. Gain réel pour les visiteurs en données mobiles.
- Vérifié en local : visuels ~1000 px en mobile (375 px), 1536 px sur ordinateur ; fenêtre de projet, scripts, polices d'icônes, aucune erreur dans la console.

Essayé puis écarté :
- CSS intégré dans la page (include_relative de home-theme.css et pages.css) : page 33 -> 57 Ko compressés, FCP 2,4-2,5 -> 2,6 s, score 91 -> 89-90. Le poids ajouté coûte plus que la requête évitée ; l'estimation de Lighthouse ne le prend pas en compte. Commentaire laissé dans index.html.

Non fait :
- Icônes de la section outils (500 x 500 px affichées en 96 à 144 px, environ 120 Ko) : aucun outil de conversion d'images sur le poste (ImageMagick, avifenc, ffmpeg absents). Elles sont chargées en différé et ne retardent pas l'affichage.
- CSS critique (règles du haut de page intégrées, reste chargé ensuite) : gain incertain après l'essai ci-dessus, risque d'affichage sans style.
- JavaScript inutilisé de libs.min.js : déjà chargé après le premier affichage, effet sur le TBT seulement.

Conclusion : l'accueil mobile est à 89-95 en ligne. Les gains restants sont faibles ou risqués.

Points à vérifier : après le push, Lighthouse en ligne pour confirmer le poids de page (environ 100 Kio de moins).

## 2026-12-04 : Lighthouse après l'allègement des visuels de projets en mobile (branche p7)

Fait (site en ligne, Lighthouse 12, après vérification que la nouvelle version est servie ; accueil mobile mesuré trois fois) :

| Page | Perf. | FCP | LCP | TBT | Poids |
|---|---|---|---|---|---|
| Accueil, mobile (3 mesures) | 95, 91, 91 (avant, même jour : 95, 89) | 1,9 à 2,0 s | 2,4 à 3,2 s (avant : 2,4 à 3,5) | 90 à 100 ms | 582 Kio (avant : 685 Kio) |
| Accueil, ordinateur | 99 | 0,5 s | 0,9 s | 10 ms | 685 Kio |

- Mobile : les cinq visuels de projets servis sont bien ceux d'environ 1000 px ; l'ordinateur garde ceux de 1536 px.
- Accessibilité, bonnes pratiques et SEO à 100 sur les 4 mesures.
- Le score varie d'une mesure à l'autre (LCP simulé 2,4 ou 3,2 s) ; le gain de poids est stable.

Points à vérifier : aucun.

## 2026-12-04 : icônes de la section outils de l'accueil réduites (branche p7)

Fait :
- Six icônes de la section outils (target, calender, flash, chat-bubble, lab, folder) recréées en 320 x 320 px avec sharp 0.34.5 (AVIF, qualité 60, transparence gardée) : fichiers `img/features/*-320.avif`.
- Poids : 120 352 octets -> 40 197 octets pour les six (environ 80 Ko de moins). Ces images sont chargées en différé : pas d'effet attendu sur le premier affichage ni sur le LCP.
- Taille affichée : 60 à 90 px (6 à 9 rem), soit 270 px au plus sur un écran 3x ; 320 px suffit.
- Les originaux de 500 px restent, car les fenêtres de détail des cartes les utilisent.
- sharp installé avec npm dans un dossier temporaire hors du dépôt ; aucune dépendance ajoutée au site.
- Vérifié dans l'aperçu local (375 px et ordinateur) : les six icônes s'affichent, aucune erreur dans la console. `bundle exec jekyll build` sans erreur.

Reste à compléter par Guillaume : rien.

Points à vérifier : poids de l'accueil avec Lighthouse sur le site en ligne après le push.
## 2026-12-04 : Lighthouse après la réduction des icônes de la section outils (branche p7)

Fait (site en ligne, Lighthouse 12, accueil mobile mesuré trois fois) :

| Page | Perf. | FCP | LCP | TBT | Poids |
|---|---|---|---|---|---|
| Accueil, mobile (3 mesures) | 91, 91, 89 | 1,9 à 2,1 s | 2,5 à 3,1 s | 160 à 240 ms | 516 Kio (avant : 582 Kio) |
| Accueil, ordinateur | 99 | 0,5 s | 0,9 s | 10 ms | 619 Kio (avant : 685 Kio) |

- Cinq icônes sur six sont servies en 320 px (6 à 9 Ko chacune transférés).
- Incident : `img/features/target-320.avif` renvoie une 404 mise en cache par Cloudflare (`cf-cache-status: HIT`, `cache-control: max-age=31536000`). Cause : une vérification a demandé ce fichier avant la fin de la publication par GitHub Pages, et Cloudflare garde aussi les réponses 404 sous /img/ pendant un an. Sur les mesures, cette 404 (page d'erreur de 22 Ko) fait baisser les bonnes pratiques à 96 (erreur dans la console) et compte dans le poids.
- Le score de performance varie d'une mesure à l'autre ; le TBT simulé est plus élevé que lors de la mesure précédente (90 à 100 ms), sans changement de JavaScript.
- Règle pour la suite : ne pas demander l'adresse d'un nouveau fichier avant d'avoir vérifié que la page qui le cite est publiée.

Reste à compléter par Guillaume : purger dans Cloudflare l'adresse https://dontbe.cool/img/features/target-320.avif (Caching, Configuration, Custom Purge). Optionnel : ne pas mettre en cache les réponses 404 dans la règle de cache des images.

Points à vérifier : après la purge, l'icône s'affiche sur le site en ligne et les bonnes pratiques reviennent à 100.
## 2026-12-04 : vérification après la purge Cloudflare de target-320.avif (branche p7)

Fait :
- Guillaume a purgé l'adresse dans Cloudflare. `img/features/target-320.avif` répond 200 (image/avif, 9 227 octets).
- Lighthouse 12 en ligne, accueil mobile, trois mesures : performance 97, 92, 92 ; FCP 1,5 à 1,9 s ; LCP 2,2 à 3,1 s ; TBT 90 ms ; 497 à 504 Kio (582 Kio avant la réduction des icônes, 685 Kio avant l'allègement des visuels de projets). Accessibilité, bonnes pratiques et SEO à 100. Aucune réponse en erreur.

Reste à compléter par Guillaume : optionnel, ne pas mettre en cache les réponses 404 dans la règle de cache des images de Cloudflare.

Points à vérifier : aucun.
## 2026-12-04 : horaires dans le JSON-LD et dimensions des images (branche p7, suite de TODO.txt)

Fait :
- TODO.txt comparé à l'état du site. Déjà fait ou sans objet : préchargement de l'image d'accueil, pré-résolution des domaines externes (aucun appelé au chargement), descriptions des projets, Service, Review, ProfessionalService, fil d'Ariane visible, réglages mobiles. Écarté : horaires 9 h-18 h (faux), langue anglaise et AggregateRating (non validés), vidéo (aucune), plan du site des images (peu utile). Gardé pour plus tard : JavaScript inutilisé de `js/libs.min.js` (environ 75 Kio selon Lighthouse), risqué pour les animations.
- `_includes/jsonld.html` : `openingHoursSpecification` ajouté à ProfessionalService, du lundi au vendredi, de 9 h à 17 h (horaires de la fiche Google Business Profile). Format vérifié sur schema.org et sur la documentation Google LocalBusiness, sources en commentaire.
- Accueil : `width` et `height` ajoutés aux 147 images qui n'en avaient pas, avec les dimensions réelles des fichiers (lues avec sharp). Études de cas : dimensions ajoutées dans le front matter des 10 captures et reprises par `_layouts/cas.html`.
- Vérifié dans l'aperçu local (1024 px et 375 px, fenêtres de projets comprises, et une étude de cas) : taille affichée identique avec et sans les attributs pour toutes les images, car la règle `img { width: 100%; height: auto }` du thème décide de la taille ; aucune image cassée, aucune erreur dans la console. `bundle exec jekyll build` sans erreur.
- `last_modified_at` non modifié : le contenu visible des pages ne change pas.

Reste à compléter par Guillaume : rien.

Points à vérifier : après le push, l'audit Lighthouse "images sans dimensions" passe au vert sur l'accueil ; test des résultats enrichis de Google sur l'accueil pour les horaires.
## 2026-12-04 : Lighthouse après l'ajout des dimensions d'images et des horaires (branche p7)

Fait (site en ligne, Lighthouse 12, accueil mobile mesuré trois fois) :

| Page | Perf. | FCP | LCP | TBT | CLS | Poids |
|---|---|---|---|---|---|---|
| Accueil, mobile (3 mesures) | 95, 92, 92 | 1,9 à 2,0 s | 2,4 à 3,1 s | 90 à 100 ms | 0 à 0,004 | 504 Kio |
| Accueil, ordinateur | 100 | 0,5 s | 0,7 s | 10 ms | 0,006 | 607 Kio |

- Audit "images sans dimensions" au vert sur les 4 mesures (il était à moitié en échec avant).
- Accessibilité, bonnes pratiques et SEO à 100 ; aucune réponse en erreur.
- JSON-LD en ligne : `openingHoursSpecification` présent et lisible (lundi à vendredi, 09:00 à 17:00).

Reste à compléter par Guillaume : rien.

Points à vérifier : test des résultats enrichis de Google (https://search.google.com/test/rich-results) sur l'accueil, à faire dans un navigateur.
## 2026-12-04 : décision sur les avis clients et nettoyage (branche p7)

Fait :
- Décision de Guillaume : pas de demande d'avis sur la fiche Google Business Profile. Les recommandations sont demandées sur LinkedIn, plus pérennes, notamment si la recherche de CDI aboutit. Ajouté aux faits de CLAUDE.md. La piste "avis sur la fiche Google" notée plus haut dans ce journal est abandonnée.
- TODO.txt (non versionné, entièrement traité) mis à la corbeille ; sharp, installé hors du dépôt dans un dossier temporaire, supprimé.

Reste à compléter par Guillaume : demander des recommandations sur LinkedIn ; photo d'au moins 800 x 800 px ; lieu de travail sur Malt ; relevé des citations vers début janvier 2027.

Points à vérifier : aucun.
## 2026-12-04 : test des résultats enrichis de Google sur l'accueil (branche p7)

Fait (https://search.google.com/test/rich-results, exploration du 4 décembre 2026 à 15 h 11) :
- 14 éléments valides : Commerces et services à proximité (ProfessionalService) 1, Organisation 1, Extraits d'avis 12. Aucune erreur.
- Horaires lus par Google : du lundi au vendredi, ouverture 09:00, fermeture 17:00.
- 2 problèmes non critiques, voulus : champ `telephone` manquant (le téléphone n'est publié nulle part, décision du 2026-12-02) et champ `priceRange` manquant (aucun montant publié). Rien à corriger.

Reste à compléter par Guillaume : rien.

Points à vérifier : aucun.
## 2026-12-04 : Cloudflare, les erreurs 4xx des fichiers statiques ne sont plus mises en cache (branche p7)

Constat : aucune Cache Rule ni Page Rule n'existait. Les 404 sous /img/ étaient gardées par Cloudflare (`cf-cache-status: HIT`) et recevaient `cache-control: max-age=31536000`, venant du réglage de zone "Browser Cache TTL" à 1 an. Les pages HTML n'étaient pas concernées (`DYNAMIC`).

Fait (Cloudflare, Caching > Cache Rules, règle créée et active) :
- Nom : "Fichiers statiques : ne pas garder les erreurs 4xx".
- Filtre : chemin commençant par /img/, /css/ ou /js/.
- Cache eligibility : Eligible for cache. Edge TTL : "Use cache-control header if present, cache request with Cloudflare's default TTL for the response status if not" (comportement inchangé pour les fichiers valides). Status code TTL : plage 400 à 499, No store. Browser TTL non modifié.
- Sources : https://developers.cloudflare.com/cache/how-to/cache-rules/settings/ (Status code TTL, no-store) et https://developers.cloudflare.com/cache/concepts/default-cache-behavior/ (404 gardées 3 min par défaut), consultées le 2026-12-04.

Vérifié en ligne après activation :
- Adresses inexistantes sous /img/ et /css/ : 404 en `BYPASS`, sans `cache-control` ; la 404 de test mise en cache avant la règle est aussi en `BYPASS`.
- Fichiers valides (target-320.avif, pages.css, libs.min.js) : 200, `HIT` à la seconde demande, `max-age=31536000` inchangé. Accueil : `DYNAMIC`, inchangé.

Reste à compléter par Guillaume : rien.

Points à vérifier : aucun.
## 2026-12-09 : recommandation de la CPTS Reims Métropole et captures (branche p7)

Fait :
- Recommandation LinkedIn de Marion Louis (directrice de la CPTS Reims Métropole, 9 décembre 2026), lue sur le profil LinkedIn de Guillaume et reprise mot pour mot : premier témoignage du slider de l'accueil (avatar en initiales, pas de note, lien vers le site et vers les recommandations LinkedIn) et entrée dans `_data/testimonials.yml` (JSON-LD Review).
- Capture de https://www.cptsreimsmetropole.fr/ : le site refuse ses feuilles de style à Chrome sans interface (filtrage de l'hébergeur o2switch, une erreur 429 après le premier essai ; pas de contournement). Capture faite dans le Chrome de Guillaume, barre d'administration WordPress masquée sur la copie locale de la page, 3 captures d'écran assemblées. Aucun bandeau cookies affiché.
- Capture de https://trade-medical.fr/ refaite (nouveau design du site) avec Chrome sans interface, cookies non essentiels refusés. L'ancien JPEG de 181 Ko est supprimé.
- Les deux captures sont en WebP (encodage par Chrome, aucun outil téléchargé) en 240, 720 et 1440 px ; 1440 px : 95 Ko (CPTS) et 103 Ko (Trade Medical). `sizes` suit la colonne de la carte (50vw au-delà de 992 px).
- `last_modified_at` de l'accueil au 2026-12-09. Fait ajouté à CLAUDE.md. `bundle exec jekyll build` et `_scripts/check_jsonld.rb` sans erreur ; aperçu local vérifié (13 témoignages, les deux images chargées, aucune erreur dans la console).

Reste à compléter par Guillaume : années et périmètre de la refonte de la CPTS si une réalisation ou une étude de cas doit être ajoutée.

Points à vérifier : test des résultats enrichis après le push (13 extraits d'avis attendus).
## 2026-12-09 : photos de profil et liens vers la source des témoignages (branche p7)

Fait :
- Photos de profil LinkedIn de Marion Louis et de Judith Fauconnier reprises à la demande de Guillaume (avertissement donné sur le droit à l'image et les conditions de LinkedIn) : capture de la photo agrandie dans le Chrome de Guillaume, recadrage carré, WebP 240 x 240 px (9 Ko et 5 Ko) dans `img/testimonials/`. Les avatars en initiales sont retirés.
- Source de chaque témoignage relevée le 2026-12-09 et ajoutée sous le nom, sur les cartes du slider et dans les fenêtres de projets :
  - LinkedIn (recommandations) : Marion Louis, Judith Fauconnier, Monique Chartrand ;
  - Malt, recommandations : Sophie Baudin (auteure affichée comme ancienne utilisatrice), Julie Kera ;
  - Malt, avis de mission : Romain Plagnard, Antoine Spaccesi, Oscar De Poncins, Carole Lymer, Léopold Rolin, Karolle-Anne Taillé ;
  - Trustpilot : Dominique Brugerolle de Fraissinette (lien direct vers l'avis).
  - Liens Malt vers les ancres `#recommendations-section` et `#appraisals-section` du profil (pas d'adresse par avis).
- Sources et dates notées dans `_data/testimonials.yml` (`source`, `source_url`). Nom de Trade Medical lié à trade-medical.fr.
- `bundle exec jekyll build` et `_scripts/check_jsonld.rb` sans erreur ; aperçu local : 13 photos chargées, liens présents, aucune nouvelle erreur dans la console.

Reste à compléter par Guillaume : source du témoignage d'Aurore Guillot (introuvable sur LinkedIn, Malt et Trustpilot) ; prévenir Marion Louis et Judith Fauconnier de la reprise de leur photo.

Points à vérifier : aucun.
## 2026-12-09 : témoignage d'Aurore Guillot gardé sans lien de source (branche p7)

Fait : décision de Guillaume de garder le témoignage d'Aurore Guillot sans lien de source. Le supprimer aurait retiré la seule preuve client de la page réservation et le bloc d'avis de la fenêtre du projet Réservation. Noté dans CLAUDE.md.

Reste à compléter par Guillaume : rien.

Points à vérifier : aucun.
## 2026-12-09 : trois avis Malt ajoutés à l'accueil (branche p7)

Fait :
- Trois avis relevés sur le profil Malt le 2026-12-09 et absents du site, ajoutés au slider de l'accueil (texte verbatim, avatar en initiales, lien vers la section du profil Malt) et au JSON-LD via `_data/testimonials.yml` :
  - Olivier, chef de projet WordPress et WooCommerce, avis Malt du 17 juillet 2026 (5 étoiles) ;
  - Matthieu Moreau, directeur général de marketeurope, recommandation Malt du 12 octobre 2023 (sans note) ;
  - Laurent, BILBEA, avis Malt du 15 mai 2022 (5 étoiles).
- Malt n'affiche que le prénom d'Olivier et de Laurent : pas de nom de famille. Nom de l'agence d'Olivier non affiché (règle sur les agences tierces). Projets liés (Trade Medical, Écopépites) non cités sur les cartes, car Malt ne les mentionne pas.
- Note de 5 : moyenne Malt de 5,0 sur 12 évaluations, donc chaque avis est noté 5.
- Build, `_scripts/check_jsonld.rb` (761 vérifications) sans erreur ; aperçu local : 16 témoignages, aucune erreur dans la console.

Reste à compléter par Guillaume : rien. Pistes non retenues pour l'accueil : recommandations LinkedIn de Gabriel Duschinsky (2016, financement R&D) et d'anciens responsables (Lila Abid, Nicolas Sainthérant), possibles sur /parcours/.

Points à vérifier : aucun.
## 2026-12-11 : corrections de mise en page relevées par Guillaume (branche p7)

Fait :
- Icônes : le sous-ensemble des polices Phosphor (`_scripts/subset_phosphor.rb`, 2026-12-03) ne gardait que les points de code du style normal. Les icônes pleines et fines (étoiles des témoignages) étaient vides, et la croix de fermeture des fenêtres de projets, posée par le CSS (`content:"\eddb"`), manquait. Le script garde maintenant les points de code des trois styles et relève les icônes posées par le CSS du thème. Adresse des polices versionnée (`?v=20261211b`) : le cache navigateur d'un an ne garde pas l'ancienne police.
- Pages de service : le témoignage reprend la carte de l'accueil (photo, nom, fonction avec lien vers l'organisation, lien vers la source, étoiles), via `_includes/testimonial-card.html`. `_data/testimonials.yml` reçoit `photo`, et `url` / `source_url` corrigés pour Marion Louis et Judith Fauconnier.
- Pages de service : l'encadré des facteurs de budget et de délai englobe sa phrase d'introduction (`.factor-box`).
- Cartes d'outils (WooCommerce, Shopify...) : grille `auto-fit`, toute la largeur avec 2 ou 3 cartes. Audit des 17 pages internes à 1600 px : aucune autre grille avec colonne vide.
- Accueil, section À propos : espace sous le bouton "Discutons en visio !" réduit (marge du thème de 30rem ramenée à 10rem).
- Réalisations liées (pages de service) : même rendu que les liens sociaux de l'accueil (ligne cliquable, nom en grand, flèche à droite, description à la ligne).
- FAQ : ouverture et fermeture en glissé (script dans `_includes/faq-list.html`, désactivé si le visiteur demande moins d'animations).
- Page Réalisations : flèches et noms plus soulignés (règle générale des liens plus prioritaire). Icône du lien "Parcours détaillé et CV" sortie du soulignement.
- Build et `_scripts/check_jsonld.rb` sans erreur ; vérifié dans l'aperçu local.

Reste à compléter par Guillaume : rien.

Points à vérifier : après mise en ligne, affichage des étoiles et de la croix de fermeture sur le site public.
## 2026-12-11 : application mobile retirée des facteurs de la marketplace (branche p7)

Fait : à la demande de Guillaume, "une éventuelle application mobile" est retirée des facteurs de budget et de délai d'une marketplace (page budget et délais, page marketplace, fenêtre du projet sur l'accueil, réponse de la FAQ et son JSON-LD). Le point reste sur la page abonnement.

Reste à compléter par Guillaume : rien.

Points à vérifier : aucun.

## 2026-12-11 : lien vers les CGV et arrivée sur les ancres de l'accueil (branche p7)

Fait :
- Page budget et délais : le lien "section contact" (/#contact) est remplacé par un lien direct vers la page des CGV (/cgv/), qui existe depuis le 2026-12-02.
- Accueil : en arrivant d'une autre page sur /#contact (menu Contact des pages internes), le navigateur s'arrêtait environ 2 400 px au-dessus de la section, car l'accueil grandit après le saut à l'ancre. Un script recale la page sur la section pendant 4 s au plus, et s'arrête dès que le visiteur fait défiler. Vérifié : section en haut de l'écran.
- Liens "À lire aussi" et lignes de réalisations : plus aucun soulignement (règle avec !important). Audit des 18 pages : aucun lien avec icône souligné.

Reste à compléter par Guillaume : rien.

Points à vérifier : aucun.

## 2026-12-11 : aucun client associé à une extension nommée (branche p7)

Fait :
- Décision de Guillaume : ne pas lier explicitement un client à une extension ou à une solution technique, pour ne pas désigner une cible en cas de faille. Règle ajoutée à CLAUDE.md.
- Retiré du site : Dokan (Jaiio), The Events Calendar et Event Tickets Plus (Full Prana Yoga), WooCommerce Bookings et Paid Memberships Pro (échofab), Paid Memberships Pro (MyYogaConnect), YITH Request a Quote et sa version premium (Menuiserie Fenêtre), Weezevent (FAB16), Stripe (FrenchR). Endroits : 4 pages de service (cartes d'outils, réalisations liées), 4 études de cas (description, choix techniques, commentaires de sources), FAQ (8 réponses, donc aussi le JSON-LD FAQPage), fenêtres de projets de l'accueil et deux commentaires HTML.
- Les extensions restent présentées de façon générale (cartes d'outils, stack de /parcours/). WordPress/WooCommerce restent cités, c'est la plateforme affichée pour tous les projets.
- Contrôle sur le site généré : 0 association client / extension nommée (texte, JSON-LD, commentaires). Build et check_jsonld.rb sans erreur.

Reste à compléter par Guillaume : rien.

Points à vérifier : les pages de service disent encore "Je réalise mes marketplaces avec Dokan" ou "mes sites sur abonnement avec Paid Memberships Pro" et listent des réalisations du même type : le lien n'est pas explicite, mais il se déduit. Tranché par Guillaume le 2026-12-11 : phrases gardées.

## 2026-12-11 : mentions légales, ligne "Par courrier" retirée (branche p7)

Fait : à la demande de Guillaume, la ligne "Par courrier" de la section "Nous contacter" est retirée. Le contact reste l'e-mail. L'adresse reste dans la section Éditeur (obligatoire pour un entrepreneur individuel, LCEN art. 6) et dans le JSON-LD.

Reste à compléter par Guillaume : rien.

Points à vérifier : aucun.

## 2026-12-11 : fenêtre Calendly sans barre de défilement (branche p7)

Fait :
- Option Calendly `hide_event_type_details=1` ajoutée à l'ouverture de la fenêtre (`_includes/calendly.html`) : l'en-tête de l'événement (photo, nom, durée, lieu, description) est masqué. Source : https://calendly.com/help/how-to-customize-your-embed. La durée de 45 minutes reste affichée près des boutons du site.
- Fenêtre plus haute (`css/pages.css`) : hauteur de l'écran moins 32 px, jusqu'à 960 px, au lieu de 700 px. Vérifié à 1333 x 800 : plus de barre de défilement.
- Le bandeau cookies de Calendly reste affiché (`hide_gdpr_banner` non utilisé : il retirerait le recueil du consentement des visiteurs européens).

Reste à compléter par Guillaume : rien.

Points à vérifier : sur un écran de moins de 750 px de haut, une barre peut encore apparaître.

## 2026-12-11 : deux pages de service, évolutions et optimisation (branche p7)

Fait :
- Source : relecture de l'ancienne boutique (dontbecoolv3.local/boutique/, 29 fiches), services encore proposés validés par Guillaume (CLAUDE.md). Aucun tarif ni durée repris ; formules commerciales de l'ancienne boutique non reprises.
- `_data/offres.yml` : deux services hors des 5 types de projets, sans grille gestion / coût / délai (aucun niveau défini). Le gabarit `service.html`, le JSON-LD (Service), les liens "À lire aussi", le pied de page et llms.txt les prennent en compte.
- `/faire-evoluer-site-wordpress/` : ajouter réservations, devis, abonnements, marketplace, blocs et types de contenus, archives filtrables, multilingue, e-mails, sur mesure. Déroulé avec pré-production, livraisons progressives, Kanban, garantie de 1 semaine. Témoignage : Matthieu Moreau. Réalisations : Jaiio, Kaa Couture, Market Europe.
- `/optimiser-site-wordpress/` : audit UX, conversion, panier moyen, vitesse, référencement, suivi Google Analytics. Formules "audit seul" et "audit et corrections". Section panier moyen sourcée (documentation WooCommerce, produits liés). Témoignage : Carole Lymer. Réalisations : Mes Courses en Vrac, Kaa Couture, Julie Kera Photography.
- 8 Q/R ajoutées à `_data/faq.yml` (pages evolutions et optimisation), deux sections ajoutées à /faq/.
- Liens depuis l'accueil (cartes "User eXperience" et "Fonctionnalités e-commerce").
- `last_modified_at` au 2026-12-11 sur toutes les pages datées (pied de page modifié). `check_jsonld.rb` : OK (21 pages, 851 vérifications).

Reste à compléter par Guillaume :
- Témoignages choisis (Matthieu Moreau, Carole Lymer) : validés par Guillaume le 2026-12-11.
- Préciser ce qui a été optimisé sur le site de Julie Kera (le texte reprend seulement son témoignage : "Mon site a été optimisé").

Points à vérifier :
- Livrables d'audit : précisés par Guillaume le 2026-12-14 (voir entrée du 2026-12-14).
- La réponse FAQ sur Jaiio cite le passage d'un e-commerce à une marketplace (fait déjà publié dans l'étude de cas).
- La carte "User eXperience" de l'accueil liste encore le support client, le chat en direct et les Q/R produit, services non retenus le 2026-12-11. Tranché par Guillaume le 2026-12-11 : gardés sur la carte.
## 2026-12-11 : accueil, bande blanche sur la photo sous 768 px (branche p7)

Fait : sous 768 px, la ligne "Rendez-vous de 45 minutes en visio" recevait le fond opaque prévu pour l'introduction (audit A11Y-05), sur toute la largeur, et coupait la photo d'une bande. Fond limité à la largeur du texte (`css/pages.css`). Vérifié à 650 px et 375 px.

Reste à compléter par Guillaume : rien.

Points à vérifier : aucun.

## 2026-12-14 : description de l'audit UX (branche p7)

Fait : Guillaume a précisé que ses audits UX sont écrits dans un tableur aux onglets fixes (identité du site, éditorial, ergonomie, e-commerce, technique, extensions, pages, sécurité, SEO), puis restitués en visio. Page /optimiser-site-wordpress/ (étapes Audit et Restitution, carte Audit seul) et Q/R optimisation-audit mises à jour ; mention "classés par priorité" et rencontre en personne retirées de cette page. Fait ajouté à CLAUDE.md. `last_modified_at` au 2026-12-14 sur la page et sur /faq/.

Reste à compléter par Guillaume : rien. Julie Kera : Guillaume ne se souvient plus du détail (2026-12-14) ; la mention reste générale ("optimisation du site d'une photographe"), appuyée par sa recommandation Malt ("Mon site a été optimisé").

Points à vérifier : aucun.
