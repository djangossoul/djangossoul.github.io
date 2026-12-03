# Réduit le CSS du thème Blayden aux règles utilisées par les pages internes (2026-12-03).
#
# Pourquoi : les pages internes chargeaient plugins-min.css et main-min.css en entier (environ 525 Ko
# non compressés), alors qu'elles n'en utilisent qu'une petite partie. Lighthouse mesurait environ 2 s
# de rendu bloqué sur mobile. L'accueil a reçu le même traitement le 2026-12-03 (mode "home" ci-dessous).
#
# Usage, après `bundle exec jekyll build` :
#   bundle exec ruby _scripts/purge_internal_css.rb
#   bundle exec ruby _scripts/purge_internal_css.rb home
#   bundle exec jekyll build
# Sans argument : écrit css/internal-theme.css, à partir des pages internes.
# Avec "home" (ajouté le 2026-12-03) : écrit css/home-theme.css, à partir de l'accueil seul, avec une liste
# blanche plus large pour les classes ajoutées en JavaScript sur l'accueil (Magnific Popup, SplitType,
# ScrollTrigger, détection du navigateur et de Modernizr, classes posées par app-min.js).
# Fichiers versionnés. À relancer quand un gabarit, un include, une page, plugins-min.css ou main-min.css change.
#
# Méthode : chaque sélecteur est testé avec Nokogiri sur toutes les pages HTML de _site sauf l'accueil,
# sans ses pseudo-classes. Un sélecteur est gardé s'il correspond à un élément, si Nokogiri ne sait pas
# le lire, ou s'il contient une classe ajoutée en JavaScript (SAFELIST). @font-face et @keyframes sont
# gardés tels quels.
require "nokogiri"

ROOT = File.expand_path("..", __dir__)
SITE = File.join(ROOT, "_site")
SOURCES = %w[css/plugins-min.css css/main-min.css].freeze
HOME = ARGV[0] == "home"
OUTPUT = File.join(ROOT, HOME ? "css/home-theme.css" : "css/internal-theme.css")
SAFELIST = if HOME
             /\b(no-touch|touch|calendly|is-active|is-hidden|is-visible|active|show|open|loaded|js|no-js|svg|no-svg|chrome|webkit|safari|firefox|win|mac|linux|mobile|ios|android|ie|edge|word|char|line|pin-spacer|typed-cursor)\b|mfp-|color-scheme/
           else
             /\b(no-touch|touch|calendly|is-active|active|show|open|loaded)\b|color-scheme/
           end

index = File.join(SITE, "index.html")
pages = HOME ? [index] : Dir.glob(File.join(SITE, "**/*.html")).reject { |f| f == index }
abort "Aucune page dans _site : lancer jekyll build d'abord." if pages.empty?
DOCS = pages.map { |f| Nokogiri::HTML5(File.read(f, encoding: "utf-8")) }

# Découpe un texte CSS en éléments de premier niveau : [:rule, prelude, body] ou [:stmt, texte].
def parse(css)
  items = []
  i = 0
  start = 0
  n = css.length
  while i < n
    c = css[i]
    if c == "/" && css[i + 1] == "*"
      j = css.index("*/", i + 2) || n
      css[start...i].strip.empty? and start = j + 2
      i = j + 2
      next
    elsif c == '"' || c == "'"
      i = skip_string(css, i)
      next
    elsif c == ";"
      stmt = css[start..i].strip
      items << [:stmt, stmt] unless stmt.empty?
      start = i + 1
    elsif c == "{"
      prelude = css[start...i].strip
      close = matching_brace(css, i)
      items << [:rule, prelude, css[(i + 1)...close]]
      i = close + 1
      start = i
      next
    end
    i += 1
  end
  items
end

def skip_string(css, i)
  q = css[i]
  i += 1
  while i < css.length
    return i + 1 if css[i] == q
    i += 2 and next if css[i] == "\\"
    i += 1
  end
  i
end

def matching_brace(css, i)
  depth = 0
  while i < css.length
    c = css[i]
    if c == '"' || c == "'"
      i = skip_string(css, i)
      next
    elsif c == "/" && css[i + 1] == "*"
      i = (css.index("*/", i + 2) || css.length) + 2
      next
    elsif c == "{"
      depth += 1
    elsif c == "}"
      depth -= 1
      return i if depth.zero?
    end
    i += 1
  end
  css.length - 1
end

# Sépare une liste de sélecteurs sur les virgules de premier niveau.
def split_selectors(prelude)
  out = []
  depth = 0
  cur = +""
  prelude.each_char do |ch|
    depth += 1 if "([".include?(ch)
    depth -= 1 if ")]".include?(ch)
    if ch == "," && depth.zero?
      out << cur
      cur = +""
    else
      cur << ch
    end
  end
  out << cur
  out.map(&:strip).reject(&:empty?)
end

# Retire pseudo-classes et pseudo-éléments pour tester la présence de l'élément.
def matchable(sel)
  s = sel.dup
  s.gsub!(/::?[a-zA-Z-]+\((?:[^()]|\([^()]*\))*\)/) do |m|
    m.start_with?(":not(", ":is(", ":where(", ":has(") ? m : ""
  end
  s.gsub!(/:not\((?:[^()]|\([^()]*\))*\)/, "")
  s.gsub!(/::?(?!is\(|where\(|has\()[a-zA-Z-]+/, "")
  s = s.strip
  s = "*" if s.empty?
  s += "*" if s.match?(/[>+~]\z/)
  s = s.gsub(/([>+~])\s*([>+~])/, "\\1 * \\2")
  s
end

CACHE = {}
def used?(sel)
  return true if sel.match?(SAFELIST)
  return true if sel.match?(/^(html|body|:root|\*)/) && !sel.include?(".") && !sel.include?("#")
  m = matchable(sel).gsub(/\A:root/, "html")
  CACHE.fetch(m) do
    CACHE[m] = begin
      DOCS.any? { |d| !d.at_css(m).nil? }
    rescue StandardError
      true
    end
  end
end

def purge(items)
  out = +""
  items.each do |item|
    if item[0] == :stmt
      out << item[1] << "\n" if item[1].start_with?("@charset", "@import")
      next
    end
    _, prelude, body = item
    if prelude.start_with?("@media", "@supports", "@layer")
      inner = purge(parse(body))
      out << "#{prelude}{#{inner}}\n" unless inner.strip.empty?
    elsif prelude.start_with?("@font-face", "@keyframes", "@-webkit-keyframes", "@property", "@page")
      out << "#{prelude}{#{body}}\n"
    elsif prelude.start_with?("@")
      out << "#{prelude}{#{body}}\n"
    else
      kept = split_selectors(prelude).select { |s| used?(s) }
      out << "#{kept.join(',')}{#{body}}\n" unless kept.empty?
    end
  end
  out
end

result = +"/* Généré par _scripts/purge_internal_css.rb#{HOME ? ' home' : ''} à partir de #{SOURCES.join(' et ')}. Ne pas modifier à la main. */\n"
before = 0
SOURCES.each do |src|
  css = File.read(File.join(ROOT, src), encoding: "utf-8")
  before += css.bytesize
  result << "/* #{src} */\n" << purge(parse(css))
end
File.write(OUTPUT, result)
puts "#{pages.size} pages, #{before} octets -> #{result.bytesize} octets (#{OUTPUT})"
