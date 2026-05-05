# İnziva.net — Veri Zenginleştirme Stratejisi

## Kaynak Haritası

| Kaynak | Veri Türü | API | Lisans |
|--------|-----------|-----|--------|
| Wikipedia API | Mekan açıklamaları, tarihçe | `https://tr.wikipedia.org/w/api.php` | CC BY-SA |
| Wikidata | Koordinat, yapım yılı, mimar, UNESCO | SPARQL `https://query.wikidata.org` | CC0 |
| OpenStreetMap | Koordinat, adres, kategori | Overpass API | ODbL |
| Google Books API | Kitap başlığı, yazar, kapak | REST (API key mevcut) | Kullanım serbest |
| YouTube Data API | Belgesel başlığı, thumbnail, süre | REST (API key mevcut) | Kullanım serbest |
| Internet Archive | Eski kitaplar, belgeseller | REST `https://archive.org` | Çeşitli (CC) |
| Wikimedia Commons | Mekan görselleri | REST API | CC BY-SA / Public Domain |

## Otomatik Zenginleştirme Akışı

Bir mekan eklendiğinde arka planda çalışan servis:

```
1. Mekan adı → Wikipedia Türkçe API → Tarihçe metni
2. Mekan adı → Wikidata SPARQL → Yapım yılı, mimar, koordinat, UNESCO
3. Mekan adı → Google Books API → İlgili kitaplar (max 5)
4. Mekan adı + "belgesel" → YouTube Data API → İlgili videolar (max 5)
5. Mekan adı → Wikimedia Commons → Ücretsiz görseller (max 10)
```

## Toplu Mekan Ekleme

### İstanbul Öncelikli Liste
- Camiler: Süleymaniye, Sultanahmet, Fatih, Eyüp Sultan, Şehzadebaşı
- Saraylar: Topkapı, Dolmabahçe, Beylerbeyi, Çırağan
- Kütüphaneler: Süleymaniye, Beyazıt, Millet, Köprülü
- Müzeler: Arkeoloji, İslam Eserleri, Türk-İslam Eserleri
- Tabiat: Emirgan, Gülhane, Belgrad Ormanı, Polonezköy
- Çeşmeler: III. Ahmed, Tophane, Bereketzade

### Diğer Şehirler
- Bursa: Ulu Cami, Yeşil Cami, Muradiye Külliyesi
- Edirne: Selimiye Camii, Eski Cami, Üç Şerefeli
- Konya: Mevlana Müzesi, Alaeddin Camii, İnce Minareli Medrese

## Lisans ve Atıf Kuralları

- Wikipedia/Wikidata içeriği kullanıldığında kaynak belirtilmeli
- Wikimedia görselleri CC BY-SA ile kullanılabilir (atıf zorunlu)
- Google Books/YouTube verileri sadece referans olarak (tam metin kopyalanmaz)
- Tüm içerikler küratör onayından geçmeli
