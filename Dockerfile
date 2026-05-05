# ============================================================
# İnziva.net — Geliştirme ve Üretim Dockerfile
# ============================================================
# Ruby on Rails 8 + PostGIS destekli uygulama konteyneri.
# Multi-stage build ile hem geliştirme hem üretim için kullanılır.
# ============================================================

FROM ruby:3.3-slim AS base

# Temel sistem bağımlılıkları
RUN apt-get update -qq && \
    apt-get install --no-install-recommends -y \
    build-essential \
    libpq-dev \
    libgeos-dev \
    libproj-dev \
    libyaml-dev \
    curl \
    git \
    nodejs \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /app

# Gem bağımlılıklarını kur
COPY Gemfile Gemfile.lock ./
RUN bundle install

# Uygulama kodunu kopyala
COPY . .

# Rails sunucusunu başlat
EXPOSE 3000
CMD ["rails", "server", "-b", "0.0.0.0"]
