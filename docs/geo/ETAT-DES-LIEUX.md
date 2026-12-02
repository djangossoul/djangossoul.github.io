# État des lieux du dépôt (P0, 2026-12-01)

Branche de travail : `geo`, créée depuis `main` (dernier commit `be9369b Improving SEO`, 52 commits au total).

## Nature du site

Le dépôt n'est pas un projet Jekyll structuré. C'est un site statique d'une seule page (`index.html`, environ 336 Ko), publié sur le domaine `dontbe.cool` (fichier `CNAME`).

| Élément Jekyll | Présent ? |
|---|---|
| `_config.yml` | Non |
| `Gemfile` / `Gemfile.lock` | Non |
| `_layouts/` | Non |
| `_includes/` | Non |
| `_data/`, `_posts/`, collections | Non |
| Plugins Jekyll déclarés | Non (aucune configuration) |
| `.nojekyll` | Non |
| Front matter ou balises Liquid dans `index.html` | Non |

Conséquences :
- Hébergement confirmé par Guillaume (capture des réglages, 2026-12-01) : GitHub Pages, source "Deploy from a branch", branche `main`, dossier `/ (root)`, domaine personnalisé `dontbe.cool`. Sans `.nojekyll`, GitHub Pages passe le dépôt dans Jekyll avec ses réglages par défaut. Les fichiers sans front matter sont copiés tels quels.
- Cloudflare est placé devant GitHub Pages : la page d'accueil répond avec `Server: cloudflare` et `Cache-Control: max-age=600`. Les réglages Cloudflare (cache, blocage des robots d'IA) s'appliquent donc en plus de `robots.txt`.
- `_config.yml` ajouté en P0 bis pour exclure les fichiers de travail de la publication.
- Le réglage du domaine affichait "DNS Check in Progress" au moment de la capture, alors que le site était en ligne. À revérifier plus tard.
- Un fichier `.htaccess` (Apache Server Configs v2.11.0) est présent. GitHub Pages ne l'interprète pas : ses règles (cache, compression, en-têtes) n'ont aucun effet sur dontbe.cool.
- Sur ce poste, Ruby 3.2 et Bundler sont installés (`C:\Ruby32-x64\bin`), mais aucune gem `jekyll` ni `github-pages`. La commande `bundle exec jekyll build` ne peut donc pas s'exécuter en l'état.

## Arborescence

```
/
├── .htaccess          configuration Apache (h5bp)
├── CNAME              dontbe.cool
├── README.md          2 lignes
├── TODO.txt           non suivi par git (fichier personnel, non modifié)
├── index.html         page unique (modifications locales non commitées, hors chantier GEO)
├── robots.txt
├── sitemap.xml
├── css/               main(.min).css, plugins(.min).css, loaders/
├── js/                app(.min).js, gallery-init.js, libs.min.js
├── fonts/             Fontawesome, Phosphor
└── img/               343 fichiers : favicon, features, icons, portfolio, services, testimonials, works, og-image.jpg
```

## Contenu de index.html (aspects SEO / GEO)

- `<html lang="fr">`, un seul `<h1>`, sections ancrées : `home`, `portfolio`, `about`, `services`, `resume`, `contact`.
- `<title>`, meta description, meta keywords, canonical `https://dontbe.cool/`, hreflang `fr` et `x-default`, Open Graph, Twitter Card.
- Trois blocs JSON-LD :
  - `ProfessionalService` (nom, adresse, téléphone, géolocalisation, zone de 50 km, `sameAs` LinkedIn) ;
  - `BreadcrumbList` pointant vers des ancres de la même page ;
  - `FAQPage` de 8 questions.
- Scripts tiers : Calendly (widget de prise de rendez-vous), Youform, Google Fonts.

### Écarts avec les faits de CLAUDE.md (à traiter dans une phase ultérieure)

