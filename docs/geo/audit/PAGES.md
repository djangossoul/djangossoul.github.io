# Pages auditées (2026-12-02)

Branche : `p7` (choix de Guillaume le 2026-12-02 : elle contient `geo` fusionnée et les 23 commits P7 ; `geo` est en retard).
Build : `bundle exec jekyll build` sans erreur ; `ruby _scripts/check_jsonld.rb` : 16 pages, 664 vérifications, aucun problème.

Serveur local : `ruby -run -e httpd _site -p 4001` (lancé via `.claude/launch.json`, port 4000 occupé). `bundle exec jekyll serve` n'est pas utilisé : il plante avec webrick 1.9 (voir JOURNAL P1). Le serveur ne compresse pas les fichiers.

URL locale : http://localhost:4001

| # | Page | Source | Fichier généré | URL locale |
|---|---|---|---|---|
| 1 | Accueil | `index.html` (contient aussi les CGV et mentions légales en fenêtres) | `_site/index.html` | http://localhost:4001/ |
| 2 | Service e-commerce | `_services/ecommerce.md` | `_site/chef-de-projet-site-ecommerce/index.html` | http://localhost:4001/chef-de-projet-site-ecommerce/ |
| 3 | Service marketplace | `_services/marketplace.md` | `_site/chef-de-projet-marketplace/index.html` | http://localhost:4001/chef-de-projet-marketplace/ |
| 4 | Service réservation | `_services/reservation.md` | `_site/chef-de-projet-site-reservation/index.html` | http://localhost:4001/chef-de-projet-site-reservation/ |
| 5 | Service abonnement | `_services/abonnement.md` | `_site/chef-de-projet-site-abonnement/index.html` | http://localhost:4001/chef-de-projet-site-abonnement/ |
| 6 | Service générateur de devis | `_services/generateur-de-devis.md` | `_site/chef-de-projet-generateur-de-devis/index.html` | http://localhost:4001/chef-de-projet-generateur-de-devis/ |
| 7 | Méthode | `methode.md` | `_site/methode/index.html` | http://localhost:4001/methode/ |
| 8 | Budget et délais | `budget-et-delais.md` | `_site/budget-et-delais/index.html` | http://localhost:4001/budget-et-delais/ |
| 9 | FAQ | `faq.md` + `_data/faq.yml` | `_site/faq/index.html` | http://localhost:4001/faq/ |
| 10 | Réalisations | `realisations.md` | `_site/realisations/index.html` | http://localhost:4001/realisations/ |
| 11 | Cas échofab | `_cas/echofab.md` | `_site/realisations/echofab/index.html` | http://localhost:4001/realisations/echofab/ |
| 12 | Cas Jaiio | `_cas/jaiio.md` | `_site/realisations/jaiio/index.html` | http://localhost:4001/realisations/jaiio/ |
| 13 | Cas Kaa Couture | `_cas/kaa-couture.md` | `_site/realisations/kaa-couture/index.html` | http://localhost:4001/realisations/kaa-couture/ |
| 14 | Cas Menuiserie Fenêtre | `_cas/menuiserie-fenetre.md` | `_site/realisations/menuiserie-fenetre/index.html` | http://localhost:4001/realisations/menuiserie-fenetre/ |
| 15 | Cas MyYogaConnect | `_cas/myyogaconnect.md` | `_site/realisations/myyogaconnect/index.html` | http://localhost:4001/realisations/myyogaconnect/ |
| 16 | Parcours (recruteurs) | `parcours.md` | `_site/parcours/index.html` | http://localhost:4001/parcours/ |

Fichiers non HTML : `_site/robots.txt`, `_site/llms.txt` (`llms.txt`), `_site/sitemap.xml` (plugin jekyll-sitemap, 16 URL).
Absents : aucune page 404 (`404.html`), aucune page CGV ni mentions légales séparée (fenêtres de l'accueil).

Fichiers partagés : `_layouts/`, `_includes/`, `_data/` (faq, project_types, testimonials, section_labels), `_config.yml`, `css/pages.css`, `css/main-min.css`, `css/plugins-min.css`, `js/app-min.js`, `js/libs.min.js`.

## Outils disponibles (vérifiés le 2026-12-02)
Exécutés via npx depuis un dossier temporaire hors dépôt (Gemfile et package.json non modifiés) :
- Lighthouse 12.8.2 : `npx --yes lighthouse@12 <url> --form-factor=mobile ...`
- pa11y 10.0.0 : `npx --yes pa11y <url>` (testé sur /faq/, fonctionne)
- linkinator 8.1.0 : `npx --yes linkinator <url> --recurse`
- Chrome : `C:\Program Files\Google\Chrome\Application\chrome.exe` (mode headless possible)
- Node 24.21, npm 11.19, Ruby + Bundler (Jekyll 3.10.0 via github-pages)
