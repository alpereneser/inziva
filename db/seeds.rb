# ============================================================
# İnziva.net — Seed Data
# ============================================================
# Gerçek İstanbul mekanları, kitaplar, yazarlar ve medya.
# ============================================================

puts "Seeding başlıyor..."

# Kategoriler
categories = {
  mosque: Category.create!(name: "Cami", slug: "camiler", icon: "mosque", color: "#1B3A5C", position: 1),
  historic: Category.create!(name: "Tarihi Yapı", slug: "tarihi", icon: "bank", color: "#8B4513", position: 2),
  library: Category.create!(name: "Kütüphane", slug: "kutuphane", icon: "books", color: "#1B3A5C", position: 3),
  nature: Category.create!(name: "Tabiat", slug: "tabiat", icon: "tree", color: "#4A7C3F", position: 4),
  cafe: Category.create!(name: "Nezih Mekan", slug: "kafe", icon: "coffee", color: "#6B4226", position: 5),
  museum: Category.create!(name: "Müze", slug: "muze", icon: "graduation-cap", color: "#3D3D3D", position: 6),
  fountain: Category.create!(name: "Çeşme", slug: "cesmeler", icon: "drop", color: "#2A5580", position: 7)
}

puts "  ✓ #{Category.count} kategori"

# Yazarlar
authors = {
  sinan: Author.create!(name: "Mimar Sinan", slug: "mimar-sinan", bio: "Osmanlı İmparatorluğu'nun baş mimarı. 365'ten fazla eser tasarlamıştır.", birth_year: "1489-1588", expertise: "Mimari"),
  cansever: Author.create!(name: "Turgut Cansever", slug: "turgut-cansever", bio: "Üç kez Ağa Han Mimarlık Ödülü alan tek mimar.", birth_year: "1921-2009", expertise: "Mimari"),
  cantay: Author.create!(name: "Prof. Dr. Gönül Cantay", slug: "gonul-cantay", bio: "Osmanlı külliye geleneği üzerine çalışmalar.", birth_year: "1940-", expertise: "Sanat Tarihi"),
  ayverdi: Author.create!(name: "Ekrem Hakkı Ayverdi", slug: "ekrem-hakki-ayverdi", bio: "Osmanlı mimari eserlerinin tespiti ve belgelenmesi konusunda öncü.", birth_year: "1899-1984", expertise: "Mimari Tarih"),
  pamuk: Author.create!(name: "Orhan Pamuk", slug: "orhan-pamuk", bio: "Nobel ödüllü Türk romancı. İstanbul'un hafızasını eserlerine taşımıştır.", birth_year: "1952-", expertise: "Edebiyat"),
  inalcik: Author.create!(name: "Prof. Dr. Halil İnalcık", slug: "halil-inalcik", bio: "Osmanlı tarihinin dünyaca ünlü otoritesi.", birth_year: "1916-2016", expertise: "Tarih")
}

puts "  ✓ #{Author.count} yazar"

# Kitaplar
books = {
  sinan_sirlari: Book.create!(title: "Sinan'ın Sırları", slug: "sinanin-sirlari", publisher: "Timaş Yayınları", year: "2005", summary: "Mimar Sinan'ın eserlerinin arkasındaki felsefeyi ve teknik dehasını inceleyen kapsamlı çalışma.", author: authors[:cansever]),
  osmanli_kulliye: Book.create!(title: "Osmanlı Mimarisinde Külliye", slug: "osmanli-kulliye", publisher: "Atatürk Kültür Merkezi", year: "2002", summary: "Osmanlı külliye geleneğinin mimari ve sosyal boyutlarını inceleyen akademik çalışma.", author: authors[:cantay]),
  istanbul_camileri: Book.create!(title: "İstanbul Camileri", slug: "istanbul-camileri", publisher: "İstanbul Fetih Cemiyeti", year: "1953", summary: "İstanbul'daki Osmanlı dönemi camilerinin kapsamlı mimari analizi.", author: authors[:ayverdi]),
  istanbul_hatiralar: Book.create!(title: "İstanbul — Hatıralar ve Şehir", slug: "istanbul-hatiralar", publisher: "YKY", year: "2003", summary: "Nobel ödüllü yazarın İstanbul'a dair kişisel anıları ve şehrin ruhunu anlatan eseri.", author: authors[:pamuk]),
  osmanli_devleti: Book.create!(title: "Osmanlı İmparatorluğu Klasik Çağ", slug: "osmanli-klasik-cag", publisher: "YKY", year: "1973", summary: "Osmanlı İmparatorluğu'nun kuruluşundan 17. yüzyıla kadar olan dönemini inceler.", author: authors[:inalcik]),
  mimar_sinan_eserleri: Book.create!(title: "Mimar Sinan: Eserleri ve Felsefesi", slug: "mimar-sinan-eserleri", publisher: "İBB Kültür A.Ş.", year: "2010", summary: "Sinan'ın tüm eserlerinin kataloglanması ve mimari felsefesinin analizi.", author: authors[:cansever])
}