1. **Montants publiés** : la FAQ JSON-LD (question "Quel est le coût d'un site WordPress sur-mesure ?") cite des fourchettes en euros. La règle du chantier est : aucun montant publié.
2. **Délais chiffrés** : la FAQ JSON-LD cite des durées (1 mois, 2 mois, 2 à 3 mois). Les faits n'autorisent que les niveaux qualitatifs (court / moyen / long). [À COMPLÉTER PAR GUILLAUME : ces durées sont-elles à conserver ?]
3. **Adresse** : le JSON-LD indique Reims, code postal 51100. Les faits indiquent Bétheny 51450.
4. **Zone desservie** : le JSON-LD limite `areaServed` à un cercle de 50 km. Les faits couvrent aussi la France entière à distance et la francophonie.
5. **Contact** : l'e-mail `hi@dontbe.cool` n'apparaît pas dans le JSON-LD. Un numéro de téléphone y figure ; il n'est pas listé dans les faits. [À COMPLÉTER PAR GUILLAUME : conserver le téléphone ?]
6. **Positionnement** : le JSON-LD et les meta décrivent un "freelance web spécialisé WordPress". Le positionnement retenu est "chef de projet web pour entrepreneurs". Les types de projets "contenus sur abonnement" et "générateur de devis" n'apparaissent pas dans les meta.
7. **Personne** : aucun objet `Person` (Guillaume Pelletier, formation, parcours) n'est déclaré en JSON-LD.
8. **FAQ** : plusieurs réponses contiennent des affirmations à valider mot pour mot (formation incluse, Stripe/PayPal, conformité RGPD, Hugo). La FAQ existe en JSON-LD ; vérifier qu'elle est aussi visible dans le HTML de la page. <!-- Google exige que le contenu balisé soit visible : https://developers.google.com/search/docs/appearance/structured-data/sd-policies (à revérifier en phase dédiée) -->

## robots.txt

- Autorise tout (`User-agent: *`, `Allow: /`), avec `Crawl-delay: 1`.
- Bloque `/js/`, `/css/`, `/img/`, `/*.json$` et `/?*` pour tous les robots sauf Googlebot et Bingbot (qui ont leur propre groupe `Allow: /`).
- Bloque AhrefsBot, SemrushBot, DotBot.
- Aucune règle spécifique aux robots des moteurs génératifs (GPTBot, OAI-SearchBot, ClaudeBot, PerplexityBot, Google-Extended, etc.). Ils relèvent donc du groupe `*`. <!-- noms exacts des user-agents à vérifier sur la documentation officielle de chaque éditeur avant toute modification -->
- Point à vérifier : le blocage de `/img/` et `/css/` empêche les robots du groupe `*` de récupérer les images (dont `og-image.jpg`) et la mise en page.

## sitemap.xml

- Une seule URL : `https://dontbe.cool/`, `lastmod` 2025-11-07, généré par xml-sitemaps.com.
- Référencé dans robots.txt.

## Absents

- `llms.txt` : absent.
- Pages dédiées par type de projet, page "à propos" séparée, page FAQ visible : absentes (site d'une seule page).
- Configuration d'exclusion de fichiers : si GitHub Pages passe le dépôt dans Jekyll, `CLAUDE.md`, `docs/geo/*.md` et `TODO.txt` risquent d'être publiés sur dontbe.cool. <!-- GitHub Pages active par défaut jekyll-optional-front-matter, qui rend les .md sans front matter : https://docs.github.com/en/pages/setting-up-a-github-pages-site-with-jekyll/about-github-pages-and-jekyll (à revérifier) -->

## Décisions à prendre avant la phase suivante

- [À COMPLÉTER PAR GUILLAUME] Ajouter un `Gemfile` (gem `github-pages`) et un `_config.yml` minimal (avec `exclude: [CLAUDE.md, docs, TODO.txt, README.md]`) pour rendre `bundle exec jekyll build` possible et éviter la publication des fichiers de travail ?
