source "https://rubygems.org"

# Reproduit en local le build de GitHub Pages (versions figées par la gem github-pages).
# Source : https://github.com/github/pages-gem
gem "github-pages", group: :jekyll_plugins

# Nécessaires sous Windows et Ruby 3.x pour jekyll serve / build.
gem "webrick"
platforms :windows, :jruby do
  gem "tzinfo", ">= 1", "< 3"
  gem "tzinfo-data"
end
gem "wdm", ">= 0.1.0", platforms: [:windows]
