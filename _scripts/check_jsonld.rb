#!/usr/bin/env ruby
# frozen_string_literal: true
#
# Vérifie le JSON-LD du site généré (P5 du chantier GEO).
# Usage : bundle exec jekyll build && ruby _scripts/check_jsonld.rb [_site]
# Bibliothèque standard Ruby uniquement. Code de sortie 1 si une vérification échoue.
#
# Contrôles :
# - chaque page HTML contient exactement un bloc application/ld+json, en JSON valide, avec un @graph ;
# - Person (#guillaume), ProfessionalService (#dontbecool) et WebSite (#website) sont présents avec leurs champs requis ;
# - aucun prix publié (priceRange, offers, price) ;
# - pages de service : un Service (serviceType, provider -> #dontbecool, areaServed) ;
# - FAQPage : chaque question et chaque réponse figurent mot pour mot dans le texte visible de la page ;
# - pages internes : BreadcrumbList dont les libellés correspondent au fil d'Ariane visible ;
# - accueil : une Review par témoignage, sans aggregateRating, dont le texte figure dans la page.

require "json"
require "cgi"

SITE = ARGV[0] || "_site"
BASE = "https://dontbe.cool"
abort "Dossier introuvable : #{SITE} (lancez d'abord bundle exec jekyll build)" unless Dir.exist?(SITE)

$errors = []
$checks = 0

def check(cond, page, msg)
  $checks += 1
  $errors << "#{page} : #{msg}" unless cond
end

def visible_text(html)
  t = html.gsub(/<script\b.*?<\/script>/mi, " ")
          .gsub(/<style\b.*?<\/style>/mi, " ")
          .gsub(/<!--.*?-->/m, " ")
          .gsub(/<[^>]+>/, " ")
  CGI.unescapeHTML(t).gsub(/\s+/, " ")
end

def norm(s) = s.to_s.gsub(/\s+/, " ").strip

def find_all(graph, type) = graph.select { |n| Array(n["@type"]).include?(type) }

def deep_keys(obj, acc = [])
  case obj
  when Hash then obj.each { |k, v| acc << k; deep_keys(v, acc) }
  when Array then obj.each { |v| deep_keys(v, acc) }
  end
  acc
end

pages = Dir.glob(File.join(SITE, "**", "*.html")).sort
abort "Aucune page HTML dans #{SITE}" if pages.empty?