puts "  ✓ #{Book.count} kitap"

# Mekanlar
places = []

places << Place.create!(
  name: "Süleymaniye Camii", slug: "suleymaniye-camii",
  description: "Mimar Sinan'ın ustalık eseri olarak kabul edilen bu yapı, Osmanlı mimarisinin zirvesini temsil eder.",
  long_description: "Süleymaniye Camii, İstanbul'un Fatih ilçesinde, Haliç'e hâkim bir tepede yer alan ve Kanuni Sultan Süleyman adına Mimar Sinan tarafından inşa edilen külliyenin merkezindeki camidir.\n\nCami, 1550-1557 yılları arasında yapılmıştır. Mimar Sinan bu eseri 'kalfalık eserim' olarak nitelendirmiştir.\n\nYapının kubbesi 53 metre yüksekliğinde ve 26,5 metre çapındadır. Dört minaresi bulunmaktadır.",
  latitude: 41.0162, longitude: 28.9640, year: "1557", district: "Fatih, İstanbul", city: "İstanbul",
  architect: "Mimar Sinan", era: "Osmanlı Klasik Dönemi",
  image_url: "https://images.unsplash.com/photo-1541432901042-2d8bd64b4a9b?w=800&h=500&fit=crop",
  status: 1, visit_info: "Her gün ziyarete açık. Namaz vakitlerinde turist girişi kısıtlanabilir.", category: categories[:mosque]
)

places << Place.create!(
  name: "Ayasofya Camii", slug: "ayasofya-camii",
  description: "Yaklaşık 1500 yıllık tarihiyle dünya mimarlık tarihinin en önemli yapılarından.",
  long_description: "Ayasofya, 537 yılında Bizans İmparatoru I. Justinianus tarafından yaptırılmış, yaklaşık 1000 yıl boyunca dünyanın en büyük katedrali olmuştur.\n\n1453'te İstanbul'un fethiyle camiye dönüştürülmüş, 1934'te müze, 2020'de tekrar cami olarak ibadete açılmıştır.",
  latitude: 41.0086, longitude: 28.9802, year: "537", district: "Fatih, İstanbul", city: "İstanbul",
  architect: "İsidoros ve Anthemios", era: "Bizans Dönemi",
  image_url: "https://images.unsplash.com/photo-1545459720-aac8509eb02c?w=800&h=500&fit=crop",
  status: 1, visit_info: "Her gün ziyarete açık. Namaz vakitlerinde turist bölümü ayrılmıştır.", category: categories[:mosque]
)

places << Place.create!(
  name: "Topkapı Sarayı", slug: "topkapi-sarayi",
  description: "Osmanlı İmparatorluğu'nun 400 yıl boyunca yönetim merkezi.",
  long_description: "Topkapı Sarayı, 1478'de Fatih Sultan Mehmed tarafından yaptırılmış ve yaklaşık 400 yıl Osmanlı İmparatorluğu'nun idari merkezi olarak kullanılmıştır.\n\nSaray, dört avlu etrafında düzenlenmiş çok sayıda yapıdan oluşur. Harem, Hazine, Kutsal Emanetler bölümleri en önemli kısımlarıdır.",
  latitude: 41.0115, longitude: 28.9833, year: "1478", district: "Fatih, İstanbul", city: "İstanbul",
  architect: "Bilinmiyor", era: "Osmanlı Erken Dönemi",
  image_url: "https://images.unsplash.com/photo-1570939274717-7eda259b50ed?w=800&h=500&fit=crop",
  status: 1, visit_info: "Salı hariç her gün 09:00-18:00. Giriş ücretlidir.", category: categories[:historic]
)

