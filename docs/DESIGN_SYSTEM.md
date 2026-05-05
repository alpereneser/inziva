# İnziva.net — Design System

> *"İçerik konuşur, arayüz susar."*

---

## Tasarım Dili: "Sessiz Bilgi" (Quiet Knowledge)

```
Felsefe:  İçerik konuşur, arayüz susar.
Hissiyat: Bir kütüphanenin sessizliği, bir müzenin düzeni.
Metafor:  Açık bir kitap — temiz sayfa, net tipografi, bol kenar boşluğu.
```

---

## İlham Kaynakları

| Platform | Ne Alıyoruz | Ne Almıyoruz |
|----------|-------------|--------------|
| Wikipedia | İçerik hiyerarşisi, infobox, kaynak gösterme, sade tipografi | Eski görünüm, kalabalık sidebar |
| Academia.edu | Paper card yapısı, yazar bağlantıları, ilişkili içerik | Paywall, agresif bildirimler |
| Atlas Obscura | Harita-first deneyim, mekan kartları, keşif hissi | Reklam, filtresiz içerik |
| Are.na | Minimalizm, bilgi küratörlüğü, sessiz UI | Çok soyut |
| Notion | Blok bazlı içerik, temiz tipografi, beyaz alan | Karmaşık, çok amaçlı |

---

## Renk Paleti

### Temel

| İsim | Hex | Kullanım |
|------|-----|----------|
| Primary | #1B3A5C | Başlıklar, vurgu, CTA, navigasyon |
| Background | #FAFAF8 | Sayfa arka planı |
| Text | #1A1A1A | Ana metin |
| Secondary | #6B7280 | Yardımcı metin, meta |
| Border | #E5E7EB | Kart kenarlıkları, ayırıcılar |
| Accent | #B8860B | Badge, önemli bilgi |
| Error | #8B0000 | Hata mesajları |
| Surface | #FFFFFF | Kart arka planı |

### Kategori

| Kategori | Hex | İkon |
|----------|-----|------|
| İbadethaneler | #2D5016 | Kubbe silueti |
| Tarihi Yapılar | #8B4513 | Kemer motifi |
| Kütüphaneler | #1B3A5C | Kitap |
| Tabiat Alanları | #4A7C3F | Yaprak |
| Nezih Mekanlar | #6B4226 | Fincan |
| Eğitim/Müze | #3D3D3D | Bina |

---

## Tipografi

| Seviye | Font | Boyut | Ağırlık |
|--------|------|-------|---------|
| H1 | Inter | 28-32px | Bold |
| H2 | Inter | 20-24px | SemiBold |
| H3 | Inter | 18px | Medium |
| Body | Inter | 15-16px | Regular |
| Small | Inter | 13px | Regular, 60% opacity |
| Label | Inter | 11px | Medium, uppercase |
| Mono | JetBrains Mono | 13px | Regular |

Line-height: 1.7 (gövde metin). Font self-host edilir.

---

## Boşluk Sistemi

| Token | Değer | Kullanım |
|-------|-------|----------|
| xs | 4px | İkon-metin arası |
| sm | 8px | Temel birim |
| md | 16px | Bileşen arası |
| lg | 24px | Bölüm içi |
| xl | 32px | Bölüm arası |
| 2xl | 48px | Sayfa bölümleri |

Kart padding: 16px (mobil) / 24px (masaüstü)
Sayfa kenar: 16px (mobil) / 32px (masaüstü)

---

## Yüzey ve Gölge

| Özellik | Değer |
|---------|-------|
| Kart radius | 12px |
| Kart gölge | 0 1px 3px rgba(0,0,0,0.08) |
| Kart hover gölge | 0 4px 12px rgba(0,0,0,0.12) |
| Kart kenarlık | 1px solid #E5E7EB |

---

## Animasyon

| Tür | Süre | Easing |
|-----|------|--------|
| Hover/Focus | 150ms | ease |
| Açılma/Kapanma | 250ms | cubic-bezier(0.4, 0, 0.2, 1) |
| Sayfa geçişi | 400ms | cubic-bezier(0.4, 0, 0.2, 1) |
| Harita fly-to | 800ms | ease-in-out |
| Bottom sheet | Spring | damping: 0.8, stiffness: 300 |

Kural: Animasyon bilgi iletir, süslemez.

---

## Komponentler

### 1. MapView (Ana Ekran)

Tam ekran harita. Üstte minimal arama, altta kategori chip'leri.

```
┌─────────────────────────────────────────┐
│ [🔍 Mekan ara...]        [📍] [☰]      │
├─────────────────────────────────────────┤
│                                         │
│           TAM EKRAN HARİTA              │
│          (MapLibre GL JS)               │
│                                         │
│   🕌        🏛️     📚                    │
│        🌳              ☕                │
│                                         │
├─────────────────────────────────────────┤
│ [🕌 Cami] [🏛️ Tarih] [📚 Kütüp] [🌳 Doğa]│
└─────────────────────────────────────────┘
```

### 2. PlaceCard (Bottom Sheet)

Mekana dokunulduğunda alttan yükselen kart. Max ekranın %40'ı.

```
┌─────────────────────────────────────────┐
│  ━━━━━━  (sürükleme çubuğu)            │
│                                         │
│  Süleymaniye Camii                      │
│  Fatih, İstanbul · 1557                 │
│  🏛️ Tarihi Yapı                         │
│                                         │
│  "Mimar Sinan'ın ustalık eseri..."      │
│                                         │
│  [Detayı Gör]            [Yol Tarifi ↗] │
└─────────────────────────────────────────┘
```

