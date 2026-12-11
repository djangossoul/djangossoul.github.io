# Réduit les polices d'icônes Phosphor aux seules icônes utilisées par le site (2026-12-03).
#
# Pourquoi : les trois polices (normale, Fill, Light) pesaient 310 Ko en woff2 pour une quinzaine
# d'icônes. Sur mobile, elles se téléchargeaient en même temps que la photo du hero.
#
# Usage, après `bundle exec jekyll build` :
#   bundle exec ruby _scripts/subset_phosphor.rb
#   bundle exec ruby _scripts/purge_internal_css.rb
#   bundle exec jekyll build
# Écrit fonts/Phosphor/subset/*.woff (versionnés). À relancer quand une page utilise une nouvelle icône
# (classe ph-...), sinon l'icône ne s'affiche pas.
#
# Méthode : les icônes sont relevées dans les classes ph-* de toutes les pages de _site, puis leurs
# points de code dans css/plugins-min.css. Dans chaque police TrueType d'origine (fonts/Phosphor/*.ttf),
# les numéros de glyphes sont conservés et les glyphes inutilisés sont vidés. Les tables de ligatures
# (GSUB, GPOS, GDEF) et les noms de glyphes (post) sont retirés. La police est écrite en WOFF 1 (zlib).
require "zlib"

ROOT = File.expand_path("..", __dir__)
SITE = File.join(ROOT, "_site")
FONTS = %w[Phosphor Phosphor-Fill Phosphor-Light].freeze
OUT_DIR = File.join(ROOT, "fonts/Phosphor/subset")
DROP = %w[GSUB GPOS GDEF DSIG kern].freeze

