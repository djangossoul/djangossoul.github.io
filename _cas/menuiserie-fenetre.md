---
title: "Cas client : Menuiserie Fenêtre, devis en ligne | dontbe.cool"
description: "Menuiserie Fenêtre : un parcours de devis en ligne avec YITH Request a Quote, construit à partir des règles de calcul de l'artisan par Guillaume Pelletier."
h1: "Menuiserie Fenêtre : du fichier de chiffrage au devis en ligne"
breadcrumb: "Menuiserie Fenêtre"
client: "Menuiserie Fenêtre"
secteur: "Rénovation et isolation de fenêtres en bois"
pays: "France"
annee: "2021-2024"
project_type: devis
site_url: "https://menuiserie-fenetre.fr/"
testimonial:
  author: "Romain Plagnard"
  role: "co-gérant de Menuiserie Fenêtre"
  text: "Guillaume est quelqu'un de sympa, dispo, réactif et sérieux. Rare dans le monde des développeurs. Je le recommande vivement pour son travail et son professionnalisme."
images:
  - { src: "/img/cas/menuiserie-fenetre/produit.jpg", width: 1400, height: 1524, alt: "Fiche produit de Menuiserie Fenêtre : la hauteur, la largeur et les options de vitrage calculent le prix, puis le bouton Ajouter au devis", caption: "La fiche produit : les mesures et les options calculent le prix avant l'ajout au devis." }
  - { src: "/img/cas/menuiserie-fenetre/demande-de-devis.jpg", width: 1400, height: 1524, alt: "Page de demande de devis de Menuiserie Fenêtre : récapitulatif des options et des dimensions, frais de livraison et bouton Demander un devis", caption: "La demande de devis reprend les options et les mesures saisies." }
date: 2026-12-01
last_modified_at: 2026-12-03
published: true # publication demandée par Guillaume le 2026-12-01 (accord client non noté)
---
<!-- Contexte : https://menuiserie-fenetre.fr/ et https://menuiserie-fenetre.fr/11_qui-sommes-nous/ (lus le 2026-12-01). Le reste : réponses de Guillaume dans docs/geo/QUESTIONS-CAS.md.
YITH Request a Quote for WooCommerce : https://wordpress.org/plugins/yith-woocommerce-request-a-quote/ (premium : "“Accept” button automatically redirects users to the checkout page where they can pay the quote.", lu le 2026-12-01). -->

## Contexte {#contexte}

Menuiserie Fenêtre est une entreprise de rénovation et d'isolation de fenêtres en bois, avec un atelier à Cras-sur-Reyssouze, dans l'Ain. Son site permet de demander un devis en ligne, de réserver un appel et de commander.

## Enjeu {#enjeu}

Proposer un devis en ligne alors que le prix dépend des mesures de chaque fenêtre et de règles de calcul propres à l'entreprise.

## Décisions de pilotage et choix techniques {#decisions}

- Le parcours de devis part du fichier de chiffrage de l'entreprise : métrage, acompte et solde.
- L'extension YITH Request a Quote for WooCommerce pour gérer les devis.
- Deux issues possibles : le client paie l'acompte en ligne, ou l'équipe traite sa demande.
- Une documentation utilisateur pour l'équipe.
- Le suivi des conversions.
- La maintenance et la sécurité du site dans la durée.

## Rôle de Guillaume Pelletier {#role}

Guillaume Pelletier a mené le projet seul.

