# İnziva.net — Bağımsız Teknoloji Yığını Analizi

> *"Hiçbir Big Tech şirketine bağımlı olmayan, tamamen özgür ve bağımsız bir altyapı."*

---

## Kısıtlar (Kırmızı Çizgiler)

| Dışlanan | Kapsam |
|----------|--------|
| Apple | Swift, Safari-only API'ler, CloudKit |
| Google | Go (kısmen), Angular, Firebase, GCP, V8-bağımlı araçlar |
| Microsoft | C#, .NET, TypeScript (Microsoft projesi), Azure, GitHub Actions, VS Code uzantı bağımlılığı |
| Amazon | AWS SDK'ları, AWS-native servisler |
| Vercel | Next.js, Vercel platform, Turborepo |
| Meta | React, React Native |

**Not:** TypeScript, Microsoft'un projesidir. Next.js, Vercel'in projesidir. React, Meta'nın projesidir. Bu üçü dışlanır.

---

## Bağımsız Alternatifler — Karşılaştırma

### Backend Dilleri

| Dil/Framework | Sahip/Topluluk | SEO | Hız | Güvenlik | Olgunluk | GEO/PostGIS |
|---------------|----------------|-----|-----|----------|----------|-------------|
| **Ruby on Rails** | Topluluk (Matz/DHH) | ★★★★★ | ★★★☆☆ | ★★★★☆ | ★★★★★ | ★★★★☆ |
| **Elixir/Phoenix** | Topluluk (José Valim) | ★★★★☆ | ★★★★★ | ★★★★★ | ★★★★☆ | ★★★☆☆ |
| **Python/Django** | Topluluk (PSF) | ★★★★★ | ★★★☆☆ | ★★★★★ | ★★★★★ | ★★★★★ |
| **Rust/Actix** | Topluluk (Mozilla kökenli, bağımsız) | ★★★☆☆ | ★★★★★ | ★★★★★ | ★★★☆☆ | ★★★☆☆ |
| **PHP/Laravel** | Topluluk | ★★★★★ | ★★★☆☆ | ★★★★☆ | ★★★★★ | ★★★★☆ |

### Frontend Alternatifleri (React/Next.js olmadan)