pages.each do |file|
  rel = "/" + file.delete_prefix(SITE).delete_prefix("/").sub(/index\.html\z/, "")
  html = File.read(file, encoding: "UTF-8")
  blocks = html.scan(/<script type="application\/ld\+json">(.*?)<\/script>/m).flatten
  check(blocks.size == 1, rel, "#{blocks.size} bloc(s) JSON-LD au lieu de 1")
  next if blocks.empty?

  data = begin
    JSON.parse(blocks.first)
  rescue JSON::ParserError => e
    check(false, rel, "JSON invalide : #{e.message[0, 120]}")
    next
  end

  graph = data["@graph"]
  check(graph.is_a?(Array) && !graph.empty?, rel, "@graph absent ou vide")
  next unless graph.is_a?(Array)
  text = visible_text(html)

  # Aucun prix.
  keys = deep_keys(data)
  %w[priceRange offers price aggregateRating].each do |k|
    check(!keys.include?(k), rel, "propriété interdite présente : #{k}")
  end

  # Entités communes.
  person = graph.find { |n| n["@id"] == "#{BASE}/#guillaume" }
  check(person && person["@type"] == "Person", rel, "Person #guillaume absente")
  if person
    %w[name jobTitle alumniOf knowsAbout sameAs].each { |k| check(!person[k].to_s.empty?, rel, "Person.#{k} manquant") }
    check(Array(person["sameAs"]).any? { |u| u.include?("linkedin.com") }, rel, "Person.sameAs sans LinkedIn")
  end
  org = graph.find { |n| n["@id"] == "#{BASE}/#dontbecool" }
  check(org && org["@type"] == "ProfessionalService", rel, "ProfessionalService #dontbecool absent")
  if org
    %w[name url email address areaServed founder].each { |k| check(!org[k].to_s.empty?, rel, "ProfessionalService.#{k} manquant") }
    check(org.dig("founder", "@id") == "#{BASE}/#guillaume", rel, "founder ne pointe pas vers #guillaume")
    check(org.dig("address", "postalCode") == "51450", rel, "code postal différent de 51450")
    check(org["knowsLanguage"] == "fr", rel, "knowsLanguage différent de fr")
  end
  check(graph.any? { |n| n["@id"] == "#{BASE}/#website" && n["@type"] == "WebSite" }, rel, "WebSite #website absent")

  # Pages de service.
  if rel.start_with?("/chef-de-projet-")
    svc = find_all(graph, "Service").first
    check(svc, rel, "Service absent")
    if svc
      check(!svc["serviceType"].to_s.empty?, rel, "Service.serviceType manquant")
      check(svc.dig("provider", "@id") == "#{BASE}/#dontbecool", rel, "Service.provider incorrect")
      check(!svc["areaServed"].to_s.empty?, rel, "Service.areaServed manquant")
    end
  end

  # Études de cas : Article (P6). Pour tester les cas non publiés : bundle exec jekyll build --unpublished
  if rel.match?(%r{\A/realisations/[^/]+/\z})
    art = find_all(graph, "Article").first
    check(art, rel, "Article absent")
    if art
      %w[headline datePublished about].each { |k| check(!art[k].to_s.empty?, rel, "Article.#{k} manquant") }
      check(art.dig("author", "@id") == "#{BASE}/#guillaume", rel, "Article.author ne pointe pas vers #guillaume")
      check(art.dig("publisher", "@id") == "#{BASE}/#dontbecool", rel, "Article.publisher incorrect")
      check(text.include?(norm(art["headline"])), rel, "titre de l'Article absent du HTML")
    end
  end

  # FAQPage : contenu identique au HTML visible.
  find_all(graph, "FAQPage").each do |faq|
    qs = Array(faq["mainEntity"])
    check(!qs.empty?, rel, "FAQPage sans question")
    qs.each do |q|
      check(text.include?(norm(q["name"])), rel, "question absente du HTML : #{q['name'][0, 60]}")
      answer = q.dig("acceptedAnswer", "text")
      check(text.include?(norm(answer)), rel, "réponse absente du HTML : #{answer.to_s[0, 60]}")
    end
  end
  if rel.start_with?("/chef-de-projet-") || rel == "/faq/"
    check(!find_all(graph, "FAQPage").empty?, rel, "FAQPage attendue")
  end

  # Fil d'Ariane.
  crumbs = find_all(graph, "BreadcrumbList").first
  if rel == "/"
    check(crumbs.nil?, rel, "BreadcrumbList inattendue sur l'accueil")
  else
    check(crumbs, rel, "BreadcrumbList absente")
    if crumbs
      visible = html[/<nav class="breadcrumb-nav".*?<\/nav>/m].to_s
      Array(crumbs["itemListElement"]).each do |item|
        check(visible_text(visible).include?(norm(item["name"])), rel, "élément du fil d'Ariane absent du HTML : #{item['name']}")
      end
    end
  end

  # Avis sur l'accueil.
  if rel == "/"
    reviews = find_all(graph, "Review")
    check(!reviews.empty?, rel, "aucune Review")
    reviews.each do |r|
      check(r.dig("itemReviewed", "@id") == "#{BASE}/#dontbecool", rel, "Review non rattachée à #dontbecool")
      check(!r.dig("author", "name").to_s.empty?, rel, "Review sans auteur")
      check(text.include?(norm(r["reviewBody"])), rel, "texte d'avis absent du HTML : #{r['reviewBody'].to_s[0, 60]}")
      check(text.include?(norm(r.dig("author", "name"))), rel, "auteur d'avis absent du HTML : #{r.dig('author', 'name')}")
    end
  end
end

puts "#{pages.size} pages, #{$checks} vérifications."
if $errors.empty?
  puts "OK : aucun problème détecté."
else
  puts "#{$errors.size} problème(s) :"
  $errors.each { |e| puts "  - #{e}" }
  exit 1
end
