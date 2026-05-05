# İnziva.net — PWA Stratejisi (Rails 8 + Hotwire)

> *"Native uygulama hissi, mağaza bağımlılığı sıfır."*

---

## PWA Neden Kritik?

| Sorun | PWA Çözümü |
|-------|------------|
| App Store/Play Store bağımlılığı (Apple/Google) | Mağaza gerektirmez, doğrudan tarayıcıdan kurulur |
| Native uygulama geliştirme maliyeti | Tek codebase, web + mobil + masaüstü |
| Güncelleme onay süreci | Anında güncelleme, mağaza review yok |
| İnternet kesintisi | Offline çalışma (Service Worker cache) |
| Kullanıcı edinme sürtünmesi | "Ana ekrana ekle" — indirme/kurulum yok |

**İnziva için PWA = Apple App Store ve Google Play Store'a bağımlı olmadan mobil uygulama deneyimi sunmak.**

---

## Rails 8 + PWA Uyumu

Rails 8, PWA desteğini birinci sınıf vatandaş olarak sunmaya başladı:

```
Rails 8 PWA Desteği:
├── rails generate pwa        → manifest.json + service worker scaffold
├── app/views/pwa/            → manifest.json.erb (dinamik)
├── app/views/pwa/            → service-worker.js.erb (ERB ile Ruby erişimi)
├── config/initializers/      → PWA yapılandırması
└── Hotwire + PWA             → Turbo Drive offline fallback desteği
```

Rails 8 ile PWA kurmak için **ek gem veya framework gerekmez**. Framework'ün kendisi bunu destekler.

---

## Mimari: Rails 8 + Hotwire + PWA

```
┌─────────────────────────────────────────────────────────────┐
│                     KULLANICI CİHAZI                         │
│                                                             │
│  ┌───────────────────────────────────────────────────────┐  │
│  │                    PWA Shell                           │  │
│  │  ┌─────────────┐  ┌─────────────┐  ┌─────────────┐  │  │
│  │  │  App Shell  │  │  Harita     │  │  Offline    │  │  │
│  │  │  (HTML/CSS) │  │  (MapLibre) │  │  Sayfalar   │  │  │
│  │  └─────────────┘  └─────────────┘  └─────────────┘  │  │
│  └───────────────────────────┬───────────────────────────┘  │
│                              │                               │
│  ┌───────────────────────────┼───────────────────────────┐  │
│  │              SERVICE WORKER                            │  │
│  │                                                       │  │
│  │  ┌──────────┐  ┌──────────┐  ┌────────────────────┐  │  │
│  │  │ Precache │  │ Runtime  │  │ Background Sync    │  │  │
│  │  │ (Shell)  │  │ Cache    │  │ (Offline öneriler) │  │  │
│  │  └──────────┘  └──────────┘  └────────────────────┘  │  │
│  └───────────────────────────────────────────────────────┘  │
└──────────────────────────────┬──────────────────────────────┘
                               │ Online olduğunda
                               ▼
┌─────────────────────────────────────────────────────────────┐
│                    Rails 8 + Hotwire                         │
│                                                             │
│  Turbo Drive ←→ Service Worker (fetch intercept)            │
│  Turbo Frames → Partial HTML cache                          │
│  Stimulus → Offline/online durum yönetimi                   │
└─────────────────────────────────────────────────────────────┘
```

---

## Service Worker Stratejisi

### Cache Katmanları

