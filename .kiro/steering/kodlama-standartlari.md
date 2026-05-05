---
inclusion: always
---

# İnziva.net — Kodlama Mühendisliği Standartları

Bu proje Ruby on Rails 8 + Hotwire + PWA yığını ile geliştirilmektedir. Aşağıdaki standartlara her zaman uyulmalıdır.

---

## Dil Kuralları

- Değişken isimleri, method isimleri, sınıf isimleri, dosya isimleri, route'lar: **İngilizce**
- Kod yorumları (comments): **Türkçe**
- Git commit mesajları: **Türkçe**
- Domain terimleri İngilizce karşılıklarıyla kullanılır (place, book, media, author, curator, library)

---

## Yorum (Comment) Standardı

Her dosyanın başında Türkçe blok yorum bulunur:

```ruby
# ============================================================
# Mekan Onaylama Servisi
# ============================================================
# Küratör tarafından gönderilen onay/red kararını işler.
# Onay durumunda mekanı haritada görünür yapar ve
# zenginleştirme kuyruğuna ekler.
# ============================================================
```

Her public method'un üstünde Türkçe açıklama bulunur:

```ruby
# Mekanı onaylar ve zenginleştirme kuyruğuna ekler.
def approve!
end
```

Karmaşık iş mantığı satırlarında inline Türkçe yorum eklenir. "Neden" açıklanır, "ne" değil.

---

## Mimari İlkeler

### Rails Doctrine (DHH)

- **Convention over Configuration** — Rails varsayılanlarına uy, gereksiz config yazma
- **Majestic Monolith** — Tek uygulama, tek repo, tek deploy. Microservice yasak.
- **Omakase Stack** — Rails'in sunduğu araçları kullan (Hotwire, Solid Cache, Solid Queue, Kamal)
- **Integrated Systems** — Frontend/backend ayrımı yok. Hotwire ile tek sistem.
- **No Premature Abstraction** — Üç kez tekrar edene kadar DRY uygulama

### DDD (Domain-Driven Design) Uyarlaması

- **Entity** → ActiveRecord Model
- **Value Object** → Plain Ruby Object (immutable)
- **Aggregate Root** → Ana model (Place → altındaki books, media)
- **Domain Service** → Service Object
- **Bounded Context** → Namespace (`Admin::`, `Curator::`, `Public::`)

### SOLID

- **Single Responsibility** — Her sınıf tek bir iş yapar
- **Open/Closed** — Genişlemeye açık, değişikliğe kapalı
- **Liskov Substitution** — Alt sınıf üst sınıfın yerine geçebilmeli
- **Interface Segregation** — Küçük, odaklı modüller
- **Dependency Inversion** — Somuta değil soyuta bağlan

### Diğer Prensipler

- **KISS** — En basit çözüm en iyi çözümdür
- **YAGNI** — İhtiyaç olmayan şeyi kodlama
- **Law of Demeter** — Bir nesne sadece doğrudan komşularıyla konuşur
- **Fail Fast** — Hata erken fırlatılır, sessizce yutulmaz
- **Composition over Inheritance** — Miras yerine module/concern tercih et

---

## Kod Organizasyonu

```
app/
├── models/                    # ActiveRecord modelleri + iş mantığı
├── controllers/
│   ├── public/                # Herkese açık (harita, mekan detay, arama)
│   ├── member/                # Kayıtlı kullanıcı (öneri gönderme)
│   └── admin/                 # Yönetim (onay, zenginleştirme, küratör)
├── services/                  # Karmaşık iş operasyonları
├── queries/                   # Karmaşık veritabanı sorguları
├── value_objects/             # Immutable değer nesneleri (Coordinate, Address)
├── policies/                  # Yetkilendirme kuralları
├── presenters/                # View için veri hazırlama
├── jobs/                      # Solid Queue arka plan işleri
└── views/                     # ERB şablonları + Turbo Frames
```

### Katman Sorumlulukları

| Katman | Sorumluluk | Kural |
|--------|-----------|-------|
| Model | İş mantığı, validasyon, ilişkiler | Domain logic burada yaşar |
| Controller | HTTP request/response | Max 7 action, ince tutulur |
| View | Sunum | Logic yok, sadece gösterim |
| Service Object | Karmaşık operasyonlar | Birden fazla modeli koordine eden işler |
| Query Object | Karmaşık sorgular | Scope'a sığmayan sorgular |
| Value Object | Değer taşıma | Immutable, eşitlik value-based |
| Policy | Yetkilendirme | "Bu kullanıcı bunu yapabilir mi?" |

---

## İsimlendirme Kuralları

| Öğe | Kural | Örnek |
|-----|-------|-------|
| Model | Tekil, PascalCase, İngilizce | `Place`, `BookRecommendation` |
| Controller | Çoğul, PascalCase | `PlacesController` |
| Tablo | Çoğul, snake_case | `places`, `book_recommendations` |
| Method | snake_case, fiil ile başla | `approve!`, `calculate_richness` |
| Boolean method | soru ile bitir | `approved?`, `active?` |
| Scope | anlamlı isim | `scope :approved, -> { where(status: :approved) }` |
| Service Object | İsim + iş | `PlaceApprovalService` |
| Job | İsim + Job | `EnrichmentJob` |
| Route/URL | İngilizce, slug Türkçe olabilir | `/places/suleymaniye-camii` |
| Değişken | snake_case, İngilizce | `place_count`, `current_curator` |
| Sabit | SCREAMING_SNAKE_CASE | `MAX_DAILY_SUGGESTIONS = 5` |

