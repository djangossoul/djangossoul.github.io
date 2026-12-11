---
title: "Chef de projet générateur de devis | dontbe.cool"
description: "Création d'un générateur de devis ou d'un simulateur de prix sur votre site : cadrage, développement ou coordination. Près de Reims ou à distance."
h1: "Chef de projet pour votre générateur de devis"
breadcrumb: "Générateur de devis"
breadcrumb_parent: { label: "Projets", url: "/#portfolio" }
project_type: devis
sisters: [ecommerce, reservation]
last_modified_at: 2026-12-11
temoignage: "Romain Plagnard"
permalink: /chef-de-projet-generateur-de-devis/
---
{: .page-lead}
Je suis Guillaume Pelletier, chef de projet web près de Reims (dontbe.cool). Un générateur de devis calcule un prix à partir des choix de votre client, directement sur votre site. Je m'adresse aux artisans et aux entreprises dont les prix dépendent de mesures, d'options ou de conditions. Je cadre vos règles de calcul, puis je développe l'outil ou je coordonne son développement. Je travaille en visio partout en France et en francophonie.

## Pour quels projets {#pour-quels-projets}

- Transformer le fichier de chiffrage d'un artisan en devis en ligne, avec métrage, acompte et solde.
- Proposer un simulateur d'aides publiques en plusieurs étapes.
- Laisser le client configurer visuellement un produit sur mesure avant de commander.
- Permettre au client d'accepter puis de payer un devis en ligne.

## Comment je pilote le projet {#pilotage}

Votre interlocuteur est Guillaume Pelletier, chef de projet web à Reims, du cadrage à la formation. Chaque générateur de devis suit le même déroulé :

1. **Cadrage** : je pars de votre façon de chiffrer aujourd'hui, par exemple votre fichier de calcul, et j'en écris les règles.
2. **Choix techniques** : je choisis entre un formulaire avec champs de calcul, une extension de devis pour WooCommerce et un développement sur mesure.
3. **Conception** : je conçois les étapes du formulaire et la présentation du prix ou du devis.
4. **Développement ou coordination** : je développe l'outil en PHP ou en React, ou je coordonne son développement.
5. **Recette** : je compare les résultats du générateur avec vos propres calculs sur des cas réels.
6. **Mise en ligne** : je mets l'outil en production et je vous propose le suivi des conversions avec Google Analytics.
7. **Formation** : je forme votre équipe à la mise à jour des prix et des règles, et je fournis une documentation.

## Ce qui fait varier le budget et le délai {#budget-delai}

{% include project-grid.html only="devis" %}

<div class="factor-box" markdown="1">

Les facteurs qui font varier le budget et le délai d'un générateur de devis :

- le nombre de variables saisies par le client ;
- la complexité des règles de calcul ;
- l'export du devis en PDF ;
- l'envoi du devis par e-mail ;
- la connexion à un CRM ;
- l'acceptation et le paiement du devis en ligne.
{: .factor-list}

</div>

Je ne publie pas de tarif pour un générateur de devis. Le budget et le délai exacts figurent dans le devis, après l'analyse de vos besoins. Voir aussi [budget et délais](/budget-et-delais/).

## Quelle solution choisir {#choix-techniques}

Le choix dépend de la complexité de vos règles de calcul. Il dépend aussi de ce qui suit le prix : une simple estimation, une demande de devis, ou une commande payée en ligne.

<!-- Sources consultées le 2026-12-01 :
YITH Request a Quote for WooCommerce : https://wordpress.org/plugins/yith-woocommerce-request-a-quote/ ("let your customers request a custom quote for every product." ; "FREE VERSION" ; "CHECK THE PREMIUM VERSION" ; premium : "Admin can manually create and send custom quotes from backend" ; "“Accept” button automatically redirects users to the checkout page where they can pay the quote.") et https://yithemes.com/themes/plugins/yith-woocommerce-request-a-quote/ ("the quote will be converted to an order")
Formulaire avec champs de calcul : approche générique, aucune extension nommée (les fonctions de calcul de Gravity Forms n'ont pas pu être confirmées sur sa documentation le 2026-12-01). -->

<div class="tool-cards" markdown="1">

<div class="tool-card" markdown="1">

### Formulaire avec champs de calcul

- **Choisir si** votre prix se calcule avec quelques champs et des règles qui changent peu.
- **Parce qu'**une extension de formulaires WordPress calcule le prix à partir des réponses, sans développement spécifique.
- **À prévoir** : quand les règles se multiplient, le formulaire devient difficile à maintenir.

</div>

<div class="tool-card" markdown="1">

### Extension de devis pour WooCommerce (par exemple YITH Request a Quote for WooCommerce)

- **Choisir si** vous avez une boutique WooCommerce et que certains produits se vendent sur devis.
- **Parce que** le client demande un devis au lieu d'acheter directement. Avec la version premium, vous lui envoyez le devis, il l'accepte puis le paie, et le devis devient une commande. Menuiserie Fenêtre utilise cette version premium.
- **À prévoir** : le parcours complet, de l'envoi du devis au paiement, demande la version premium payante.

</div>

<div class="tool-card" markdown="1">

### Développement sur mesure (PHP ou React)

- **Choisir si** vos calculs sont complexes ou se font en plusieurs étapes, et qu'aucune extension ne les reproduit.
- **Parce que** l'outil reproduit exactement vos règles de chiffrage, sans les limites d'une extension.
- **À prévoir** : un budget et un délai plus élevés, et une documentation pour mettre à jour les prix et les règles.

</div>

</div>

## Réalisations liées {#realisations}

{% include cas-link.html %}
- [Menuiserie Fenêtre](https://menuiserie-fenetre.fr/){:target="_blank" rel="noopener"}<br>parcours de devis en ligne construit à partir du fichier de chiffrage de l'artisan (métrage, acompte et solde), documentation utilisateur et suivi des conversions.
- <span class="link-lines__name">Ecologis Énergies</span><br>simulateur personnalisé d'aides publiques à la rénovation énergétique, sous la forme d'un formulaire à plusieurs étapes.
- [Kaa Couture](/realisations/kaa-couture/)<br>configurateur visuel en 2D d'une robe sur mesure (2020), mis en place avec une extension.
{: .link-lines}

## Questions fréquentes {#faq}

{% include faq-list.html page="devis" %}