```
┌─────────────────────────────────────────────────────────┐
│  KATMAN 1: Precache (Install anında)                    │
│  ─────────────────────────────────────                  │
│  • App shell HTML (layout, navbar, footer)              │
│  • CSS dosyaları (application.css)                      │
│  • Stimulus controllers (minimal JS)                    │
│  • MapLibre GL JS kütüphanesi                          │
│  • Harita stil dosyası (style.json)                    │
│  • PWA ikonları ve splash screen'ler                   │
│  • Offline fallback sayfası                            │
│                                                         │
│  Strateji: Cache First (asla ağa gitmez)               │
├─────────────────────────────────────────────────────────┤
│  KATMAN 2: Harita Tile Cache (Runtime)                  │
│  ─────────────────────────────────────                  │
│  • Kullanıcının görüntülediği bölgelerin tile'ları     │
│  • Son 50MB'a kadar cache (LRU eviction)               │
│  • Zoom 10-16 arası (en çok kullanılan seviyeler)      │
│                                                         │
│  Strateji: Cache First, ağ fallback                    │
├─────────────────────────────────────────────────────────┤
│  KATMAN 3: Mekan Verileri (Runtime)                     │
│  ─────────────────────────────────────                  │
│  • Son görüntülenen mekan detayları (HTML partial)      │
│  • Arama sonuçları (son 20 sorgu)                      │
│  • Kategori listeleri                                  │
│  • Favori/kaydedilen mekanlar (tam veri)               │
│                                                         │
│  Strateji: Stale While Revalidate                      │
├─────────────────────────────────────────────────────────┤
│  KATMAN 4: Görseller (Runtime)                          │
│  ─────────────────────────────────────                  │
│  • Mekan hero görselleri (optimize edilmiş)            │
│  • Kategori ikonları                                   │
│                                                         │
│  Strateji: Cache First, 7 gün TTL                      │
└─────────────────────────────────────────────────────────┘
```

### Hotwire + Service Worker Entegrasyonu

Turbo Drive, sayfa navigasyonunu fetch API ile yapar. Service Worker bu fetch'leri yakalar:

```
Kullanıcı bir linke tıklar
    │
    ▼
Turbo Drive → fetch("/mekan/suleymaniye-camii")
    │
    ▼
Service Worker intercept eder
    │
    ├── Online → Ağdan al, cache'e yaz, Turbo'ya dön
    │
    └── Offline → Cache'den al, Turbo'ya dön
                      │
                      ├── Cache'de var → Sayfa gösterilir (offline badge ile)
                      └── Cache'de yok → Offline fallback sayfası
```

Bu sayede Hotwire'ın SPA-benzeri navigasyonu offline'da da çalışır.

---

## Manifest Yapılandırması

```json
{
  "name": "İnziva — Mekansal Külliyat",
  "short_name": "İnziva",
  "description": "Anlamlı mekanları keşfet, derinlemesine öğren.",
  "start_url": "/",
  "display": "standalone",
  "orientation": "portrait-primary",
  "theme_color": "#2D5016",
  "background_color": "#FAFAF8",
  "lang": "tr",
  "dir": "ltr",
  "categories": ["education", "travel", "books"],
  "icons": [
    { "src": "/icons/icon-192.png", "sizes": "192x192", "type": "image/png" },
    { "src": "/icons/icon-512.png", "sizes": "512x512", "type": "image/png" },
    { "src": "/icons/icon-maskable.png", "sizes": "512x512", "type": "image/png", "purpose": "maskable" }
  ],
  "shortcuts": [
    {
      "name": "Yakınımdakiler",
      "url": "/yakinimda",
      "icons": [{ "src": "/icons/nearby.png", "sizes": "96x96" }]
    },
    {
      "name": "Harita",
      "url": "/harita",
      "icons": [{ "src": "/icons/map.png", "sizes": "96x96" }]
    }
  ],
  "screenshots": [
    { "src": "/screenshots/harita.png", "sizes": "1080x1920", "type": "image/png", "form_factor": "narrow" },
    { "src": "/screenshots/detay.png", "sizes": "1080x1920", "type": "image/png", "form_factor": "narrow" }
  ]
}
```

---

## Offline Deneyim Tasarımı

### Offline'da Çalışan Özellikler

| Özellik | Offline Davranış |
|---------|-----------------|
| Harita görüntüleme | ✅ Daha önce görüntülenen bölgeler (cached tiles) |
| Mekan detay okuma | ✅ Daha önce açılan mekanlar (cached HTML) |
| Kaydedilen mekanlar | ✅ Tam erişim (önceden sync edilir) |
| Arama | ⚠️ Sadece cached sonuçlar içinde |
| Mekan önerisi | ⚠️ Form doldurulur, online olunca gönderilir (Background Sync) |
| Yeni bölge keşfi | ❌ Tile'lar yüklenmez, "Bu bölge çevrimdışı kullanılamıyor" mesajı |

### Offline UI Göstergeleri

```
┌─────────────────────────────────────────┐
│  ⚡ Çevrimdışı moddasınız               │  ← Üst banner (sarı, minimal)
│     Kaydedilen mekanlarınız erişilebilir │
└─────────────────────────────────────────┘
```