### 3. PlaceDetail (Tam Sayfa)

Bottom sheet yukarı kaydırıldığında açılır.

```
┌─────────────────────────────────────────┐
│ ← Geri                        ⋮ Paylaş │
├─────────────────────────────────────────┤
│ [────── Hero Görsel ──────]             │
│                                         │
│ Süleymaniye Camii                       │
│ Mimar Sinan · 1550-1557 · Fatih/İst.   │
├─────────────────────────────────────────┤
│ 📜 Tarihçe │ 📚 Okumalar │ 🎬 Medya │ 📍 │
├─────────────────────────────────────────┤
│                                         │
│ [Aktif sekme içeriği]                   │
│                                         │
│ ─── İlişkili Mekanlar ───              │
│ → Süleymaniye Kütüphanesi (50m)        │
│ → Şehzadebaşı Camii (800m)            │
└─────────────────────────────────────────┘
```

### 4. InfoBox (Wikipedia Tarzı)

Mekan meta bilgilerini yapılandırılmış gösterir.

```
┌─────────────────────────────────────────┐
│ MEKAN BİLGİSİ                           │
├─────────────────────────────────────────┤
│ Yapım Yılı     1550-1557               │
│ Mimar           Mimar Sinan            │
│ Dönem           Osmanlı Klasik         │
│ Tür             Külliye                 │
│ Durum           Ziyarete açık          │
│ Konum           41.016° N, 28.964° E   │
└─────────────────────────────────────────┘
```

### 5. BookCard (Academia.edu Paper Tarzı)

```
┌─────────────────────────────────────────┐
│ 📕  Osmanlı Mimarisinde Külliye Geleneği│
│     Prof. Dr. Ahmet Yılmaz              │
│     İst. Üniv. Yayınları, 2018          │
│                                         │
│     "Osmanlı külliye geleneğinin        │
│      mimari boyutlarını inceler."       │
│                                         │
│     [Detay →]                           │
└─────────────────────────────────────────┘
```

### 6. MediaEmbed (Temiz Video)

```
┌─────────────────────────────────────────┐
│ ┌─────────────────────────────────────┐ │
│ │                                     │ │
│ │         VIDEO EMBED                 │ │
│ │    (youtube-nocookie.com)           │ │
│ │                                     │ │
│ └─────────────────────────────────────┘ │
│ Mimar Sinan Belgeseli · TRT · 45 dk    │
└─────────────────────────────────────────┘
```

### 7. CategoryChip (Filtre)

```
Aktif:    [██ 🕌 Camiler ██]  (dolgulu, beyaz metin)
Pasif:    [ ○ 🏛️ Tarih    ]  (kenarlık, gri metin)
```

### 8. SearchBar (Arama)

```
┌─────────────────────────────────────────┐
│ 🔍  Mekan, kitap veya yazar ara...      │
└─────────────────────────────────────────┘
```

Minimal, yuvarlak köşe, hafif gölge. Odaklanınca genişler.

### 9. SourceRef (Kaynak Gösterme)

```
Satır içi:  ...inşa edilmiştir. [1]
Dipnot:     [1] Cansever, T. (1985). Mimar Sinan. İstanbul: Cem Yayınevi.
```

### 10. RelatedList (İlişkili Mekanlar)

```
┌─────────────────────────────────────────┐
│ İLİŞKİLİ MEKANLAR                       │
├─────────────────────────────────────────┤
│ → Süleymaniye Kütüphanesi     50m  📚  │
│ → Şehzadebaşı Camii          800m 🕌  │
│ → Beyazıt Devlet Kütüphanesi  400m 📚  │
└─────────────────────────────────────────┘
```

### 11. OfflineBanner

```
┌─────────────────────────────────────────┐
│ ⚡ Çevrimdışı · Kaydedilen mekanlar     │
│    erişilebilir                         │
└─────────────────────────────────────────┘
```

Sarı arka plan, üstte sabit, online olunca kaybolur.

### 12. InstallPrompt

```
┌─────────────────────────────────────────┐
│ 📱 İnziva'yı ana ekranınıza ekleyin     │
│    Hızlı erişim, offline kullanım       │
│                                         │
│    [Ekle]              [Şimdi değil]    │
└─────────────────────────────────────────┘
```

Altta, minimal. 3. ziyaretten önce gösterilmez.

---

## Tasarım Kuralları

1. İçerik önce — Dekorasyon yok, her piksel bilgi taşır
2. Beyaz alan kutsaldır — Sıkışık tasarım yasak
3. Tek ekran, tek amaç — Harita = keşif, Detay = öğrenme
4. Tipografi ile hiyerarşi — Font weight ile ayrım
5. Kağıt metaforu — Kırık beyaz arka plan, hafif gölgeli kartlar
6. Sessiz animasyon — Sadece geçişlerde, dikkat çekmek için değil
7. Mobile-first — Önce telefon, sonra masaüstü

---

## Responsive Breakpoints

| İsim | Genişlik | Düzen |
|------|----------|-------|
| Mobile | 0-639px | Tek kolon, bottom sheet |
| Tablet | 640-1023px | Harita + yan panel |
| Desktop | 1024px+ | Harita (%60) + detay panel (%40) |

---

## Erişilebilirlik

- Renk kontrastı min 4.5:1 (WCAG AA)
- Focus göstergesi her etkileşimli elemanda
- Ekran okuyucu uyumlu landmark'lar
- Harita için metin alternatifi (mekan listesi görünümü)
- Klavye navigasyonu tam destekli
- Reduced motion tercihine saygı

---

*Bu doküman, İnziva.net tasarım kararlarının referansıdır.*