---

## Güvenlik Kuralları

- **Strong Parameters** — Her controller'da permit listesi zorunlu
- **CSRF koruması** — Asla kapatma
- **SQL Injection** — Raw SQL yasak (zorunlu değilse). ActiveRecord kullan
- **XSS** — `html_safe` kullanma, ERB auto-escape'e güven
- **Mass Assignment** — Sadece izin verilen alanlar güncellenebilir
- **Authorization** — Her action'da yetki kontrolü (Pundit veya Action Policy)
- **Rate Limiting** — `Rack::Attack` ile brute force koruması
- **CSP** — Content Security Policy aktif, sadece onaylı kaynaklar
- **Bağımlılık güvenliği** — `bundle audit` CI'da zorunlu

---

## Performans Kuralları

- **N+1 sorgu yasak** — `includes` / `eager_load` zorunlu. `bullet` gem ile tespit.
- **Database index** — Her foreign key ve sık sorgulanan alana index
- **Fragment caching** — Tekrar eden view parçaları cache'lenir (Solid Cache)
- **Pagination** — Asla tüm kayıtları çekme. `pagy` gem kullan.
- **Background jobs** — 500ms üstü her iş Solid Queue'ya gider
- **Lazy loading** — Görseller ve harita tile'ları lazy load
- **PostGIS spatial index** — GiST index, mekansal sorgularda zorunlu
- **Bundle boyutu** — JS < 100KB gzip, CSS < 30KB gzip

---

## Test Standartları

- Her model'e unit test (validasyon, ilişki, method)
- Her kritik akışa integration test (öneri, onay, arama)
- System test (E2E) harita etkileşimi ve PWA için
- Test coverage minimum %80
- Factory over Fixture (`FactoryBot`)
- Descriptive test names: `test "unapproved place is not visible on map"`
- Test dili: İngilizce (method isimleri), Türkçe yorum

---

## Git Standartları

### Commit Mesajı Formatı

```
[kategori] kısa açıklama (Türkçe)
```

Kategoriler:
- `[özellik]` — Yeni özellik
- `[düzeltme]` — Bug fix
- `[iyileştirme]` — Refactoring, performans
- `[belge]` — Dokümantasyon
- `[test]` — Test ekleme/güncelleme
- `[altyapı]` — CI/CD, deploy, config

### Branch İsimlendirme

```
ozellik/place-approval-flow
duzeltme/map-cluster-zoom-bug
iyilestirme/query-n-plus-one
```

### Kurallar

- Main branch her zaman deploy edilebilir durumda
- PR boyutu max 400 satır (büyükse böl)
- Her PR'da en az 1 review
- Force push yasak (main'e)

---

## Kod Kalite Araçları (CI'da Zorunlu)

| Araç | Amaç |
|------|-------|
| RuboCop | Ruby stil ve lint kontrolü |
| Brakeman | Güvenlik taraması (statik analiz) |
| Bundle Audit | Gem güvenlik açığı taraması |
| Bullet | N+1 sorgu tespiti (development) |
| SimpleCov | Test coverage raporu (min %80) |
| ERB Lint | View dosyaları lint |
| Database Consistency | Model-DB uyumsuzluk tespiti |

---

## Hotwire Kuralları

- Turbo Drive varsayılan olarak aktif, gereksiz yere kapatma
- Turbo Frames ile partial güncelleme yap, tam sayfa yenileme minimum
- Stimulus controller'lar küçük ve tek amaçlı olsun
- Stimulus'ta DOM manipülasyonu minimum, veri akışı server'dan gelsin
- Custom JavaScript sadece harita (MapLibre) ve PWA (Service Worker) için

---

## PWA Kuralları

- Service Worker stratejileri: Precache (shell), Cache First (tile), Stale While Revalidate (veri)
- Offline fallback sayfası her zaman mevcut
- Background Sync ile offline form gönderimi desteklenir
- Push notification: günde max 1, 22:00-08:00 arası gönderilmez
- Install prompt: 3. ziyaretten önce gösterilmez

---

## Bağımsızlık Kuralları

- Apple, Google, Microsoft, Amazon, Vercel, Meta teknolojilerine bağımlılık yasak
- React, Next.js, TypeScript, Angular, .NET, Swift kullanılmaz
- Hosting: Hetzner veya benzeri bağımsız Avrupa sağlayıcısı
- CDN: BunnyCDN veya benzeri bağımsız sağlayıcı
- Harita: MapLibre GL JS + OpenStreetMap (tamamen açık kaynak)
- CI/CD: Woodpecker CI veya Forgejo Actions (self-hosted)
- Git: Codeberg/Forgejo (GitHub/GitLab alternatifi)