- Banner sadece offline'da görünür
- Erişilemeyen içerikler soluk gösterilir (opacity: 0.4)
- "Online olduğunuzda güncellenecek" notu

---

## Background Sync — Offline Mekan Önerisi

```
[Kullanıcı offline] → Mekan önerisi formunu doldurur → "Gönder"
    │
    ▼
Service Worker → IndexedDB'ye kaydeder (pending_submissions)
    │
    ▼
[Kullanıcı online olur] → Service Worker "sync" event alır
    │
    ▼
IndexedDB'den bekleyen önerileri okur → Rails API'ye POST eder
    │
    ▼
Başarılı → IndexedDB'den siler + kullanıcıya bildirim
Başarısız → Retry (exponential backoff)
```

---

## Push Notifications (Minimal ve Saygılı)

### Felsefe

> "Bildirim bir hediye olmalı, rahatsızlık değil."

| Kural | Uygulama |
|-------|----------|
| Günde max 1 bildirim | Sunucu tarafında rate limit |
| Sadece anlamlı içerik | "Yakınınızda yeni bir mekan onaylandı" |
| Kullanıcı tam kontrol | Kategori bazlı açma/kapama |
| İlk ziyarette sormama | En az 3 ziyaret sonrası izin isteme |
| Gece göndermeme | 22:00-08:00 arası bildirim yok |

### Teknik Altyapı

```
Rails 8 (Sunucu)
    │
    ▼
Web Push Protocol (RFC 8030) — Standart, vendor-bağımsız
    │
    ▼
Service Worker → push event → Notification API
```

**Gem:** `web-push` (Ruby gem, VAPID key ile çalışır)
**Bağımlılık:** Sıfır üçüncü parti servis. Push sunucusu olarak tarayıcıların kendi endpoint'leri kullanılır (bu kaçınılmaz — tarayıcı push altyapısı Mozilla/Google tarafından sağlanır ama veri şifrelidir, içerik okunamaz).

---

## "Ana Ekrana Ekle" Deneyimi

### Install Prompt Stratejisi

```
İlk ziyaret → Hiçbir şey gösterme (kullanıcıyı tanı)
    │
2. ziyaret → Hiçbir şey gösterme (güven inşa et)
    │
3. ziyaret → Sayfanın altında minimal banner:
    │
    ▼
┌─────────────────────────────────────────┐
│  📱 İnziva'yı ana ekranınıza ekleyin    │
│     Daha hızlı erişim, offline kullanım │
│                                         │
│     [Ekle]              [Şimdi değil]   │
└─────────────────────────────────────────┘
```

**Kurallar:**
- "Şimdi değil" derse 30 gün gösterme
- Asla tam ekran popup kullanma
- Asla içeriği engelleme (interstitial yok)

---

## Performans: PWA + Rails + Hotwire Birleşimi

### Sayfa Yükleme Akışı

```
İLK ZİYARET:
─────────────
Tarayıcı → Caddy → Rails (full HTML render) → Tarayıcı
                                                    │
                                              Service Worker install
                                              Precache: shell + assets
                                                    │
                                              ~2 saniye (ilk yükleme)

SONRAKI ZİYARETLER:
───────────────────
Tarayıcı → Service Worker (shell cache'den) → Anında gösterim
    │
    └── Turbo Drive → fetch (mekan verisi) → Service Worker
                                                    │
                                              Cache hit → ~50ms
                                              Cache miss → Rails → ~200ms
                                                    │
                                              Turbo Frame güncelleme
                                                    │
                                              ~100-300ms (algılanan hız)
```

### Performans Karşılaştırması

| Senaryo | İlk Yükleme | Sonraki Navigasyon | Offline |
|---------|-------------|-------------------|---------|
| Klasik Rails (Turbo yok) | 800ms | 400ms (tam sayfa) | ❌ |
| Rails + Turbo Drive | 800ms | 150ms (partial) | ❌ |
| Rails + Turbo + PWA | 800ms (ilk), 200ms (cache) | 50-100ms | ✅ |
| Native uygulama | 0ms (yüklü) | 50ms | ✅ |

**Sonuç:** PWA + Hotwire kombinasyonu, native uygulamaya çok yakın bir deneyim sunar.

---

## Harita Özel: Offline Tile Stratejisi

### Otomatik Cache (Pasif)

Kullanıcı haritada gezinirken, görüntülenen tile'lar otomatik cache'lenir:

