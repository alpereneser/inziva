# İnziva.net

**Mekanların külliyatını keşfedin.**

İnziva, Türkiye'deki tarihi mekanları derinlikli bilgiyle buluşturan bağımsız bir açık hava kütüphanesidir. Her mekanın tarihçesi, ilgili kitaplar, belgeseller ve akademik kaynaklar tek bir platformda sunulur.

🌐 **[inziva.net](https://inziva.net)**

---

## Özellikler

- 🕌 **83 Mekan** — Camiler, saraylar, kaleler, köprüler, medreseler, tekkeler
- 🗺️ **14 Şehir** — İstanbul, Bursa, Edirne, Konya, Sivas, Mardin, Diyarbakır, Trabzon, Kars, Amasya, Hatay, Şanlıurfa, Safranbolu, Isparta
- 📚 **Külliyat** — Kitaplar, yazarlar, belgeseller, akademik kaynaklar
- 🗺️ **İnteraktif Harita** — MapLibre GL JS ile açık kaynak harita
- 📱 **PWA** — Progressive Web App, offline fallback
- 🔍 **Canlı Arama** — PostgreSQL full-text search
- 👥 **Topluluk** — Mekan öner, katkıda bulun, küratör ol
- 🤖 **AI-Ready** — llms.txt, structured data, FAQ schema

## Tech Stack

| Katman | Teknoloji |
|--------|-----------|
| Backend | Ruby on Rails 8 |
| Frontend | Hotwire (Turbo + Stimulus) |
| Veritabanı | PostgreSQL 16 + PostGIS |
| Harita | MapLibre GL JS + OpenStreetMap |
| Sunucu | Docker + Caddy 2 (Hetzner) |
| Görsel | Active Storage + Pexels/Unsplash API |
| E-posta | Resend |
| Analytics | Google Analytics 4 |

## Mimari İlkeler

- **Majestic Monolith** — Tek uygulama, tek repo, tek deploy
- **Convention over Configuration** — Rails varsayılanlarına uyum
- **Big Tech Bağımsız** — Google/Apple/Meta teknolojilerine bağımlılık yok
- **Açık Kaynak Harita** — MapLibre + OpenStreetMap
- **Reklamsız** — Algoritma yok, tracking yok, sonsuz kaydırma yok

## Veri Kaynakları

- TDV İslâm Ansiklopedisi
- Rehber Ansiklopedisi
- Wikipedia (Türkçe/İngilizce)
- Wikimedia Commons
- YouTube Data API (belgeseller)
- Google Books API
- Pexels / Unsplash (görseller)

## Kurulum (Geliştirme)

```bash
# Gereksinimler: Ruby 3.3+, PostgreSQL 16+, PostGIS, Node.js

# Repo'yu klonla
git clone git@github.com:alpereneser/inziva.git
cd inziva

# Bağımlılıkları kur
bundle install

# Veritabanını oluştur
rails db:create db:migrate db:seed

# Sunucuyu başlat
rails server
```

Veya Docker ile:

```bash
docker compose up
```

## Ortam Değişkenleri

```env
RESEND_API_KEY=...
GOOGLE_API_KEY=...
PEXELS_API_KEY=...
UNSPLASH_ACCESS_KEY=...
UNSPLASH_SECRET_KEY=...
```

## Proje Yapısı

```
app/
├── controllers/     # HTTP request/response
├── models/          # ActiveRecord + iş mantığı
├── views/           # ERB şablonları + Turbo Frames
├── services/        # Karmaşık iş operasyonları
├── helpers/         # View yardımcıları (structured data)
├── jobs/            # Background jobs
└── javascript/      # Stimulus controllers
```

## SEO & GEO

- ✅ Sitemap.xml (110 URL)
- ✅ robots.txt (12 AI crawler izinli)
- ✅ llms.txt (AI motorları için site özeti)
- ✅ JSON-LD Structured Data (LandmarksOrHistoricalBuildings + TouristAttraction + FAQPage)
- ✅ Open Graph meta tags
- ✅ IndexNow (Bing/Yandex anında bildirim)
- ✅ Google Search Console

## Lisans

Bu proje özel lisanslıdır. Tüm hakları saklıdır.

## İletişim

- Web: [inziva.net](https://inziva.net)
- E-posta: alperen@inziva.net
