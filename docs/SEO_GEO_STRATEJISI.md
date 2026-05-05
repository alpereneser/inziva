# İnziva.net — SEO & GEO Stratejisi

> *"Her mekan sayfası, Google'da kendi başına bir sonuç olmalı."*

---

## Kullanılacak Gem'ler

| Gem | Amaç | GitHub |
|-----|-------|--------|
| `meta-tags` | Dinamik title, description, OG tags, Twitter cards | kpumuk/meta-tags (2.7K star) |
| `sitemap_generator` | XML sitemap (mekan, şehir, kategori sayfaları) | kjvarga/sitemap_generator |
| `friendly_id` | SEO-friendly slug URL'ler (`/places/suleymaniye-camii`) | norman/friendly_id |
| `geocoder` | Reverse geocoding, konum bazlı sorgular | alexreisner/geocoder |
| `schema_dot_org` | JSON-LD structured data (type-safe) | dogweather/schema-dot-org |

---

## 1. URL Yapısı (GEO-SEO)

```
/                                    → Ana sayfa
/places                              → Tüm mekanlar
/places/suleymaniye-camii            → Mekan detay
/cities/istanbul                     → Şehir sayfası
/cities/istanbul/fatih               → İlçe sayfası
/cities/istanbul/fatih/camiler       → İlçe + kategori
/categories/camiler                  → Kategori sayfası
/authors/mimar-sinan                 → Yazar sayfası
/books/sinannin-sirlari              → Kitap sayfası
```

Her URL hiyerarşik, okunabilir ve aranabilir.

---

## 2. Meta Tags (Her Sayfa İçin Dinamik)

```ruby
# Mekan detay sayfası örneği
set_meta_tags(
  title: "Süleymaniye Camii — İnziva",
  description: "Mimar Sinan'ın ustalık eseri. Fatih, İstanbul. Tarihçe, önerilen kitaplar ve belgeseller.",
  keywords: "süleymaniye camii, mimar sinan, fatih, istanbul, osmanlı mimarisi",
  canonical: "https://inziva.net/places/suleymaniye-camii",
  og: {
    title: "Süleymaniye Camii",
    description: "Mimar Sinan'ın ustalık eseri...",
    type: "place",
    image: "https://inziva.net/images/suleymaniye.jpg",
    url: "https://inziva.net/places/suleymaniye-camii"
  },
  twitter: {
    card: "summary_large_image",
    title: "Süleymaniye Camii — İnziva",
    description: "Mimar Sinan'ın ustalık eseri..."
  },
  alternate: { "tr" => "/places/suleymaniye-camii", "en" => "/en/places/suleymaniye-mosque" }
)
```

---

## 3. JSON-LD Structured Data (Schema.org)

Her mekan sayfasında:

```json
{
  "@context": "https://schema.org",
  "@type": "LandmarksOrHistoricalBuildings",
  "name": "Süleymaniye Camii",
  "description": "Mimar Sinan'ın ustalık eseri...",
  "address": {
    "@type": "PostalAddress",
    "addressLocality": "Fatih",
    "addressRegion": "İstanbul",
    "addressCountry": "TR"
  },
  "geo": {
    "@type": "GeoCoordinates",
    "latitude": 41.0162,
    "longitude": 28.9640
  },
  "foundingDate": "1557",
  "architect": {
    "@type": "Person",
    "name": "Mimar Sinan"
  },
  "image": "https://inziva.net/images/suleymaniye.jpg",
  "url": "https://inziva.net/places/suleymaniye-camii",
  "isAccessibleForFree": true,
  "sameAs": ["https://tr.wikipedia.org/wiki/Süleymaniye_Camii"]
}
```

Ek olarak BreadcrumbList:
```json
{
  "@type": "BreadcrumbList",
  "itemListElement": [
    { "@type": "ListItem", "position": 1, "name": "İstanbul", "item": "/cities/istanbul" },
    { "@type": "ListItem", "position": 2, "name": "Fatih", "item": "/cities/istanbul/fatih" },
    { "@type": "ListItem", "position": 3, "name": "Süleymaniye Camii", "item": "/places/suleymaniye-camii" }
  ]
}
```

---

## 4. Sitemap Stratejisi

```ruby
# config/sitemap.rb
SitemapGenerator::Sitemap.default_host = "https://inziva.net"

SitemapGenerator::Sitemap.create do
  # Statik sayfalar
  add '/about', changefreq: 'monthly'

  # Şehir sayfaları
  City.find_each do |city|
    add city_path(city), changefreq: 'weekly', priority: 0.8
  end

  # Mekan sayfaları (en önemli)
  Place.approved.find_each do |place|
    add place_path(place), lastmod: place.updated_at, changefreq: 'weekly', priority: 0.9,
        geo: { format: 'georss', latitude: place.latitude, longitude: place.longitude }
  end

  # Kategori sayfaları
  Category.find_each do |cat|
    add category_path(cat), changefreq: 'weekly', priority: 0.7
  end

  # Kitap sayfaları
  Book.find_each do |book|
    add book_path(book), changefreq: 'monthly', priority: 0.6
  end
end
```

---

## 5. GEO-Specific SEO

### Şehir/İlçe Landing Page'leri
Her şehir ve ilçe için otomatik oluşturulan sayfalar:
- `/cities/istanbul` → "İstanbul'da Keşfedilecek 45 Mekan"
- `/cities/istanbul/fatih` → "Fatih'te Gezilecek 12 Tarihi Yer"

Bu sayfalar long-tail arama sorgularını yakalar:
- "fatih'te gezilecek yerler"
- "istanbul tarihi camiler"
- "üsküdar kütüphaneleri"

### GeoRSS + GeoSitemap
Sitemap'te her mekanın koordinatları yer alır — Google Maps ve yerel arama sonuçlarında görünürlük sağlar.

### Hreflang (Çok Dilli Hazırlık)
```html
<link rel="alternate" hreflang="tr" href="https://inziva.net/places/suleymaniye-camii">
<link rel="alternate" hreflang="en" href="https://inziva.net/en/places/suleymaniye-mosque">
<link rel="alternate" hreflang="ar" href="https://inziva.net/ar/places/جامع-السليمانية">
```

---

## 6. Teknik SEO Altyapısı

| Öğe | Uygulama |
|-----|----------|
| Server-side rendering | Rails varsayılan — tam HTML, JS bekleme yok |
| Canonical URL | Her sayfada `<link rel="canonical">` |
| Robots.txt | `public/robots.txt` — sitemap linki |
| 301 Redirect | Slug değişirse eski URL yönlendirilir |
| Breadcrumb | Her sayfada hiyerarşik breadcrumb |
| Open Graph | Sosyal medya paylaşımları için |
| Core Web Vitals | LCP < 2s, FID < 100ms, CLS < 0.05 |
| Mobile-first | Responsive, Google mobile-first indexing |
| HTTPS | Let's Encrypt, zorunlu |
| Page speed | Fragment caching, CDN, lazy load |

---

*Bu doküman, İnziva.net SEO/GEO altyapısının referansıdır.*
