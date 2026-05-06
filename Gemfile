# ============================================================
# İnziva.net — Gem Bağımlılıkları
# ============================================================
# Ruby on Rails 8 + Hotwire + PostGIS yığını.
# Tüm gem'ler topluluk projesidir, Big Tech bağımlılığı sıfır.
# ============================================================

source "https://rubygems.org"

# Çekirdek
gem "rails", "~> 8.1.3"
gem "pg", "~> 1.1"
gem "puma", ">= 5.0"
gem "bcrypt", "~> 3.1"
gem "bootsnap", require: false
gem "tzinfo-data", platforms: %i[windows jruby]
gem "dotenv-rails"

# Pagination
gem "pagy", "~> 43.5", require: "pagy"

# PostGIS — Mekansal sorgular
gem "activerecord-postgis-adapter"
gem "rgeo"

# SEO & GEO
gem "meta-tags"
gem "sitemap_generator"
gem "friendly_id"

# E-posta (Resend)
gem "resend", "~> 0.17"

# Frontend — Hotwire + Propshaft
gem "propshaft"
gem "importmap-rails"
gem "turbo-rails"
gem "stimulus-rails"
gem "jbuilder"

# Rails 8 — Solid Stack (Redis gerektirmez)
gem "solid_cache"
gem "solid_queue"
gem "solid_cable"

# Dosya işleme
gem "image_processing", "~> 1.2"

# Deploy
gem "kamal"
gem "thruster"

group :development, :test do
  gem "debug", platforms: %i[mri windows]
  gem "brakeman", require: false
  gem "bundler-audit", require: false
  gem "rubocop-rails-omakase", require: false
end

group :development do
  gem "web-console"
end