| Framework | Sahip/Topluluk | SEO (SSR) | Hız | Bağımsızlık | Öğrenme Eğrisi |
|-----------|----------------|-----------|-----|-------------|----------------|
| **Hotwire/Turbo** (Rails ile) | Topluluk/37signals | ★★★★★ | ★★★★☆ | ★★★★★ | ★★★★★ |
| **LiveView** (Elixir ile) | Topluluk | ★★★★★ | ★★★★★ | ★★★★★ | ★★★☆☆ |
| **HTMX + Alpine.js** | Topluluk (Big Sky Software) | ★★★★★ | ★★★★★ | ★★★★★ | ★★★★★ |
| **SvelteKit** | Topluluk (Rich Harris/Vercel'e geçti!) | ★★★★☆ | ★★★★★ | ★★☆☆☆ | ★★★★☆ |
| **Nuxt.js (Vue)** | Topluluk | ★★★★★ | ★★★★☆ | ★★★★☆ | ★★★★☆ |
| **Vanilla JS + Web Components** | W3C Standardı | ★★★★★ | ★★★★★ | ★★★★★ | ★★★☆☆ |

**Dikkat:** SvelteKit, Rich Harris'in Vercel'e katılmasıyla Vercel ekosisteminin parçası oldu. Dışlanmalı.

---

## Önerilen Yığınlar (3 Senaryo)

---

### Senaryo A: Ruby on Rails + Hotwire (Önerilen — En Dengeli)

```
┌─────────────────────────────────────────────────────────┐
│                    KULLANICI (Tarayıcı/PWA)              │
└────────────────────────┬────────────────────────────────┘
                         │ HTTPS
                         ▼
┌─────────────────────────────────────────────────────────┐
│              Reverse Proxy (Caddy veya Nginx)            │
│              + Let's Encrypt SSL (otomatik)              │
└────────────────────────┬────────────────────────────────┘
                         │
                         ▼
┌─────────────────────────────────────────────────────────┐
│                  Ruby on Rails 8                         │
│                                                         │
│  ┌─────────────┐  ┌──────────────┐  ┌──────────────┐  │
│  │  Hotwire    │  │   Turbo      │  │  Stimulus    │  │
│  │  (Frontend) │  │  (Navigasyon)│  │  (JS sprinkle)│ │
│  └─────────────┘  └──────────────┘  └──────────────┘  │
│                                                         │
│  ┌─────────────┐  ┌──────────────┐  ┌──────────────┐  │
│  │  ActiveRecord│ │  Action Cable │  │  Solid Queue │  │
│  │  + PostGIS  │  │  (Realtime)  │  │  (Arka plan) │  │
│  └─────────────┘  └──────────────┘  └──────────────┘  │
│                                                         │
│  ┌─────────────┐  ┌──────────────┐  ┌──────────────┐  │
│  │ Solid Cache │  │  Kamal       │  │  Propshaft   │  │
│  │ (Önbellek)  │  │  (Deploy)    │  │  (Assets)    │  │
│  └─────────────┘  └──────────────┘  └──────────────┘  │
└────────────────────────┬────────────────────────────────┘
                         │
                         ▼
┌─────────────────────────────────────────────────────────┐
│              PostgreSQL 16 + PostGIS 3.4                 │
│              (Mekansal sorgular, full-text search)       │
└─────────────────────────────────────────────────────────┘
```

**Neden Rails?**

| Avantaj | Açıklama |
|---------|----------|
| Tam bağımsız | Ruby, Matz tarafından yaratılmış topluluk projesi. Rails, 37signals/DHH. Hiçbir Big Tech bağı yok. |
| SEO mükemmel | Server-side rendering varsayılan. Her sayfa tam HTML olarak sunulur. Crawler dostu. |
| Hotwire = SPA hissi, JS framework'süz | Turbo Drive + Turbo Frames ile sayfa yenilemesiz navigasyon. React/Vue gerektirmez. |
| Rails 8 yenilikleri | Solid Cache, Solid Queue, Kamal deploy — Redis bile gerektirmez artık. |
| PostGIS entegrasyonu | `activerecord-postgis-adapter` gem'i ile doğal destek. |
| Kamal ile deploy | Docker tabanlı, herhangi bir VPS'e deploy. AWS/GCP/Azure gerektirmez. |
| Olgunluk | 20 yıllık ekosistem, binlerce gem, kanıtlanmış güvenlik. |

**Dezavantajlar:**
- Ruby, Python/PHP kadar yaygın değil (Türkiye'de geliştirici bulmak biraz zor)
- Çok yüksek trafik (100K+ eşzamanlı) için ek optimizasyon gerekir
- Hotwire öğrenme eğrisi (React'ten farklı mental model)

---

### Senaryo B: Elixir/Phoenix + LiveView (En Hızlı — İleri Seviye)

```
┌─────────────────────────────────────────────────────────┐
│                    KULLANICI                             │
└────────────────────────┬────────────────────────────────┘
                         │ HTTPS + WebSocket
                         ▼
┌─────────────────────────────────────────────────────────┐
│                Phoenix Framework (Elixir)                │
│                                                         │
│  ┌─────────────────┐  ┌────────────────────────────┐   │
│  │   LiveView      │  │   Phoenix Channels          │   │
│  │   (Realtime UI) │  │   (WebSocket, harita sync)  │   │
│  └─────────────────┘  └────────────────────────────┘   │
│                                                         │
│  ┌─────────────────┐  ┌────────────────────────────┐   │
│  │   Ecto + PostGIS│  │   Oban (Background Jobs)   │   │
│  └─────────────────┘  └────────────────────────────┘   │
│                                                         │
│  BEAM VM (Erlang) — Milyonlarca eşzamanlı bağlantı     │
└────────────────────────┬────────────────────────────────┘
                         │
                         ▼
┌─────────────────────────────────────────────────────────┐
│              PostgreSQL 16 + PostGIS 3.4                 │
└─────────────────────────────────────────────────────────┘
```

**Neden Elixir/Phoenix?**

| Avantaj | Açıklama |
|---------|----------|
| Tam bağımsız | Elixir, José Valim'in topluluk projesi. Erlang VM üzerinde çalışır. |
| Eşzamanlılık kralı | BEAM VM, milyonlarca WebSocket bağlantısını tek sunucuda taşır |
| LiveView = JS yazmadan dinamik UI | Harita etkileşimleri bile sunucu tarafında yönetilebilir |
| SEO | LiveView SSR desteği var, crawler'lar tam HTML görür |
| Hata toleransı | "Let it crash" felsefesi — bir hata tüm sistemi çökertmez |
| Düşük gecikme | Harita tile istekleri ve mekan sorguları mikrosaniye seviyesinde |

**Dezavantajlar:**
- Türkiye'de Elixir geliştiricisi bulmak çok zor
- Öğrenme eğrisi dik (fonksiyonel programlama paradigması)
- PostGIS entegrasyonu Rails kadar olgun değil
- Ekosistem (kütüphane sayısı) Rails'e göre küçük

---

### Senaryo C: Python/Django + HTMX (En Pratik — Geliştirici Bulma Kolaylığı)

```
┌─────────────────────────────────────────────────────────┐
│                    KULLANICI                             │
└────────────────────────┬────────────────────────────────┘
                         │ HTTPS
                         ▼
┌─────────────────────────────────────────────────────────┐
│              Caddy (Reverse Proxy + Auto SSL)            │
└────────────────────────┬────────────────────────────────┘
                         │
                         ▼
┌─────────────────────────────────────────────────────────┐
│              Django 5.x + Gunicorn/Uvicorn               │
│                                                         │
│  ┌──────────────┐  ┌──────────────┐  ┌──────────────┐ │
│  │ Django Views │  │  HTMX        │  │  Alpine.js   │ │
│  │ (SSR HTML)   │  │  (AJAX part.)│  │  (Minimal JS)│ │
│  └──────────────┘  └──────────────┘  └──────────────┘ │
│                                                         │
│  ┌──────────────┐  ┌──────────────┐  ┌──────────────┐ │
│  │ GeoDjango    │  │  Celery      │  │  Django REST │ │
│  │ (PostGIS)    │  │  (Arka plan) │  │  (API ops.)  │ │
│  └──────────────┘  └──────────────┘  └──────────────┘ │
└────────────────────────┬────────────────────────────────┘
                         │
                         ▼
┌─────────────────────────────────────────────────────────┐
│              PostgreSQL 16 + PostGIS 3.4                 │
└─────────────────────────────────────────────────────────┘
```

**Neden Django?**

| Avantaj | Açıklama |
|---------|----------|
| Tam bağımsız | Python, PSF (Python Software Foundation) topluluk projesi. Django, DSF. |
| GeoDjango | PostGIS entegrasyonu en olgun olan framework. Mekansal sorgular birinci sınıf vatandaş. |
| HTMX + Alpine.js | Sıfır JS framework bağımlılığı. HTML-first yaklaşım. |
| SEO mükemmel | Server-side rendering varsayılan. Sitemap, meta tag yönetimi kolay. |
| Geliştirici havuzu | Türkiye'de Python/Django geliştiricisi bulmak en kolay. |
| Güvenlik | Django'nun güvenlik geçmişi mükemmel (CSRF, XSS, SQL injection koruması built-in). |
| Admin paneli | Django Admin, küratör paneli için hazır altyapı sunar. |

**Dezavantajlar:**
- Python, Ruby'ye göre daha yavaş (ama bu ölçekte fark etmez)
- HTMX ile karmaşık harita etkileşimleri için ek JS gerekebilir
- Celery + Redis bağımlılığı (arka plan işleri için)

---

## Ortak Altyapı (Her Senaryo İçin)

### Harita Katmanı (Tamamen Bağımsız)

| Bileşen | Teknoloji | Bağımsızlık |
|---------|-----------|-------------|
| Harita render | **MapLibre GL JS** | BSD lisansı, Mapbox'tan fork, topluluk yönetiminde |
| Tile kaynağı | **OpenStreetMap** | Topluluk projesi, tamamen özgür |
| Tile sunucu | **Martin** (Rust) veya **TileServer GL** | Açık kaynak, self-hosted |
| Tile formatı | **PMTiles** | Protomaps projesi, tek dosya, CDN dostu |
| Geocoding | **Nominatim** (self-hosted) veya **Photon** | OSM verisi, tamamen bağımsız |
| Routing | **OSRM** veya **Valhalla** | Açık kaynak, self-hosted |
| Arama | **Meilisearch** | Açık kaynak, Rust tabanlı, hızlı |

### Hosting (Big Tech Olmadan)

| Seçenek | Açıklama | Konum | Fiyat |
|---------|----------|-------|-------|
| **Hetzner** | Alman şirketi, mükemmel fiyat/performans | Almanya/Finlandiya | €4-20/ay |
| **OVHcloud** | Fransız şirketi, Avrupa veri merkezi | Fransa/Almanya | €5-25/ay |
| **Contabo** | Alman, çok ucuz VPS | Almanya | €4-15/ay |
| **Scaleway** | Fransız, geliştirici dostu | Fransa/Hollanda | €7-30/ay |
| **Türk alternatif** | Turhost, Natro, MediaNova | Türkiye | ₺200-800/ay |

**Önerilen:** Hetzner Cloud (Almanya) — fiyat/performans kralı, KVKK/GDPR uyumlu.

### Deploy Stratejisi

```
Geliştirme → Git push → CI/CD (Woodpecker CI veya Drone — açık kaynak)
                              │
                              ▼
                    Docker image build
                              │
                              ▼
                    Kamal (Rails) veya Ansible ile VPS'e deploy
                              │
                              ▼
                    Caddy reverse proxy + auto SSL
```

**CI/CD alternatifleri (GitHub Actions/GitLab CI yerine):**
- **Woodpecker CI** — Drone'un açık kaynak fork'u, self-hosted
- **Forgejo Actions** — Gitea fork'u, GitHub Actions uyumlu syntax
- **Concourse CI** — Topluluk projesi

**Git hosting (GitHub/GitLab yerine):**
- **Forgejo** — Self-hosted, hafif, topluluk yönetiminde
- **Gitea** — Self-hosted Git platformu
- **Codeberg** — Forgejo tabanlı, ücretsiz hosting (Almanya)

### CDN (Cloudflare alternatifi)

| Seçenek | Açıklama |
|---------|----------|
| **BunnyCDN** | Bağımsız, Slovenya merkezli, çok hızlı, ucuz |
| **KeyCDN** | İsviçre merkezli, gizlilik odaklı |
| **Self-hosted Varnish** | Kendi cache katmanın, tam kontrol |

**Önerilen:** BunnyCDN — 1 cent/GB, Türkiye POP noktası var, bağımsız.

### SSL/TLS

- **Let's Encrypt** — Ücretsiz, otomatik, topluluk projesi (ISRG)
- **Caddy** web sunucusu ile otomatik sertifika yönetimi

### E-posta (Auth için)

| Seçenek | Açıklama |
|---------|----------|
| **Postmark** | Bağımsız (ActiveCampaign), transactional email |
| **Mailgun** (Sinch) | Avrupa merkezli |
| **Self-hosted: Postal** | Açık kaynak mail sunucusu |

---

## SEO Stratejisi (Framework Bağımsız)

### Server-Side Rendering (SSR) — Varsayılan

Rails, Django ve Phoenix **varsayılan olarak** tam HTML döner. Bu, SPA framework'lerinin (React, Vue) aksine crawler'ların sayfayı JavaScript çalıştırmadan okumasını sağlar.

```
Google Bot → inziva.net/mekan/suleymaniye-camii → Tam HTML yanıt (0ms JS bekleme)
```

### SEO Kontrol Listesi

| Öğe | Uygulama |
|-----|----------|
| Semantik HTML | `<article>`, `<nav>`, `<main>`, `<section>` |
| Meta tags | Her mekan sayfasında dinamik title, description, og:image |
| Structured Data | JSON-LD: Place, Book, Article schema.org markup |
| Sitemap | Otomatik XML sitemap (mekanlar, kategoriler, şehirler) |
| Canonical URL | Her sayfada `<link rel="canonical">` |
| Hreflang | Çok dilli destek geldiğinde |
| Core Web Vitals | LCP < 2s, FID < 100ms, CLS < 0.05 |
| URL yapısı | `/mekan/istanbul/suleymaniye-camii` (okunabilir, hiyerarşik) |
| Internal linking | İlişkili mekanlar, kitaplar arası çapraz bağlantı |
| Breadcrumb | Şehir > İlçe > Kategori > Mekan |

### GEO-SEO (Yerel Arama Optimizasyonu)

```
URL yapısı:
  /sehir/istanbul                          → Şehir sayfası
  /sehir/istanbul/fatih                    → İlçe sayfası
  /sehir/istanbul/fatih/camiler            → Kategori + ilçe
  /mekan/istanbul/suleymaniye-camii        → Mekan detay

Her sayfa için:
  • GeoJSON-LD markup (latitude, longitude)
  • LocalBusiness / LandmarksOrHistoricalBuildings schema
  • Şehir/ilçe bazlı landing page'ler
  • "Yakınımdaki camiler", "Fatih'te gezilecek yerler" gibi long-tail sayfalar
```

---

## Nihai Öneri

### Eğer tek bir yığın seçeceksek:

## **Ruby on Rails 8 + Hotwire + PostgreSQL/PostGIS + MapLibre + Hetzner + BunnyCDN**

**Gerekçe:**

1. **Tam bağımsızlık** — Hiçbir Big Tech bağı yok
2. **SEO varsayılan** — Server-rendered HTML, JS framework gerektirmez
3. **GEO desteği** — PostGIS + activerecord-postgis-adapter
4. **Hız** — Hotwire ile SPA hissi, Solid Cache ile önbellek, BunnyCDN ile edge
5. **Güvenlik** — Rails'in 20 yıllık güvenlik geçmişi, built-in CSRF/XSS/SQLi koruması
6. **Deploy bağımsızlığı** — Kamal ile herhangi bir VPS'e Docker deploy
7. **Minimalizm** — Tek dil (Ruby), tek framework, ayrı frontend repo yok
8. **Rails 8 yenilikleri** — Redis gerektirmez (Solid Cache/Queue/Cable), Kamal built-in

### Alternatif (GEO öncelikli ise):

## **Django + HTMX + GeoDjango + PostgreSQL/PostGIS**

GeoDjango, mekansal sorgular için en olgun çözümdür. Türkiye'de Python geliştiricisi bulmak da daha kolaydır.

---

## Tam Bağımsız Yığın Özeti

```
┌─────────────────────────────────────────────────────────────┐
│  KATMAN          │  TEKNOLOJİ           │  SAHİP/LİSANS     │
├──────────────────┼──────────────────────┼────────────────────┤
│  Dil             │  Ruby 3.3+           │  Topluluk (Matz)   │
│  Framework       │  Rails 8             │  MIT (37signals)   │
│  Frontend        │  Hotwire/Turbo       │  MIT (37signals)   │
│  JS (minimal)    │  Stimulus            │  MIT (37signals)   │
│  Veritabanı      │  PostgreSQL + PostGIS│  PostgreSQL License│
│  Harita          │  MapLibre GL JS      │  BSD (Topluluk)    │
│  Tile veri       │  OpenStreetMap       │  ODbL (Topluluk)   │
│  Tile sunucu     │  Martin (Rust)       │  MIT/Apache        │
│  Arama           │  Meilisearch         │  MIT (Meili)       │
│  Geocoding       │  Nominatim           │  GPLv2 (OSM)       │
│  Routing         │  OSRM                │  BSD (Topluluk)    │
│  CDN             │  BunnyCDN            │  Bağımsız (Slovenya)│
│  Hosting         │  Hetzner Cloud       │  Bağımsız (Almanya)│
│  SSL             │  Let's Encrypt       │  ISRG (Nonprofit)  │
│  Web sunucu      │  Caddy               │  Apache 2.0        │
│  Deploy          │  Kamal + Docker      │  MIT / Apache      │
│  CI/CD           │  Woodpecker CI       │  Apache 2.0        │
│  Git hosting     │  Codeberg/Forgejo    │  MIT (Topluluk)    │
│  E-posta         │  Postal (self-host)  │  MIT               │
│  Monitoring      │  Prometheus + Grafana│  Apache 2.0        │
└──────────────────┴──────────────────────┴────────────────────┘
```

**Toplam Big Tech bağımlılığı: SIFIR.**

---

*Bu doküman, İnziva.net teknoloji kararlarının referans belgesidir.*