places << Place.create!(
  name: "Süleymaniye Kütüphanesi", slug: "suleymaniye-kutuphanesi",
  description: "60.000'den fazla el yazması eser barındıran tarihi kütüphane.",
  long_description: "Süleymaniye Kütüphanesi, 1918 yılında kurulmuş olup Türkiye'nin en zengin yazma eser koleksiyonlarından birine sahiptir.\n\nKütüphane, Süleymaniye Külliyesi bünyesindeki medrese binalarında hizmet vermektedir.",
  latitude: 41.0158, longitude: 28.9635, year: "1918", district: "Fatih, İstanbul", city: "İstanbul",
  image_url: "https://images.unsplash.com/photo-1507842217343-583bb7270b66?w=800&h=500&fit=crop",
  status: 1, visit_info: "Hafta içi 08:30-17:00. Araştırmacılara açık.", category: categories[:library]
)

places << Place.create!(
  name: "Gülhane Parkı", slug: "gulhane-parki",
  description: "İstanbul'un en eski ve en güzel parklarından biri. Ailece vakit geçirmek için ideal.",
  long_description: "Gülhane Parkı, Topkapı Sarayı'nın dış bahçesi olarak düzenlenmiş, İstanbul'un en eski parklarından biridir.\n\nPark, Haliç ve Boğaz manzarası sunar. İçinde İstanbul Arkeoloji Müzesi ve Bilim Tarihi Müzesi bulunur.",
  latitude: 41.0128, longitude: 28.9815, year: "", district: "Fatih, İstanbul", city: "İstanbul",
  image_url: "https://images.unsplash.com/photo-1585320806297-9794b3e4eeae?w=800&h=500&fit=crop",
  status: 1, visit_info: "Her gün 06:00-22:00. Giriş ücretsiz.", category: categories[:nature]
)

places << Place.create!(
  name: "İstanbul Arkeoloji Müzesi", slug: "istanbul-arkeoloji-muzesi",
  description: "Bir milyondan fazla esere ev sahipliği yapan Türkiye'nin ilk müzesi.",
  long_description: "İstanbul Arkeoloji Müzeleri, 1891 yılında Osman Hamdi Bey tarafından kurulmuştur.\n\nÜç ana bölümden oluşur: Arkeoloji Müzesi, Eski Şark Eserleri Müzesi ve Çinili Köşk Müzesi.",
  latitude: 41.0117, longitude: 28.9814, year: "1891", district: "Fatih, İstanbul", city: "İstanbul",
  architect: "Alexandre Vallaury", era: "Osmanlı Geç Dönemi",
  image_url: "https://images.unsplash.com/photo-1564399579883-451a5d44ec08?w=800&h=500&fit=crop",
  status: 1, visit_info: "Pazartesi hariç her gün 09:00-19:00.", category: categories[:museum]
)

places << Place.create!(
  name: "Beyazıt Devlet Kütüphanesi", slug: "beyazit-devlet-kutuphanesi",
  description: "Türkiye'nin en eski ve en büyük kütüphanelerinden. Sessiz çalışma ortamı.",
  long_description: "1884 yılında kurulan Beyazıt Devlet Kütüphanesi, Türkiye'nin en eski halk kütüphanesidir.\n\n2016 yılında kapsamlı bir restorasyon geçirmiş ve modern bir okuma deneyimi sunmaya başlamıştır.",
  latitude: 41.0103, longitude: 28.9665, year: "1884", district: "Fatih, İstanbul", city: "İstanbul",
  image_url: "https://images.unsplash.com/photo-1521587760476-6c12a4b040da?w=800&h=500&fit=crop",
  status: 1, visit_info: "Hafta içi 08:30-22:00, hafta sonu 09:00-17:00.", category: categories[:library]
)