pages = Dir.glob(File.join(SITE, "**/*.html"))
abort "Aucune page dans _site : lancer jekyll build d'abord." if pages.empty?
# Les scripts du site comptent aussi : app-min.js remplace l'icône pause par play (bandeaux défilants).
sources = pages + Dir.glob(File.join(ROOT, "js/app*.js"))
names = sources.flat_map { |f| File.read(f, encoding: "utf-8").scan(/\bph-([a-z][a-z0-9-]*)/).flatten }.uniq - %w[fill light bold thin duotone]
css = File.read(File.join(ROOT, "css/plugins-min.css"), encoding: "utf-8")
# Chaque style a ses propres points de code (2026-12-11) : .ph.ph-star = ed28, .ph-fill.ph-star = ed29,
# .ph-light.ph-star = ed2b. Le premier sous-ensemble ne gardait que ceux de .ph : les icônes pleines (étoiles
# des témoignages) et fines étaient vides. Chaque police garde les points de code de toutes les classes.
PREFIXES = { "Phosphor" => "ph", "Phosphor-Fill" => "ph-fill", "Phosphor-Light" => "ph-light" }.freeze
codepoints = names.flat_map do |n|
  found = PREFIXES.values.filter_map do |pre|
    m = css.match(/\.#{pre}\.ph-#{Regexp.escape(n)}:before\{content:"\\([0-9a-f]+)"\}/)
    m && m[1].to_i(16)
  end
  abort "Icône inconnue dans plugins-min.css : ph-#{n}" if found.empty?
  found
end.uniq
# Icônes posées par le CSS du thème, sans classe ph-* (2026-12-11) : par exemple la croix de fermeture
# des fenêtres de projets (.mfp-close::before, content:"\eddb"). Elles manquaient au premier sous-ensemble.
theme_css = %w[css/home-theme.css css/internal-theme.css].map { |f| File.read(File.join(ROOT, f), encoding: "utf-8") }.join
css_icons = theme_css.scan(/\{[^{}]*font-family:\s*"?Phosphor[^{}]*\}/).flat_map { |rule| rule.scan(/content:\s*"\\([0-9a-f]{4,5})"/i).flatten }
codepoints = (codepoints + css_icons.map { |h| h.to_i(16) }).uniq
puts "Icônes posées par le CSS : #{css_icons.uniq.join(' ')}"

def u16(s, o) = s.byteslice(o, 2).unpack1("n")
def i16(s, o) = s.byteslice(o, 2).unpack1("s>")
def u32(s, o) = s.byteslice(o, 4).unpack1("N")

def checksum(data)
  d = data + ("\0" * ((4 - data.bytesize % 4) % 4))
  d.unpack("N*").sum & 0xFFFFFFFF
end

def read_tables(font)
  n = u16(font, 4)
  (0...n).to_h do |i|
    e = 12 + 16 * i
    [font.byteslice(e, 4), font.byteslice(u32(font, e + 8), u32(font, e + 12))]
  end
end

def cmap_lookup(cmap, cps)
  subs = (0...u16(cmap, 2)).map { |i| [u16(cmap, 4 + 8 * i), u16(cmap, 6 + 8 * i), u32(cmap, 8 + 8 * i)] }
  sub = subs.find { |p, e, _| p == 3 && e == 10 } || subs.find { |p, e, _| p == 3 && e == 1 } || subs.first
  off = sub[2]
  fmt = u16(cmap, off)
  map = {}
  if fmt == 12
    (0...u32(cmap, off + 12)).each do |g|
      s, e, gid = cmap.byteslice(off + 16 + 12 * g, 12).unpack("N3")
      cps.each { |cp| map[cp] = gid + cp - s if cp.between?(s, e) }
    end
  elsif fmt == 4
    segx2 = u16(cmap, off + 6)
    ends = off + 14
    starts = ends + segx2 + 2
    deltas = starts + segx2
    ranges = deltas + segx2
    (0...segx2 / 2).each do |k|
      e = u16(cmap, ends + 2 * k)
      s = u16(cmap, starts + 2 * k)
      d = u16(cmap, deltas + 2 * k)
      r = u16(cmap, ranges + 2 * k)
      cps.each do |cp|
        next unless cp.between?(s, e)
        map[cp] = if r.zero?
                    (cp + d) & 0xFFFF
                  else
                    g = u16(cmap, ranges + 2 * k + r + 2 * (cp - s))
                    g.zero? ? 0 : (g + d) & 0xFFFF
                  end
      end
    end
  else
    abort "Format de cmap non géré : #{fmt}"
  end
  map
end

def glyph_range(loca, long, gid)
  long ? [u32(loca, 4 * gid), u32(loca, 4 * gid + 4)] : [u16(loca, 2 * gid) * 2, u16(loca, 2 * gid + 2) * 2]
end

def components(glyph)
  return [] if glyph.bytesize < 10 || i16(glyph, 0) >= 0
  out = []
  o = 10
  loop do
    flags = u16(glyph, o)
    out << u16(glyph, o + 2)
    o += 4 + (flags & 0x1 != 0 ? 4 : 2)
    o += 2 if flags & 0x8 != 0
    o += 4 if flags & 0x40 != 0
    o += 8 if flags & 0x80 != 0
    break if flags & 0x20 == 0
  end
  out
end

def build_sfnt(tables, flavor)
  tags = tables.keys.sort
  n = tags.size
  es = (Math.log2(n)).floor
  search = 16 * (2**es)
  head = [flavor, n, search, es, 16 * n - search].pack("Nn4")
  offset = 12 + 16 * n
  dir = +""
  body = +""
  tags.each do |t|
    d = tables[t]
    dir << [t, checksum(d), offset + body.bytesize, d.bytesize].pack("a4N3")
    body << d << ("\0" * ((4 - d.bytesize % 4) % 4))
  end
  head + dir + body
end

def to_woff(tables, flavor, sfnt_size)
  tags = tables.keys.sort
  dir = +""
  data = +""
  offset = 44 + 20 * tags.size
  tags.each do |t|
    orig = tables[t]
    comp = Zlib::Deflate.deflate(orig, Zlib::BEST_COMPRESSION)
    comp = orig if comp.bytesize >= orig.bytesize
    dir << [t, offset + data.bytesize, comp.bytesize, orig.bytesize, checksum(orig)].pack("a4N4")
    data << comp << ("\0" * ((4 - comp.bytesize % 4) % 4))
  end
  total = 44 + dir.bytesize + data.bytesize
  ["wOFF", flavor, total, tags.size, 0, sfnt_size, 1, 0, 0, 0, 0, 0, 0].pack("a4NNnnNnnN5") + dir + data
end

Dir.mkdir(OUT_DIR) unless Dir.exist?(OUT_DIR)
FONTS.each do |name|
  font = File.binread(File.join(ROOT, "fonts/Phosphor/#{name}.ttf"))
  flavor = u32(font, 0)
  tables = read_tables(font)
  head = tables["head"].dup
  long = i16(head, 50) == 1
  num = u16(tables["maxp"], 4)
  loca = tables["loca"]
  glyf = tables["glyf"]
  map = cmap_lookup(tables["cmap"], codepoints)
  missing = codepoints.reject { |cp| map[cp].to_i.positive? }
  abort "#{name} : points de code absents #{missing.map { |c| c.to_s(16) }.join(', ')}" unless missing.empty?
  keep = [0] + map.values
  queue = keep.dup
  until queue.empty?
    g = queue.shift
    s, e = glyph_range(loca, long, g)
    components(glyf.byteslice(s, e - s)).each { |c| next if keep.include?(c); keep << c; queue << c }
  end
  new_glyf = +""
  offsets = []
  (0...num).each do |g|
    offsets << new_glyf.bytesize
    next unless keep.include?(g)
    s, e = glyph_range(loca, long, g)
    new_glyf << glyf.byteslice(s, e - s)
    new_glyf << ("\0" * ((4 - new_glyf.bytesize % 4) % 4))
  end
  offsets << new_glyf.bytesize
  tables["glyf"] = new_glyf
  tables["loca"] = offsets.pack("N*")
  head[50, 2] = [1].pack("n")
  head[8, 4] = [0].pack("N")
  tables["head"] = head
  post = tables["post"].byteslice(0, 32).dup
  post[0, 4] = [0x00030000].pack("N")
  tables["post"] = post
  DROP.each { |t| tables.delete(t) }
  sfnt = build_sfnt(tables, flavor)
  head[8, 4] = [(0xB1B0AFBA - checksum(sfnt)) & 0xFFFFFFFF].pack("N")
  tables["head"] = head
  woff = to_woff(tables, flavor, build_sfnt(tables, flavor).bytesize)
  File.binwrite(File.join(OUT_DIR, "#{name}.woff"), woff)
  puts format("%-15s %d glyphes gardés sur %d, %d octets", name, keep.uniq.size, num, woff.bytesize)
end
puts "Icônes : #{names.sort.join(' ')}"
