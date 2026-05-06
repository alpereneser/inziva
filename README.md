<p align="center">
  <img src="public/logos/inziva-mavi-logo.png" alt="İnziva" height="60">
</p>

<h1 align="center">İnziva</h1>

<p align="center">
  <strong>Mekanların külliyatını keşfedin.</strong><br>
  Tarihi yapılar, düşünce yurtları ve kültürel miras alanları — her mekanın ardındaki hikâyeyi, kitapları ve belgeselleri tek bir platformda bulun.
</p>

<p align="center">
  <a href="https://inziva.net">🌐 inziva.net</a> •
  <a href="https://inziva.net/feed">📡 RSS</a> •
  <a href="https://inziva.net/llms.txt">🤖 llms.txt</a>
</p>

---

## Ne İnşa Ediyoruz?

İnziva, fiziksel dünyadaki anlamlı mekanları derinlikli bilgiyle buluşturan **bağımsız bir açık hava kütüphanesidir**.

Bir mekanı sadece haritada bir "nokta" olarak göstermek değil; o noktanın geçmişini, mimarını, o mekanla ilgili okunması gereken kitapları ve izlenmesi gereken belgeselleri tek bir ekranda sunarak dijital bir külliyat kurmak.

### Rakiplerden Farkımız

| | İnziva | Google Maps | Atlas Obscura | Wikipedia |
|---|:---:|:---:|:---:|:---:|
| Mekan keşfi | ✅ | ✅ | ✅ | ❌ |
| Bilgi derinliği (külliyat) | ✅ | ❌ | ❌ | ✅ |
| Kitap + belgesel bağlantısı | ✅ | ❌ | ❌ | ❌ |
| Değer süzgeci | ✅ | ❌ | ❌ | ❌ |
| Reklamsız | ✅ | ❌ | ❌ | ✅ |
| Big Tech bağımsız | ✅ | ❌ | ❌ | ✅ |

---

## İçerik

| Metrik | Değer |
|--------|-------|
| 🕌 Mekan | 126 |
| 🌍 Ülke | 20+ |
| 🎬 Belgesel | 228 |
| 📚 Kitap | 16 |
| ✍️ Yazar | 16 |
| 📂 Kategori | 9 |

**Kategoriler:** Cami • Tarihi Yapı • Kütüphane • Düşünce Mekanı • Makam ve Türbe • Tabiat • Müze • Çeşme • Nezih Mekan

**Coğrafya:** Türkiye (İstanbul, Bursa, Edirne, Konya, Sivas, Kars, Trabzon, Diyarbakır, Mardin, Şanlıurfa, Hatay, Amasya, Nevşehir, Adıyaman, Aksaray, Çorum, Kırşehir, Bolu, Bilecik, Eskişehir, Safranbolu, Isparta) • Almanya • Norveç • ABD • İsviçre • Fransa • İngiltere • Rusya • Hindistan • Pakistan • Özbekistan • Kazakistan • İran • Irak • Mısır • Suriye • Fas • İspanya • Yunanistan

---

## Tech Stack

| Katman | Teknoloji |
|--------|-----------|
| **Backend** | Ruby on Rails 8 |
| **Frontend** | Hotwire (Turbo + Stimulus) — JS framework yok |
| **Veritabanı** | PostgreSQL 16 + PostGIS |
| **Harita** | MapLibre GL JS + OpenStreetMap |
| **Sunucu** | Docker + Caddy 2 (Hetzner, Avrupa) |
| **Görsel** | Active Storage + Pexels API |
| **E-posta** | Resend |
| **Arama** | PostgreSQL tsvector (full-text) |
| **PWA** | Service Worker + Web App Manifest |

### Mimari İlkeler

- **Majestic Monolith** — Tek uygulama, tek repo, tek deploy
- **Convention over Configuration** — Rails varsayılanlarına uyum
- **Big Tech Bağımsız** — Google/Apple/Meta/Amazon teknolojilerine bağımlılık yok
- **Açık Kaynak Harita** — MapLibre + OpenStreetMap (Mapbox/Google Maps değil)
- **Reklamsız** — Algoritma yok, tracking yok, sonsuz kaydırma yok
- **Server-Side Rendering** — JavaScript framework yok, Hotwire ile interaktivite

---

## SEO & GEO (AI Görünürlüğü)

| Özellik | Durum |
|---------|-------|
| Sitemap.xml | ✅ 110+ URL |
| robots.txt | ✅ 12 AI crawler izinli |
| llms.txt | ✅ Tüm mekanlar listelendi |
| JSON-LD | ✅ LandmarksOrHistoricalBuildings + TouristAttraction + FAQPage |
| Open Graph | ✅ Tüm sayfalarda |
| IndexNow | ✅ Bing/Yandex anında bildirim |
| RSS Feed | ✅ /feed, /feed/places, /feed/{kategori} |
| Google Search Console | ✅ Doğrulanmış |

---

## Kurulum

```bash
# Gereksinimler: Ruby 3.3+, PostgreSQL 16+ (PostGIS), Node.js

git clone git@github.com:alpereneser/inziva.git
cd inziva
bundle install
rails db:create db:migrate db:seed
rails server
```

Docker ile:
```bash
docker compose up
```

---

## Veri Kaynakları

- TDV İslâm Ansiklopedisi
- Rehber Ansiklopedisi
- Evliya Çelebi Seyahatnâmesi
- Wikipedia (Türkçe/İngilizce)
- Wikimedia Commons
- YouTube Data API
- Google Books API
- Pexels (görseller)

---

## Lisans

Bu proje özel lisanslıdır. Kaynak kodu inceleme amaçlıdır. Ticari kullanım, kopyalama veya dağıtım için yazılı izin gereklidir.

---

<p align="center">
  <sub>İnşa eden: <a href="https://github.com/alpereneser">@alpereneser</a></sub>
</p>