places << Place.create!(
  name: "III. Ahmed Çeşmesi", slug: "uc-ahmed-cesmesi",
  description: "Lale Devri'nin en güzel mimari eserlerinden biri.",
  long_description: "1728 yılında Sultan III. Ahmed tarafından Topkapı Sarayı'nın Bab-ı Hümayun kapısı önüne yaptırılmıştır.\n\nOsmanlı rokoko üslubunun en güzel örneklerinden biridir.",
  latitude: 41.0083, longitude: 28.9818, year: "1728", district: "Fatih, İstanbul", city: "İstanbul",
  image_url: "https://images.unsplash.com/photo-1590076215667-875c2d76b544?w=800&h=500&fit=crop",
  status: 1, visit_info: "Açık alanda, her zaman görülebilir.", category: categories[:fountain]
)

places << Place.create!(
  name: "Emirgan Korusu", slug: "emirgan-korusu",
  description: "Boğaz manzaralı, geniş yeşil alanları ve tarihi köşkleriyle huzur veren park.",
  long_description: "Emirgan Korusu, İstanbul Boğazı'nın Avrupa yakasında, Sarıyer ilçesinde yer alan tarihi bir parktır.\n\nİçinde Sarı, Pembe ve Beyaz Köşk olmak üzere üç tarihi köşk bulunur. Her yıl Nisan ayında Lale Festivali düzenlenir.",
  latitude: 41.1072, longitude: 29.0545, year: "", district: "Sarıyer, İstanbul", city: "İstanbul",
  image_url: "https://images.unsplash.com/photo-1500382017468-9049fed747ef?w=800&h=500&fit=crop",
  status: 1, visit_info: "Her gün 07:00-22:00. Giriş ücretsiz.", category: categories[:nature]
)

places << Place.create!(
  name: "Çamlıca Camii", slug: "camlica-camii",
  description: "Türkiye'nin en büyük camii. Şehrin panoramik manzarasını sunar.",
  long_description: "Çamlıca Camii, İstanbul'un Üsküdar ilçesinde Çamlıca Tepesi'nde yer alan ve 2019 yılında ibadete açılan Türkiye'nin en büyük camiidir.\n\n63.000 kişi kapasiteli cami, 6 minareli ve Selçuklu-Osmanlı mimarisi sentezi bir tasarıma sahiptir.",
  latitude: 41.0275, longitude: 29.0712, year: "2019", district: "Üsküdar, İstanbul", city: "İstanbul",
  image_url: "https://images.unsplash.com/photo-1584551246679-0daf3d275d0f?w=800&h=500&fit=crop",
  status: 1, visit_info: "Her gün ziyarete açık. Manzara terası ücretsiz.", category: categories[:mosque]
)

puts "  ✓ #{Place.count} mekan"

# Mekan-Kitap ilişkileri
PlaceBook.create!(place: places[0], book: books[:sinan_sirlari])
PlaceBook.create!(place: places[0], book: books[:osmanli_kulliye])
PlaceBook.create!(place: places[0], book: books[:mimar_sinan_eserleri])
PlaceBook.create!(place: places[2], book: books[:osmanli_devleti])
PlaceBook.create!(place: places[1], book: books[:istanbul_camileri])
PlaceBook.create!(place: places[3], book: books[:osmanli_kulliye])
PlaceBook.create!(place: places[6], book: books[:istanbul_hatiralar])

puts "  ✓ #{PlaceBook.count} mekan-kitap ilişkisi"

# Medya
Medium.create!(title: "Mimar Sinan Belgeseli", source: "TRT Arşiv", duration: "45 dk", media_type: "belgesel", place: places[0])
Medium.create!(title: "Süleymaniye'nin Sırları", source: "TRT 2", duration: "28 dk", media_type: "belgesel", place: places[0])
Medium.create!(title: "Ayasofya: 1500 Yıllık Hikaye", source: "TRT Belgesel", duration: "52 dk", media_type: "belgesel", place: places[1])
Medium.create!(title: "Topkapı Sarayı'nın Gizli Odaları", source: "National Geographic", duration: "44 dk", media_type: "belgesel", place: places[2])
Medium.create!(title: "İstanbul'un Parkları", source: "TRT 2", duration: "30 dk", media_type: "belgesel", place: places[4])

puts "  ✓ #{Medium.count} medya"
puts "Seeding tamamlandı!"
