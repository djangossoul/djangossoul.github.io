# Rapport de suivi des citations de dontbe.cool par les moteurs génératifs (P9, 2026-12-03).
#
# Lit docs/geo/suivi/releves.csv et docs/geo/suivi/requetes.csv, écrit docs/geo/suivi/rapport.md :
# taux de citation par moteur et par type de projet, évolution par rapport au relevé précédent,
# concurrents les plus cités.
#
# Usage : ruby _scripts/rapport_citations.rb [dossier]
# (dossier par défaut : docs/geo/suivi). Bibliothèque standard de Ruby uniquement.
# Écrit en Ruby et non en Python : Python n'est pas installé sur le poste, Ruby l'est (Jekyll).
#
# Format de releves.csv : date (AAAA-MM-JJ), moteur, requete_id, cite (oui/non), url_citee,
# concurrents_cites (séparés par des points-virgules), extrait. Un relevé = toutes les lignes d'une même date.
require "csv"

MOTEURS = ["ChatGPT", "Claude", "Perplexity", "Gemini", "Google AI Overviews", "Copilot"].freeze
dir = ARGV[0] || File.expand_path("../docs/geo/suivi", __dir__)

# Lecture en chaîne puis CSV.parse : CSV.read échoue sur Windows avec des fins de ligne CRLF
# et des caractères accentués ("Any value after quoted field isn't allowed", constaté le 2026-12-03, csv 3.3.7).
lire_csv = ->(nom) { CSV.parse(File.read(File.join(dir, nom), encoding: "bom|utf-8"), headers: true) }
requetes = lire_csv.("requetes.csv").to_h { |r| [r["id"], r] }
releves = lire_csv.("releves.csv").map(&:to_h)
releves.each do |r|
  r["cite"] = %w[oui o yes y 1 true].include?(r["cite"].to_s.strip.downcase)
  r["type_projet"] = requetes.dig(r["requete_id"].to_s.strip, "type_projet") || "inconnu"
end

dates = releves.map { |r| r["date"] }.compact.uniq.sort
out = +"# Suivi des citations de dontbe.cool\n\n"
out << "Rapport généré par `_scripts/rapport_citations.rb` le #{Time.now.strftime('%Y-%m-%d')}. Ne pas modifier à la main.\n\n"

if dates.empty?
  out << "Aucun relevé dans releves.csv pour l'instant.\n"
  File.write(File.join(dir, "rapport.md"), out)
  puts "Aucun relevé."
  exit
end

dernier = dates.last
precedent = dates[-2]
par_date = releves.group_by { |r| r["date"] }

def taux(lignes)
  return nil if lignes.empty?
  (100.0 * lignes.count { |r| r["cite"] } / lignes.size).round
end

def cellule(lignes)
  t = taux(lignes)
  t.nil? ? "-" : "#{t} % (#{lignes.count { |r| r['cite'] }}/#{lignes.size})"
end

def evolution(actuel, avant)
  a = taux(actuel)
  b = taux(avant || [])
  return "-" if a.nil? || b.nil?
  d = a - b
  d.zero? ? "=" : format("%+d pts", d)
end

out << "Relevé le plus récent : #{dernier} (#{par_date[dernier].size} réponses)."
out << (precedent ? " Relevé précédent : #{precedent}.\n\n" : " Pas de relevé précédent.\n\n")
out << "Relevés disponibles : #{dates.join(', ')}.\n\n"

[["Taux de citation par moteur", "moteur", MOTEURS | releves.map { |r| r["moteur"] }.compact.uniq],
 ["Taux de citation par type de projet", "type_projet", %w[ecommerce marketplace reservation abonnement devis] | releves.map { |r| r["type_projet"] }.uniq]].each do |titre, cle, valeurs|
  out << "## #{titre}\n\n| #{cle == 'moteur' ? 'Moteur' : 'Type de projet'} | #{dernier} | #{precedent || 'Précédent'} | Évolution |\n|---|---|---|---|\n"
  valeurs.each do |v|
    actuel = par_date[dernier].select { |r| r[cle] == v }
    avant = precedent ? par_date[precedent].select { |r| r[cle] == v } : nil
    next if actuel.empty? && (avant.nil? || avant.empty?)
    out << "| #{v} | #{cellule(actuel)} | #{avant ? cellule(avant) : '-'} | #{evolution(actuel, avant)} |\n"
  end
  out << "| **Total** | #{cellule(par_date[dernier])} | #{precedent ? cellule(par_date[precedent]) : '-'} | #{evolution(par_date[dernier], precedent && par_date[precedent])} |\n\n"
end

out << "## Requêtes du dernier relevé où dontbe.cool est cité\n\n"
cites = par_date[dernier].select { |r| r["cite"] }
if cites.empty?
  out << "Aucune.\n\n"
else
  cites.sort_by { |r| r["requete_id"].to_i }.each do |r|
    q = requetes.dig(r["requete_id"].to_s.strip, "requete") || "requête #{r['requete_id']}"
    out << "- #{r['moteur']}, #{r['requete_id']}. #{q}#{r['url_citee'].to_s.empty? ? '' : " : #{r['url_citee']}"}\n"
  end
  out << "\n"
end

out << "## Concurrents les plus cités\n\n| Concurrent | #{dernier} | Tous les relevés |\n|---|---|---|\n"
compte = Hash.new(0)
compte_dernier = Hash.new(0)
releves.each do |r|
  r["concurrents_cites"].to_s.split(";").map(&:strip).reject(&:empty?).uniq.each do |c|
    compte[c] += 1
    compte_dernier[c] += 1 if r["date"] == dernier
  end
end
if compte.empty?
  out << "| Aucun | - | - |\n"
else
  compte.sort_by { |c, n| [-compte_dernier[c], -n, c] }.first(15).each { |c, n| out << "| #{c} | #{compte_dernier[c]} | #{n} |\n" }
end

File.write(File.join(dir, "rapport.md"), out)
puts "Rapport écrit : #{File.join(dir, 'rapport.md')} (#{releves.size} lignes, #{dates.size} relevés)"
