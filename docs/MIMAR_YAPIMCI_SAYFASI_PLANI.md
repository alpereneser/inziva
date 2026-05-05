# Mimar / Yapımcı Detay Sayfası — Plan

> *Her mimarın, her yapımcının kendi külliyat sayfası.*

---

## URL Yapısı

```
/authors/mimar-sinan          → Mimar Sinan detay sayfası
/authors/turgut-cansever      → Turgut Cansever detay sayfası
```

---

## Sayfa Yapısı

```
┌──────────────────────────────────────────────────────────────┐
│  ← Geri                                                      │
├──────────────────────────────────────────────────────────────┤
│                                                              │
│  [Avatar/Portre]                                             │
│                                                              │
│  Mimar Sinan                                                 │
│  1489-1588 · Mimar · Osmanlı İmparatorluğu                  │
│                                                              │
│  "Osmanlı İmparatorluğu'nun baş mimarı. 365'ten fazla       │
│   eser tasarlamıştır."                                       │
│                                                              │
├──────────────────────────────────────────────────────────────┤
│  📍 Eserleri (12) │ 📚 Hakkında Yazılanlar (8) │ 🎬 Medya   │
├──────────────────────────────────────────────────────────────┤
│                                                              │
│  [Eserleri sekmesi — mekan kartları grid]                    │
│  Süleymaniye Camii · Selimiye Camii · Şehzadebaşı...        │
│                                                              │
│  [Hakkında Yazılanlar — kitap kartları]                      │
│  Sinan'ın Sırları · Mimar Sinan Eserleri...                  │
│                                                              │
│  [Medya — belgesel kartları]                                 │
│  Mimar Sinan Belgeseli (TRT)...                              │
│                                                              │
├──────────────────────────────────────────────────────────────┤
│  Sidebar:                                                    │
│  ┌─────────────────────┐                                     │
│  │ BİLGİ               │                                     │
│  │ Doğum: 1489         │                                     │
│  │ Ölüm: 1588          │                                     │
│  │ Uzmanlık: Mimari    │                                     │
│  │ Dönem: Osmanlı      │                                     │
│  │ Eser Sayısı: 365+   │                                     │
│  └─────────────────────┘                                     │
│                                                              │
│  Zaman Çizelgesi:                                            │
│  1550 — Şehzadebaşı (çıraklık)                              │
│  1557 — Süleymaniye (kalfalık)                               │
│  1575 — Selimiye (ustalık)                                   │
│                                                              │
└──────────────────────────────────────────────────────────────┘
```

---

## Veri Modeli

Mevcut `Author` modeli yeterli, ek alanlar:

```ruby
# Eklenecek alanlar (migration)
add_column :authors, :portrait_url, :string
add_column :authors, :death_year, :string
add_column :authors, :era, :string
add_column :authors, :nationality, :string
add_column :authors, :notable_works_count, :integer
add_column :authors, :long_bio, :text
```

---

## İlişkiler

```
Author
├── has_many :books (yazarın kitapları)
├── has_many :places, through: ... (mimarın eserleri — yeni ilişki tablosu)
└── has_many :media (hakkında çekilen belgeseller — yeni ilişki)

# Yeni tablo: place_architects
place_architects:
  - place_id
  - author_id
  - role (mimar/yapımcı/restorasyoncu)
```

---

## SEO

```
Title: "Mimar Sinan — Eserleri ve Külliyatı | İnziva"
Description: "Osmanlı İmparatorluğu'nun baş mimarı Mimar Sinan'ın 365+ eseri, hakkında yazılan kitaplar ve belgeseller."
URL: /authors/mimar-sinan
Schema.org: Person + architect
```

---

## Uygulama Adımları

1. Migration: Author'a ek alanlar
2. `place_architects` ilişki tablosu
3. AuthorsController#show
4. View: Sekmeli detay sayfası
5. Seed data: Mimar Sinan eserleri bağlantısı
6. Külliyat'tan ve mekan detaydan link

---

*Bu plan onaylandıktan sonra kodlanacaktır.*
