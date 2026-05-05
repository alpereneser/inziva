# İnziva.net — API Entegrasyonları

> *Kitap ve medya verilerini dış kaynaklardan çekip kendi veritabanımıza kaydediyoruz.*

---

## Genel Mimari

```
Kullanıcı/Küratör → Arama yapar → API Servisi → Dış kaynaklardan veri çeker → Sonuçları gösterir
                                                                                      │
                                                                              Kullanıcı seçer
                                                                                      │
                                                                                      ▼
                                                                              Kendi DB'mize kaydedilir
```

Veriler bir kez çekilir ve İnziva veritabanına kaydedilir. API'ye sürekli bağımlılık yoktur — API kapansa bile mevcut veriler çalışmaya devam eder.

---

## Kitap Arama Servisi

**Dosya:** `app/services/book_search_service.rb`
**Endpoint:** `GET /api/books/search?q=mimar+sinan`

### Katmanlı Arama Stratejisi

```
1. Google Books API (birincil — zengin Türkçe veri)
   │
   ├── Sonuç varsa → Döndür
   │
   └── Sonuç yoksa ↓

2. Open Library API (yedek — bağımsız, açık kaynak)
   │
   ├── Sonuç varsa → Döndür
   │
   └── Sonuç yoksa → Boş dizi döner → Kullanıcı elle ekler
```

### Google Books API

| Özellik | Değer |
|---------|-------|
| Endpoint | `https://www.googleapis.com/books/v1/volumes` |
| Auth | API Key (GOOGLE_API_KEY) |
| Limit | 1000 istek/gün (ücretsiz) |
| Filtre | `langRestrict: tr`, `printType: books` |
| Dönen veri | Başlık, yazar, yayınevi, yıl, açıklama, kapak URL, ISBN, sayfa sayısı |

### Open Library API

| Özellik | Değer |
|---------|-------|
| Endpoint | `https://openlibrary.org/search.json` |
| Auth | Gerekmez |
| Limit | Rate limit var ama günlük kota yok |
| Dönen veri | Başlık, yazar, yayınevi, yıl, kapak URL, ISBN |
| Kapak görseli | `https://covers.openlibrary.org/b/isbn/{ISBN}-M.jpg` |

### Dönen Veri Formatı

```json
{
  "source": "google_books",
  "external_id": "abc123",
  "title": "Sinan'ın Sırları",
  "author": "Turgut Cansever",
  "publisher": "Timaş Yayınları",
  "year": "2005",
  "description": "Mimar Sinan'ın eserlerinin arkasındaki...",
  "cover_url": "https://books.google.com/...",
  "isbn": "9789752634015",
  "page_count": 320
}
```

---

## Medya Arama Servisi

**Dosya:** `app/services/media_search_service.rb`
**Endpoint:** `GET /api/media/search?q=süleymaniye+belgesel`

### Katmanlı Arama Stratejisi

```
1. YouTube Data API v3 (birincil — en zengin Türkçe içerik)
   │
   ├── Sonuçlar döner (max 5)
   │
   └── Az sonuç varsa ↓

2. Internet Archive API (ek — arşiv materyalleri)
   │
   └── Ek sonuçlar eklenir

3. Bulunamazsa → Kullanıcı link yapıştırır (YouTube, IA, PeerTube, diğer)
```

### YouTube Data API v3

| Özellik | Değer |
|---------|-------|
| Endpoint | `https://www.googleapis.com/youtube/v3/search` |
| Auth | API Key (GOOGLE_API_KEY — Books ile aynı key) |
| Limit | 10.000 birim/gün |
| Filtreler | `relevanceLanguage: tr`, `safeSearch: strict`, `videoDuration: long` |
| Embed | `https://www.youtube-nocookie.com/embed/{VIDEO_ID}` |

### Internet Archive API

| Özellik | Değer |
|---------|-------|
| Endpoint | `https://archive.org/advancedsearch.php` |
| Auth | Gerekmez |
| Filtreler | `mediatype: movies`, `language: Turkish` |
| Embed | `https://archive.org/embed/{IDENTIFIER}` |

### PeerTube

| Özellik | Değer |
|---------|-------|
| Kullanım | Kullanıcı link yapıştırır |
| Embed | `{INSTANCE_URL}/videos/embed/{VIDEO_ID}` |
| Otomatik arama | Yok (instance çeşitliliği nedeniyle) |

### Dönen Veri Formatı

```json
{
  "source": "youtube",
  "external_id": "dQw4w9WgXcQ",
  "title": "Mimar Sinan Belgeseli",
  "channel": "TRT Arşiv",
  "description": "Mimar Sinan'ın hayatı...",
  "thumbnail": "https://i.ytimg.com/vi/.../mqdefault.jpg",
  "embed_url": "https://www.youtube-nocookie.com/embed/dQw4w9WgXcQ",
  "published_at": "2020-03-15"
}
```

---

## Embed Kaynakları ve Güvenlik

| Kaynak | Embed Format | Neden Güvenli |
|--------|-------------|---------------|
| YouTube | `youtube-nocookie.com` | Öneri algoritması devre dışı, çerez yok |
| Internet Archive | `archive.org/embed/` | Tamamen açık, reklamsız |
| PeerTube | Instance bazlı | Merkezi olmayan, bağımsız |

### Content Security Policy (CSP)

```
frame-src: youtube-nocookie.com archive.org *.peertube.* ;
```

Sadece onaylı embed kaynakları izin verilir.

---

## API Key Yönetimi

| Key | Env Variable | Kullanıldığı Servisler |
|-----|-------------|----------------------|
| Google API Key | `GOOGLE_API_KEY` | Google Books API + YouTube Data API v3 |
| Resend API Key | `RESEND_API_KEY` | E-posta gönderimi |

Key'ler `.env` dosyasında saklanır, git'e commit edilmez (`.gitignore`'da).

---

## Bağımsızlık Notu

Google API'leri **veri kaynağı** olarak kullanılır, **altyapı bağımlılığı** olarak değil:
- Veriler kendi PostgreSQL veritabanımıza kaydedilir
- API kapansa bile mevcut veriler çalışmaya devam eder
- Open Library ve Internet Archive bağımsız yedek kaynaklar olarak mevcuttur
- Hiçbir Google SDK veya framework kullanılmaz

---

*Bu doküman, İnziva.net API entegrasyonlarının teknik referansıdır.*