```javascript
// Service Worker — tile cache stratejisi
// Zoom 10-16 arası tile'lar cache'lenir
// Max 50MB (LRU — en az kullanılan silinir)
// 7 gün TTL (sonra ağdan güncellenir)
```

### Manuel Cache (Aktif — Seyahat Modu)

```
Kullanıcı "Seyahat Paketi İndir" butonuna basar
    │
    ▼
Şehir seçer (örn: "Edirne")
    │
    ▼
Sistem hesaplar:
  • Edirne bölgesi tile'ları (zoom 10-16): ~15MB
  • Edirne'deki tüm mekan verileri: ~2MB
  • Toplam: ~17MB
    │
    ▼
İndirme başlar (progress bar)
    │
    ▼
Tamamlandığında: "Edirne çevrimdışı kullanıma hazır ✓"
```

Bu özellik, internet erişiminin zayıf olduğu kırsal tarihi mekanlarda kritik değer sağlar.

---

## Apple/Google Mağaza Olmadan Dağıtım

### Web üzerinden kurulum (birincil)
- Kullanıcı `inziva.net` adresini ziyaret eder
- "Ana ekrana ekle" ile kurar
- Mağaza onayı, komisyon, kural değişikliği riski yok

### Alternatif dağıtım kanalları

| Kanal | Açıklama |
|-------|----------|
| QR kod | Camilerde, kütüphanelerde, müzelerde QR kod ile doğrudan erişim |
| NFC tag | Tarihi yapılara yerleştirilen NFC etiketleri → doğrudan mekan sayfası |
| Paylaşım linki | WhatsApp/Telegram ile mekan linki paylaşma |
| Eğitim kurumları | Okullara doğrudan PWA kurulum rehberi |

### PWA vs Native — Neden PWA Yeterli?

| Özellik | PWA | Native |
|---------|-----|--------|
| Kamera erişimi | ✅ | ✅ |
| GPS/Konum | ✅ | ✅ |
| Push bildirim | ✅ | ✅ |
| Offline çalışma | ✅ | ✅ |
| Ana ekran ikonu | ✅ | ✅ |
| Splash screen | ✅ | ✅ |
| Background sync | ✅ | ✅ |
| Bluetooth/NFC okuma | ⚠️ (Chrome) | ✅ |
| App Store geliri | ❌ | ✅ |
| Mağaza keşfedilebilirlik | ❌ | ✅ |

İnziva için eksik olan hiçbir şey kritik değil. Bluetooth/NFC yazma gerekmez, mağaza geliri modelde yok.

**iOS notu:** Apple, PWA desteğini kısıtlı tutar (push notification iOS 16.4+ ile geldi). Ama İnziva'nın temel deneyimi (harita + okuma) iOS Safari'de sorunsuz çalışır.

---

## Özet: Rails 8 + Hotwire + PWA Yığını

```
┌─────────────────────────────────────────────────────────────┐
│                                                             │
│   Ruby on Rails 8                                           │
│   ├── Hotwire (Turbo Drive + Turbo Frames + Stimulus)      │
│   ├── PWA (manifest.json + Service Worker)                  │
│   ├── PostGIS (mekansal sorgular)                          │
│   ├── Solid Cache (HTTP cache + fragment cache)            │
│   ├── Solid Queue (arka plan işleri)                       │
│   ├── Kamal (deploy)                                       │
│   └── Propshaft (asset pipeline)                           │
│                                                             │
│   + MapLibre GL JS (harita)                                │
│   + Stimulus controller: map, offline, install-prompt      │
│   + Service Worker: tile cache, HTML cache, background sync│
│                                                             │
│   Sonuç: Tek repo, tek dil, native hissi, tam bağımsızlık │
│                                                             │
└─────────────────────────────────────────────────────────────┘
```

**Ek gem/bağımlılık ihtiyacı:**
- `web-push` — Push notification (VAPID)
- `activerecord-postgis-adapter` — PostGIS entegrasyonu
- `rgeo` — Ruby GEO hesaplamaları
- `sitemap_generator` — SEO sitemap
- `meta-tags` — Dinamik meta tag yönetimi

Hepsi topluluk gem'leri, Big Tech bağımlılığı sıfır.

---

*Bu doküman, İnziva.net PWA stratejisinin teknik referansıdır.*
