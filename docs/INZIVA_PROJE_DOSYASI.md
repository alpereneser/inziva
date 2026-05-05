# İnziva.net — Dijital Külliyat ve Mekansal Bilgi Platformu

> *"Şehir bir kitaptır. Her sokak bir sayfa, her yapı bir paragraf, her taş bir kelimedir."*

---

## İçindekiler

1. [Manifesto](#1-manifesto)
2. [Felsefi Çerçeve](#2-felsefi-çerçeve)
3. [Katma Değer Haritası](#3-katma-değer-haritası)
4. [Harita Deneyimi — Çekirdek Ürün](#4-harita-deneyimi--çekirdek-ürün)
5. [İçerik Modeli: Mekansal Külliyat](#5-içerik-modeli-mekansal-külliyat)
6. [Kullanıcı Akışları](#6-kullanıcı-akışları)
7. [Minimalist Tasarım Felsefesi](#7-minimalist-tasarım-felsefesi)
8. [Teknoloji Mimarisi](#8-teknoloji-mimarisi)
9. [Pazar Konumlanması](#9-pazar-konumlanması)
10. [Yol Haritası](#10-yol-haritası)
11. [Etik Çerçeve ve Kırmızı Çizgiler](#11-etik-çerçeve-ve-kırmızı-çizgiler)

---

## 1. Manifesto

İnziva.net, dijital dünyanın gürültüsüne karşı inşa edilen sessiz bir direniştir.

Amacımız bir sosyal medya platformu kurmak değildir. Amacımız bir ticari rehber uygulaması sunmak da değildir.

**İnziva, fiziksel dünyadaki anlamlı mekanları derinlikli bilgiyle buluşturan bir açık hava kütüphanesidir.**

Bir caminin sadece konumunu değil, mimarını, yapılış hikayesini, o cami hakkında yazılmış kitapları ve çekilmiş belgeselleri tek bir dokunuşla sunar. Bir kütüphaneyi sadece haritada göstermez; o kütüphanedeki koleksiyonun ruhunu, kurucusunun vizyonunu ve ziyaretçinin orada ne bulacağını anlatır.

**Nihai vizyon:** Wikipedia'nın mekansal versiyonu. Academia.edu'nun fiziksel dünyaya uzanan kolu. Ama ikisinden de farklı olarak — bilinçli bir değer süzgecinden geçirilmiş.

---

## 2. Felsefi Çerçeve

### 2.1 Malayaniyi Terk — Öze Dönüş

Modern dijital platformlar kullanıcının dikkatini parçalayarak gelir elde eder. İnziva bu modeli reddeder.

Tasarımın her katmanında tek bir soru sorulur:

> "Bu özellik, kullanıcının vaktini anlamlı kılıyor mu?"

Bu yaklaşım, İslam geleneğindeki **malayaniyi terk** ilkesinden beslenir — boş, faydasız ve kişiyi asıl gayesinden uzaklaştıran her şeyden sakınma bilinci.

**Pratik karşılığı:**
- Sonsuz kaydırma (infinite scroll) yoktur
- Bildirim bombardımanı yoktur
- "Beğeni" veya "takipçi" sayacı yoktur
- Algoritma tabanlı bağımlılık mekanizması yoktur

### 2.2 Sedd-i Zerâi' — Vesile Olmama Prensibi

Kötüye giden yollar, teknik mimari düzeyinde en başından kapatılır. Bu bir "moderasyon politikası" değil, bir **mimari karardır**:

| Kapatılan Yol | Teknik Uygulama |
|---------------|-----------------|
| Uygunsuz görsel | Kullanıcı fotoğraf/video yükleyemez |
| Zararlı ses içeriği | Müzik modülü kodlanmaz |
| Toksik yorum | Pre-moderation + karakter limiti |
| Vakit israfı | Sonsuz kaydırma yok, günlük bildirim max 1 |
| Veri sömürüsü | Profilleme/tracking yok |
| Embed kirliliği | Sadece admin onaylı, nocookie embed |

### 2.3 Wikipedia Paradigması — Bilginin Yapılandırılması

Wikipedia'nın "herkes katkı sunabilir ama her katkı yayınlanmaz" felsefesi İnziva'nın temelini oluşturur:

**Benzerlikler:**
- Açık katkı modeli (herkes mekan önerebilir)
- Kaynak gösterme zorunluluğu
- Yapılandırılmış bilgi şablonları (infobox mantığı)
- Verinin herkes tarafından erişilebilir olması

**Farklar:**
- Wikipedia nötrdür → İnziva bilinçli bir değer filtresi uygular
- Wikipedia metin odaklıdır → İnziva mekan + harita + multimedya birleştirir
- Wikipedia'da herkes düzenler → İnziva'da küratör onaylar

### 2.4 Academia.edu Paradigması — Bilgi Ağı (Knowledge Graph)

Her mekan izole bir "pin" değil, ilişkisel bir bilgi düğümüdür:

```
                    ┌─────────────┐
                    │   YAZAR     │
                    │ (Mimar Sinan)│
                    └──────┬──────┘
                           │ yazdı/inşa etti
              ┌────────────┼────────────┐
              ▼            ▼            ▼
        ┌──────────┐ ┌──────────┐ ┌──────────┐
        │Süleymaniye│ │Selimiye  │ │Şehzadebaşı│
        └─────┬────┘ └──────────┘ └───────────┘
              │ ilgili kaynaklar
    ┌─────────┼──────────┐
    ▼         ▼          ▼
┌───────┐ ┌───────┐ ┌────────┐
│Kitap A│ │Belgesel│ │Makale C│
└───────┘ └───────┘ └────────┘
```

Bu yapı sayesinde kullanıcı bir mekandan diğerine, bir kitaptan yazarına, yazardan diğer eserlerine doğal bir akışla ilerler. **Serendipity (güzel tesadüf) tasarımla mümkün kılınır.**

### 2.5 Açık Hava Kütüphanesi — Şehri Okumak

İnziva'nın nihai metaforu: **Şehrin kendisi bir kütüphanedir.**

Kullanıcı sokakta yürürken telefonunu açar. Yakınındaki tarihi bir yapıyı görür. Dokunur. O yapının "rafında" duran kitapları, belgeselleri, tarihçeyi okur. Sonra telefonu kapatır ve o yapıya yürür.

**Dijital → Fiziksel döngüsü:**
```
[Ekranda keşfet] → [Bilgilen] → [Merak et] → [Fiziksel olarak git] → [Deneyimle]
```

Platform, kullanıcıyı ekrana bağlamak yerine **ekrandan kaldırıp dünyaya çıkarmayı** hedefler. Bu, mevcut tüm dijital platformların tam tersi bir tasarım hedefidir.

---

## 3. Katma Değer Haritası

### 3.1 Kullanıcıya Sağlanan Değer

| Değer Katmanı | Açıklama | Mevcut Alternatiflerde Var mı? |
|---------------|----------|-------------------------------|
| Güvenli keşif | Uygunsuz içerikle karşılaşma riski sıfır | ❌ (Google Maps, Foursquare) |
| Derinlikli bilgi | Mekanın tarihçesi, mimarı, dönemi | ❌ (HalalTrip, CrescentRating) |
| Külliyat bağlantısı | Mekanla ilgili kitap ve belgesel önerileri | ❌ (Hiçbir platformda yok) |
| İlişkisel keşif | Bir mekandan tematik olarak bağlı diğerlerine | ❌ |
| Vakit koruması | Bağımlılık mekanizması olmayan tasarım | ❌ |
| Fiziksel teşvik | Ekrandan kalkıp gitmeye yönlendirme | ❌ |

### 3.2 Topluma Sağlanan Değer

- **Kültürel hafıza koruması:** Unutulmaya yüz tutmuş mekanların dijital arşivlenmesi
- **Eğitim materyali:** Öğretmenler ve aileler için hazır gezi + okuma rotaları
- **Şehir okuryazarlığı:** İnsanların yaşadıkları şehri tanımasını sağlama
- **Nezih dijital alan:** Ailelerin çocuklarına güvenle verebileceği bir platform

---

## 4. Harita Deneyimi — Çekirdek Ürün

Harita, İnziva'nın kalbidir. Kullanıcının ilk gördüğü ve en çok etkileşime girdiği katmandır. Minimalist ama güçlü olmalıdır.

### 4.1 Harita Tasarım İlkeleri

```
┌─────────────────────────────────────────────────────────┐
│                    TASARIM MANİFESTOSU                   │
├─────────────────────────────────────────────────────────┤
│  • Az eleman, çok anlam                                 │
│  • Beyaz alan kutsaldır                                 │
│  • Her piksel bir amaca hizmet eder                     │
│  • Göz yormayan, nefes aldıran renk paleti              │
│  • Bir dokunuşta derinlik, iki dokunuşta eylem          │
│  • Harita konuşur, UI susar                             │
└─────────────────────────────────────────────────────────┘
```

### 4.2 Harita Katmanları ve Görsel Hiyerarşi

Harita üzerinde mekanlar **kategori bazlı ikonlarla** gösterilir. Renk paleti toprak tonları ve doğal renklerden oluşur:

| Kategori | İkon | Renk | Hex |
|----------|------|------|-----|
| 🕌 İbadethaneler | Kubbe silueti | Koyu yeşil | `#2D5016` |
| 🏛️ Tarihi Yapılar | Kemer motifi | Terrakota | `#8B4513` |
| 📚 Kütüphaneler | Kitap | Lacivert | `#1B3A5C` |
| 🌳 Tabiat Alanları | Yaprak | Orman yeşili | `#4A7C3F` |
| ☕ Nezih Mekanlar | Fincan | Sıcak kahve | `#6B4226` |
| 🎓 Eğitim/Müze | Bina | Antrasit | `#3D3D3D` |

### 4.3 Zoom Seviyelerine Göre Davranış

```
Zoom 1-6   (Ülke/Bölge):  Sadece şehir isimleri + mekan yoğunluk ısı haritası
Zoom 7-10  (Şehir):       Kategori bazlı kümelenmiş noktalar (cluster)
Zoom 11-14 (Semt):        Bireysel mekan ikonları görünür
Zoom 15-18 (Sokak):       İkonlar büyür + mekan adı etiketi belirir
```

**Kümeleme (Clustering) mantığı:**
- Yakın mekanlar tek bir daire içinde sayıyla gösterilir
- Daire boyutu mekan sayısıyla orantılı büyür
- Tıklandığında harita o kümeye zoom yapar (fly-to animasyonu)

### 4.4 Mekan Kartı — Tek Dokunuş Deneyimi

Kullanıcı bir mekana dokunduğunda, haritanın alt kısmından **minimal bir kart** yükselir:

```
┌─────────────────────────────────────────┐
│ ┌─────┐                                │
│ │ 📷  │  Süleymaniye Camii              │
│ │     │  İstanbul, Fatih                │
│ └─────┘  ★ Tarihi Yapı · 1557          │
│                                         │
│  📜 Tarihçe  📚 Kütüphane  🎬 Medya    │
│                                         │
│  ─────────────────────────────────────  │
│  "Mimar Sinan'ın ustalık eseri..."      │
│                                         │
│  [Detayı Gör]          [Yol Tarifi ↗]  │
└─────────────────────────────────────────┘
```

**Kart tasarım kuralları:**
- Ekranın max %40'ını kaplar (harita her zaman görünür kalır)
- Yukarı kaydırılarak tam ekran detay sayfasına dönüşür (bottom sheet pattern)
- Aşağı kaydırılarak kapatılır
- Açılış animasyonu 200ms, yumuşak spring easing

### 4.5 Detay Sayfası — Külliyat Görünümü

Kart yukarı kaydırıldığında tam ekran detay açılır:

```
┌─────────────────────────────────────────┐
│  ← Geri                    ⋮ Paylaş    │
├─────────────────────────────────────────┤
│                                         │
│  [───── Hero Görsel (admin yüklü) ─────]│
│                                         │
│  Süleymaniye Camii                      │
│  Mimar Sinan · 1550-1557 · Fatih/İst.  │
│                                         │
├─────────────────────────────────────────┤
│  📜 Tarihçe │ 📚 Okumalar │ 🎬 Medya │ 📍│
├─────────────────────────────────────────┤
│                                         │
│  [Aktif sekmenin içeriği]               │
│                                         │
│  ─── İlişkili Mekanlar ───             │
│  → Süleymaniye Kütüphanesi (50m)       │
│  → Şehzadebaşı Camii (800m)           │
│  → Beyazıt Devlet Kütüphanesi (400m)  │
│                                         │
└─────────────────────────────────────────┘
```

### 4.6 Harita Etkileşim Detayları

**Arama:**
- Haritanın üstünde minimal bir arama çubuğu
- Mekan adı, kategori, şehir, yazar adı ile aranabilir
- Arama sonuçları harita üzerinde vurgulanır (diğerleri soluklaşır)

**Filtreleme:**
- Arama çubuğunun altında yatay kaydırılabilir kategori chip'leri
- Aktif filtre: dolgulu chip / Pasif: sadece kenarlık
- Birden fazla kategori aynı anda seçilebilir

**Konum bazlı keşif:**
- "Yakınımdakiler" butonu (GPS izni ile)
- Yarıçap: 500m / 1km / 5km seçenekleri
- Mekanlar mesafeye göre sıralanır

**Rota modu:**
- Birden fazla mekan seçilerek "Gezi Rotası" oluşturulabilir
- Rota harita üzerinde çizgi ile gösterilir
- Tahmini yürüme süresi hesaplanır
- Rota paylaşılabilir (link)

### 4.7 Harita Performans Gereksinimleri

| Metrik | Hedef |
|--------|-------|
| İlk yükleme (FCP) | < 1.5 saniye |
| Harita etkileşime hazır (TTI) | < 2.5 saniye |
| Marker render (1000 mekan) | < 100ms |
| Fly-to animasyon | 60fps, 800ms |
| Offline tile cache | Son görüntülenen bölge |
| Bundle boyutu (harita) | < 150KB gzipped |

---

## 5. İçerik Modeli: Mekansal Külliyat

### 5.1 Veri Modeli (Detaylı)

```sql
-- Ana varlıklar ve ilişkileri

MEKAN {
  id, ad, slug, açıklama_kısa, açıklama_uzun,
  latitude, longitude, geometry (PostGIS POINT),
  kategori_id, şehir_id, ilçe,
  yapım_yılı, mimar_id,
  hero_görsel_url, durum (taslak/onaylı/arşiv),
  oluşturan_kullanıcı_id, onaylayan_küratör_id,
  created_at, updated_at
}

KATEGORİ {
  id, ad, slug, ikon, renk_hex, sıra
}

KİTAP {
  id, başlık, yazar_id, isbn, yayınevi,
  yayın_yılı, kapak_url, özet, satın_alma_linki
}

MEDYA {
  id, başlık, tür (belgesel/ders/röportaj),
  kaynak (youtube/trt/peertube), embed_id,
  süre_dakika, onaylayan_admin_id
}

YAZAR {
  id, ad_soyad, biyografi, doğum_yılı,
  uzmanlık_alanı, wikipedia_linki
}

-- İlişki tabloları
MEKAN_KİTAP    { mekan_id, kitap_id, ilgi_notu }
MEKAN_MEDYA    { mekan_id, medya_id, sıra }
MEKAN_İLİŞKİ  { mekan_id_1, mekan_id_2, ilişki_türü }
KİTAP_YAZAR   { kitap_id, yazar_id }
```

### 5.2 İçerik Zenginlik Seviyeleri

Her mekan bir "zenginlik skoru"na sahiptir:

| Seviye | Gereksinim | Haritada Gösterim |
|--------|-----------|-------------------|
| ⬜ Seviye 0 | Sadece konum + ad | Küçük nokta (henüz zenginleştirilmemiş) |
| 🟨 Seviye 1 | + Kısa açıklama + kategori | Normal ikon |
| 🟧 Seviye 2 | + Tarihçe + 1 kitap bağlantısı | Normal ikon + "bilgi var" işareti |
| 🟩 Seviye 3 | + 3+ kitap + 1 medya + ilişkili mekan | Parlak ikon (tam külliyat) |

Bu sistem, içerik ekibine neyin eksik olduğunu gösterir ve önceliklendirme sağlar.

### 5.3 Kaynak Gösterme Politikası (Citation System)

Wikipedia'nın `[citation needed]` mantığı uygulanır:

```
Her bilgi parçası → Kaynak referansı zorunlu

Tarihçe bilgisi    → Akademik kaynak veya resmi kurum
Kitap önerisi      → ISBN + yayınevi
Medya              → Orijinal kaynak (resmi kanal)
Mimari bilgi       → Akademik yayın veya resmi envanter
Güncel bilgi       → Resmi web sitesi veya kurum
```

---

## 6. Kullanıcı Akışları

### 6.1 İlk Ziyaret (Kayıtsız Kullanıcı)

```
Siteye giriş
    │
    ▼
Harita tam ekran açılır (kayıt gerektirmez)
    │
    ▼
Kullanıcı mekanları keşfeder, kartlara dokunur
    │
    ▼
Detay sayfalarını okur (tarihçe, kitaplar, medya)
    │
    ├── Mekan önerisi yapmak isterse → Kayıt ekranı
    └── Devam eder → Sınırsız okuma (paywall yok)
```

**Kritik karar:** İçerik erişimi için kayıt zorunlu DEĞİLDİR. Platform bilgiyi özgürce sunar. Kayıt sadece katkı (mekan önerisi) için gereklidir.

### 6.2 Mekan Önerisi Akışı

```
[Kullanıcı] "Mekan Öner" butonuna basar
    │
    ▼
Haritada konum seçer (pin bırakır) veya adres yazar
    │
    ▼
Minimal form doldurur:
  - Mekan adı (zorunlu)
  - Kategori seçimi (zorunlu)
  - Kısa açıklama (opsiyonel, max 280 karakter)
  - Neden öneriyorsunuz? (opsiyonel)
    │
    ▼
Sistem "Taslak" olarak kaydeder
    │
    ▼
Küratör kuyruğuna düşer
    │
    ├── Küratör onaylar → Zenginleştirme sürecine girer
    └── Küratör reddeder → Kullanıcıya sebep bildirimi
```

### 6.3 Küratör Zenginleştirme Akışı

```
[Onaylanan mekan] → Admin panelinde "Zenginleştir" kuyruğuna düşer
    │
    ▼
Küratör şu adımları tamamlar:
  ☐ Tarihçe yazar veya kaynaklı metin ekler
  ☐ İlgili kitapları bağlar (kitap DB'den seçer veya yeni ekler)
  ☐ Varsa temiz medya embed'i ekler
  ☐ İlişkili mekanları bağlar
  ☐ Hero görsel ekler (telif uygun)
    │
    ▼
Zenginlik seviyesi otomatik hesaplanır
    │
    ▼
Mekan haritada "canlı" olarak görünür
```

### 6.4 Gezi Rotası Oluşturma

```
[Kullanıcı] haritada birden fazla mekan seçer (uzun basma veya "rotaya ekle")
    │
    ▼
Seçilen mekanlar alt panelde liste olarak görünür
    │
    ▼
"Rota Oluştur" → Haritada optimum yürüme rotası çizilir
    │
    ▼
Bilgiler: toplam mesafe, tahmini süre, mekan sırası
    │
    ▼
[Paylaş] → Benzersiz link oluşturulur
[Başla]  → Adım adım navigasyon (basit yönlendirme)
```

---

## 7. Minimalist Tasarım Felsefesi

### 7.1 Temel İlkeler

```
1. ÇIKAR, EKLEME
   → Her yeni eleman eklemeden önce sor: "Bu olmadan çalışır mı?"
   → Çalışıyorsa ekleme.

2. BİR EKRANDA BİR AMAÇ
   → Harita ekranı = keşif
   → Detay sayfası = öğrenme
   → Öneri formu = katkı
   → Hiçbir ekran iki amaca hizmet etmez.

3. İÇERİK KONUŞUR, UI SUSAR
   → Dekoratif eleman yok
   → Gradient, gölge, parlama efekti yok
   → Tipografi ve beyaz alan ile hiyerarşi kurulur

4. HIZLI VEYA HİÇ
   → 3 saniyede yüklenmezse kullanıcı kaybedilir
   → Her etkileşim 200ms altında yanıt verir
   → Skeleton loading ile algılanan hız artırılır
```

### 7.2 Tipografi Sistemi

```
Başlık (H1):     Inter/Satoshi Bold, 24px, letter-spacing: -0.02em
Alt başlık (H2): Inter/Satoshi Medium, 18px
Gövde metin:     Inter/Satoshi Regular, 15px, line-height: 1.6
Küçük metin:     Inter/Satoshi Regular, 13px, renk: %60 opaklık
Arapça/Osmanlıca: Amiri veya Noto Naskh Arabic
```

### 7.3 Renk Sistemi

```
── Temel ──
Arka plan:        #FAFAF8 (kırık beyaz, göz yormayan)
Metin:            #1A1A1A (saf siyah değil, yumuşak)
İkincil metin:    #6B7280
Kenarlık:         #E5E7EB
Vurgu:            #2D5016 (koyu yeşil — doğa, huzur)

── Harita ──
Harita arka plan: Özel stil (gri tonları, minimal etiket)
Su:               #D4E6F1 (çok açık mavi)
Yeşil alan:       #E8F5E9 (çok açık yeşil)
Yol:              #F5F5F5 (neredeyse görünmez)

── Durum ──
Başarı:           #4A7C3F
Uyarı:            #B8860B
Hata:             #8B0000 (koyu, agresif değil)
```

### 7.4 Boşluk ve Grid

```
Temel birim:      8px
Bileşen arası:    16px (2 birim)
Bölüm arası:      32px (4 birim)
Sayfa kenar:      16px (mobil) / 24px (tablet) / 32px (masaüstü)
Kart padding:     16px
Kart radius:      12px
```

### 7.5 Animasyon Kuralları

```
Süre:             150-300ms (asla 500ms üstü)
Easing:           cubic-bezier(0.4, 0, 0.2, 1) — Material Design standardı
Harita fly-to:    800ms, ease-in-out
Bottom sheet:     Spring physics (damping: 0.8, stiffness: 300)
Kural:            Animasyon bilgi iletir, süslemez. Amacı yoksa kaldır.
```

---

## 8. Teknoloji Mimarisi

### 8.1 Birincil Yığın (Hız + Maliyet Optimizasyonu)

```
┌─────────────────────────────────────────────────────────┐
│                      KULLANICI                           │
└────────────────────────┬────────────────────────────────┘
                         │ HTTPS
                         ▼
┌─────────────────────────────────────────────────────────┐
│              CDN / Edge (Cloudflare)                     │
│         Statik dosyalar + harita tile cache              │
└────────────────────────┬────────────────────────────────┘
                         │
          ┌──────────────┼──────────────┐
          ▼                             ▼
┌──────────────────┐          ┌──────────────────┐
│   Next.js App    │          │  MapLibre Tiles  │
│   (Vercel Edge)  │          │  (PMTiles/Self)  │
│                  │          │                  │
│ • SSR/SSG sayfalar│         │ • Özel stil      │
│ • API Routes     │          │ • Offline cache  │
│ • PWA Shell      │          │ • Vector tiles   │
└────────┬─────────┘          └──────────────────┘
         │
         ▼
┌─────────────────────────────────────────────────────────┐
│                    Supabase                              │
│                                                         │
│  ┌─────────────┐  ┌──────────┐  ┌─────────────────┐   │
│  │ PostgreSQL  │  │   Auth   │  │    Storage      │   │
│  │ + PostGIS   │  │          │  │  (görseller)    │   │
│  └─────────────┘  └──────────┘  └─────────────────┘   │
│                                                         │
│  ┌─────────────┐  ┌──────────────────────────────┐     │
│  │  Realtime   │  │  Edge Functions (Deno)       │     │
│  │ (opsiyonel) │  │  • Geocoding                 │     │
│  └─────────────┘  │  • Bildirim                  │     │
│                    │  • Mekan zenginlik hesaplama │     │
│                    └──────────────────────────────┘     │
└─────────────────────────────────────────────────────────┘
```

### 8.2 Harita Teknoloji Detayı

| Bileşen | Teknoloji | Neden |
|---------|-----------|-------|
| Render engine | MapLibre GL JS | Açık kaynak, ücretsiz, WebGL performansı |
| Tile kaynağı | OpenStreetMap + özel stil | Bağımsızlık, maliyet sıfır |
| Tile formatı | PMTiles (self-hosted) | CDN dostu, tek dosya, hızlı |
| Stil | Özel JSON stil dosyası | Minimalist, marka uyumlu |
| Geocoding | Nominatim (OSM) veya Photon | Ücretsiz, self-host edilebilir |
| Routing | OSRM veya Valhalla | Yürüme rotası hesaplama |
| Clustering | Supercluster (client-side) | 60fps, 10K+ nokta |

### 8.3 Harita Stil Özelleştirmesi

Varsayılan OSM haritası çok "gürültülü"dür. İnziva için özel bir stil oluşturulur:

```json
{
  "felsefe": "Harita arka plandır, mekanlar ön plandadır",
  "kurallar": [
    "Ticari mekan etiketleri gizlenir",
    "Yol isimleri sadece zoom 15+ seviyesinde görünür",
    "Renkler pastel ve düşük doygunlukta",
    "Su alanları çok açık mavi",
    "Yeşil alanlar çok açık yeşil",
    "Binalar açık gri, kenarlıksız",
    "Font: sistem fontu, küçük punto"
  ]
}
```

### 8.4 PWA Stratejisi

```
Service Worker Katmanları:
├── Precache: App shell, harita stil dosyası, ikonlar
├── Runtime cache: Harita tile'ları (Cache First)
├── Runtime cache: API yanıtları (Stale While Revalidate)
└── Offline fallback: "Çevrimdışısınız" sayfası + son görüntülenen mekanlar

Manifest:
├── display: standalone
├── orientation: portrait
├── theme_color: #2D5016
├── background_color: #FAFAF8
└── shortcuts: ["Yakınımdakiler", "Harita"]
```

### 8.5 Performans Bütçesi

| Metrik | Bütçe | Ölçüm |
|--------|-------|-------|
| First Contentful Paint | < 1.2s | Lighthouse |
| Largest Contentful Paint | < 2.0s | Lighthouse |
| Total Blocking Time | < 150ms | Lighthouse |
| Cumulative Layout Shift | < 0.05 | Lighthouse |
| JS Bundle (initial) | < 100KB gzip | Webpack analyzer |
| Harita kütüphanesi | < 150KB gzip | MapLibre GL JS |
| Lighthouse skoru | > 95 (tüm kategoriler) | CI/CD pipeline |

### 8.6 Güvenlik Mimarisi

```
┌─── Uygulama Katmanı ───┐
│ • CSP: sadece self + youtube-nocookie.com + supabase
│ • CORS: sadece inziva.net domain'leri
│ • Rate limit: 100 req/dk (anonim), 300 req/dk (kayıtlı)
│ • Mekan önerisi: 5/gün limit
│ • Input sanitization: DOMPurify + server-side validation
└─────────────────────────┘

┌─── Auth Katmanı ───┐
│ • Supabase Auth (email magic link veya OAuth)
│ • Admin: 2FA zorunlu (TOTP)
│ • Küratör: email doğrulamalı davet sistemi
│ • JWT token rotation: 1 saat
└────────────────────┘

┌─── Veri Katmanı ───┐
│ • Row Level Security (RLS) — Supabase native
│ • Kullanıcı sadece kendi önerilerini görebilir
│ • Admin/Küratör tüm taslakları görebilir
│ • Soft delete (veri asla fiziksel silinmez)
└────────────────────┘
```

---

## 9. Pazar Konumlanması

### 9.1 Rakip Matrisi

| Platform | Mekan Keşfi | Bilgi Derinliği | Değer Filtresi | Harita UX | Ücretsiz |
|----------|:-----------:|:---------------:|:--------------:|:---------:|:--------:|
| Google Maps | ★★★★★ | ★★☆☆☆ | ☆☆☆☆☆ | ★★★★★ | ✓ |
| Wikipedia | ★☆☆☆☆ | ★★★★★ | ☆☆☆☆☆ | ☆☆☆☆☆ | ✓ |
| Atlas Obscura | ★★★★☆ | ★★★☆☆ | ☆☆☆☆☆ | ★★★☆☆ | ✓ |
| HalalTrip | ★★★☆☆ | ★☆☆☆☆ | ★★★☆☆ | ★★☆☆☆ | △ |
| **İnziva.net** | **★★★★☆** | **★★★★★** | **★★★★★** | **★★★★☆** | **✓** |

### 9.2 Benzersiz Değer Önerisi (UVP)

> "Güvenle keşfet, derinlemesine öğren, dışarı çık ve yaşa."

Tek cümlede: **Filtrelenmiş mekanlar + Ansiklopedik derinlik + Minimalist harita = İnziva**

### 9.3 Hedef Kitle Segmentleri

| Segment | İhtiyaç | İnziva'nın Cevabı |
|---------|---------|-------------------|
| Muhafazakar aileler | Çocuklarla güvenli gezi planı | Filtrelenmiş mekanlar + rota |
| Tarih meraklıları | Mekanların hikayesini öğrenme | Külliyat sistemi |
| Öğrenciler/Akademisyenler | Araştırma kaynağı | Kaynaklı bilgi + kitap bağlantıları |
| Turistler (İslami turizm) | Nezih mekan keşfi | Çok dilli, harita odaklı UX |
| Eğitimciler | Gezi + ders materyali | Rota + külliyat birleşimi |

---

## 10. Yol Haritası

### Faz 0: Hazırlık — 2 Hafta
- [ ] Veritabanı şeması finalize
- [ ] Harita stil dosyası tasarımı
- [ ] Pilot veri seti hazırlığı (İstanbul, 30 mekan, tam külliyat)
- [ ] Tasarım sistemi (renk, tipografi, spacing) dokümantasyonu
- [ ] Tech stack kurulumu (Next.js + Supabase + MapLibre)

### Faz 1: MVP — 6 Hafta
- [ ] Harita arayüzü (kümeleme, zoom davranışları, özel stil)
- [ ] Mekan kartı ve detay sayfası (bottom sheet pattern)
- [ ] Arama ve kategori filtreleme
- [ ] Admin paneli (mekan CRUD + onay/red)
- [ ] PWA manifest + service worker (offline tile cache)
- [ ] SEO optimizasyonu (SSG mekan sayfaları)
- [ ] Pilot: İstanbul 50 mekan ile soft launch

### Faz 2: Topluluk — 8 Hafta
- [ ] Kullanıcı kayıt sistemi (magic link)
- [ ] Mekan önerisi formu + karantina akışı
- [ ] Küratör davet ve yetki sistemi
- [ ] Bildirim sistemi (günde max 1, saygılı)
- [ ] "Yakınımdakiler" özelliği (GPS)
- [ ] Gezi rotası oluşturma ve paylaşma
- [ ] Mekan zenginlik skoru otomasyonu

### Faz 3: Derinlik — 12 Hafta
- [ ] Kitap/yazar veritabanı genişletme (500+ kitap)
- [ ] Temiz medya embed sistemi (admin onaylı)
- [ ] İlişkili mekanlar ağı (tematik bağlantılar)
- [ ] Çoklu şehir (Ankara, Bursa, Konya, Edirne)
- [ ] Offline harita paketi (seyahat modu)
- [ ] Erişilebilirlik denetimi (WCAG 2.1 AA)

### Faz 4: Ekosistem — Süresiz
- [ ] Topluluk küratörlük programı (başvuru + eğitim)
- [ ] Eğitim kurumlarıyla işbirliği
- [ ] Çok dilli destek (Arapça, İngilizce, Boşnakça)
- [ ] Açık API (üçüncü parti entegrasyonlar)
- [ ] Yıllık "Şehir Okuma Festivali" organizasyonu (fiziksel etkinlik)

---

## 11. Etik Çerçeve ve Kırmızı Çizgiler

### 11.1 Asla Yapılmayacaklar

| # | İlke | Teknik Karşılığı |
|---|------|-------------------|
| 1 | Reklam algoritması yok | Tracking pixel, analytics profiling kodlanmaz |
| 2 | Uygunsuz içerik yok | Upload modülü yok, CSP katı |
| 3 | Müzik/ses modülü yok | Audio API kullanılmaz |
| 4 | Sonsuz kaydırma yok | Pagination veya "daha fazla göster" butonu |
| 5 | Veri satışı yok | Üçüncü parti SDK yok |
| 6 | Alkollü/uygunsuz mekan yok | Kategori olarak bile mevcut değil |
| 7 | Bağımlılık mekanizması yok | Streak, rozet, liderlik tablosu yok |
| 8 | Dark pattern yok | Manipülatif UI kalıpları yasak |
| 9 | Bildirim spam yok | Günde max 1, kullanıcı tam kontrol |
| 10 | Paywall yok | Bilgi erişimi her zaman ücretsiz |

### 11.2 Her Zaman Yapılacaklar

- ✓ Kaynak gösterme zorunluluğu (her bilgi parçası referanslı)
- ✓ Şeffaf moderasyon (red sebebi kullanıcıya bildirilir)
- ✓ Erişilebilirlik (WCAG 2.1 AA, ekran okuyucu uyumu)
- ✓ Gizlilik (minimum veri toplama, KVKK uyumu)
- ✓ Açık kaynak bileşenlerin lisanslara uygun kullanımı
- ✓ Performans önceliği (hız = saygı)

### 11.3 Gelir Modeli (Sürdürülebilirlik)

Platform ticari değildir ama sürdürülebilir olmalıdır:

| Kaynak | Açıklama |
|--------|----------|
| Bağış | Gönüllü katkı (Patreon/BuyMeACoffee modeli) |
| Kurumsal sponsorluk | Belediyeler, kültür bakanlığı, vakıflar |
| API lisansı | Ticari kullanım için ücretli API erişimi |
| Eğitim paketi | Okullar için özel gezi rotası + materyal paketi |

**Asla:** Reklam, veri satışı, premium içerik kilidi.

---

## Kapanış

İnziva.net, bir yazılım projesinden öte, dijital dünyada inşa edilecek **nezih bir kültür merkezi**dir.

Wikipedia'nın bilgi demokratikleşmesini, Academia.edu'nun akademik derinliğini ve bir kütüphanenin sükunetini tek bir platformda birleştirir — ama hepsinden farklı olarak, bilinçli bir değer süzgecinden geçirir.

**Tasarım felsefesi:** Az ama öz. Minimalist ama güçlü. Sessiz ama etkili.

**Hedef:** Kullanıcının ekranına baktığında huzur bulması, ekranından kalkıp dışarı çıktığında ise o huzuru fiziksel dünyada yaşaması.

---

*Bu doküman, İnziva.net projesinin canlı referans belgesidir ve geliştirme sürecinde güncellenir.*

*Son güncelleme: 2025*
