# ============================================================
# Bugün Tarihte Servisi
# ============================================================
# Günün tarihine göre tarihsel olayları döndürür.
# Hicri takvim hesaplaması dahil.
# Osmanlı, İslam ve Türk tarihine odaklı kapsamlı veri seti.
# ============================================================
class TodayInHistoryService
  # Osmanlı/İslam/Türk tarihine odaklı olaylar (gün-ay bazlı)
  EVENTS = {
    # Ocak
    "01-01" => [{ year: "1299", text: "Osmanlı Beyliği'nin kuruluşu." }],
    "01-06" => [{ year: "1453", text: "Fatih Sultan Mehmed, İstanbul kuşatması için hazırlıklara başladı." }],
    "01-07" => [{ year: "1610", text: "Sultan I. Ahmed Han, Sultanahmet Camii'nin temelini attı." }],
    "01-11" => [{ year: "1055", text: "Tuğrul Bey, Bağdat'a girerek Abbasi halifesini Büveyhîlerden kurtardı." }],
    "01-14" => [{ year: "1761", text: "III. Mustafa Han döneminde Laleli Camii'nin inşaatı tamamlandı." }],
    "01-21" => [{ year: "1720", text: "Lale Devri başladı. Osmanlı'da kültürel canlanma dönemi." }],
    "01-24" => [{ year: "1517", text: "Yavuz Sultan Selim, Ridaniye Muharebesi'ni kazandı." }],

    # Şubat
    "02-03" => [{ year: "1451", text: "Fatih Sultan Mehmed tahta çıktı." }],
    "02-05" => [{ year: "1637", text: "IV. Murad Han, Bağdat seferine çıktı." }],
    "02-09" => [{ year: "1404", text: "İbn Haldun vefat etti. Tarih felsefesinin kurucusu." }],
    "02-12" => [{ year: "1258", text: "Moğollar Bağdat'ı işgal etti. Abbasi Halifeliği sona erdi." }],
    "02-16" => [{ year: "1571", text: "Sokullu Mehmed Paşa, Don-Volga kanalı projesini başlattı." }],
    "02-21" => [{ year: "1431", text: "Fatih Sultan Mehmed doğdu." }],
    "02-26" => [{ year: "1935", text: "Ayasofya, müzeye dönüştürüldü." }],

    # Mart
    "03-01" => [{ year: "1924", text: "Hilafet kaldırıldı." }],
    "03-09" => [{ year: "1611", text: "Sultanahmet Camii'nin inşaatı devam ediyor. Altı minare tartışması." }],
    "03-13" => [{ year: "1590", text: "Mimar Sinan'ın öğrencisi Davud Ağa, Yeni Cami'nin temelini attı." }],
    "03-18" => [{ year: "1915", text: "Çanakkale Deniz Zaferi." }],
    "03-22" => [{ year: "1517", text: "Yavuz Sultan Selim, Mısır'ı fethetti. Halifelik Osmanlı'ya geçti." }],
    "03-25" => [{ year: "1821", text: "Yunan isyanı başladı." }],
    "03-28" => [{ year: "1930", text: "İstanbul ve Ankara isimlerinin resmileştirilmesi." }],

    # Nisan
    "04-02" => [{ year: "1453", text: "Fatih Sultan Mehmed, ordusuyla Edirne'den İstanbul'a hareket etti." }],
    "04-03" => [{ year: "1924", text: "Topkapı Sarayı müzeye dönüştürüldü." }],
    "04-06" => [{ year: "1453", text: "Osmanlı ordusu İstanbul surları önüne ulaştı. Kuşatma başladı." }],
    "04-12" => [{ year: "1204", text: "Haçlılar İstanbul'u işgal etti. Ayasofya yağmalandı." }],
    "04-18" => [{ year: "1506", text: "Bayezid Camii'nin (İstanbul) inşaatı tamamlandı." }],
    "04-25" => [{ year: "1909", text: "Sultan II. Abdülhamid tahttan indirildi." }],
    "04-27" => [{ year: "1521", text: "Kanuni Sultan Süleyman, Belgrad seferine çıktı." }],

    # Mayıs
    "05-01" => [{ year: "1566", text: "Süleymaniye Camii'nde Kanuni'nin son Cuma namazı." }],
    "05-03" => [{ year: "1481", text: "Fatih Sultan Mehmed vefat etti." }],
    "05-06" => [{ year: "1453", text: "Fatih, Haliç'e gemileri karadan yürüterek geçirdi." }],
    "05-10" => [{ year: "1512", text: "Yavuz Sultan Selim tahta çıktı." }],
    "05-19" => [{ year: "1919", text: "Mustafa Kemal Samsun'a çıktı." }],
    "05-22" => [{ year: "1453", text: "Ay tutulması. Bizanslılar bunu kötü alâmet saydı." }],
    "05-27" => [{ year: "1453", text: "Son büyük taarruz hazırlıkları. Fatih ordusuna hitap etti." }],
    "05-29" => [{ year: "1453", text: "İstanbul'un fethi. Ayasofya camiye dönüştürüldü." }],
    "05-30" => [{ year: "1453", text: "Fatih Sultan Mehmed, Ayasofya'da ilk Cuma namazını kıldırdı." }],

    # Haziran
    "06-07" => [{ year: "1557", text: "Süleymaniye Camii'nin inşaatı tamamlandı. Mimar Sinan'ın kalfalık eseri." }],
    "06-10" => [{ year: "1190", text: "Selahaddin Eyyubi, Akka'yı kuşattı." }],
    "06-15" => [{ year: "1826", text: "Yeniçeri Ocağı kaldırıldı (Vaka-i Hayriye)." }],
    "06-20" => [{ year: "1389", text: "Kosova Muharebesi. Sultan I. Murad şehit düştü." }],
    "06-26" => [{ year: "1522", text: "Kanuni Sultan Süleyman, Rodos seferine çıktı." }],
    "06-29" => [{ year: "1444", text: "Varna Muharebesi öncesi Osmanlı-Macar barışı." }],

    # Temmuz
    "07-04" => [{ year: "1187", text: "Hittin Muharebesi. Selahaddin Eyyubi Haçlıları büyük yenilgiye uğrattı." }],
    "07-17" => [{ year: "1588", text: "Mimar Sinan vefat etti. Süleymaniye yakınlarına defnedildi." }],
    "07-20" => [{ year: "2020", text: "Ayasofya yeniden camiye dönüştürüldü. 86 yıl sonra ilk namaz." }],
    "07-24" => [{ year: "1923", text: "Lozan Antlaşması imzalandı." }],
    "07-25" => [{ year: "1537", text: "Kanuni Sultan Süleyman, Korfu seferine çıktı." }],

    # Ağustos
    "08-09" => [{ year: "1514", text: "Çaldıran Muharebesi. Yavuz Sultan Selim, Safevîleri yendi." }],
    "08-16" => [{ year: "1473", text: "Otlukbeli Muharebesi. Fatih, Uzun Hasan'ı yendi." }],
    "08-23" => [{ year: "1514", text: "Yavuz Sultan Selim Tebriz'e girdi." }],
    "08-26" => [{ year: "1071", text: "Malazgirt Zaferi. Anadolu'nun kapıları Türklere açıldı." }],
    "08-29" => [{ year: "1526", text: "Mohaç Muharebesi. Kanuni Sultan Süleyman Macaristan'ı fethetti." }],
    "08-30" => [{ year: "1922", text: "Büyük Taarruz başladı." }],

    # Eylül
    "09-01" => [{ year: "1922", text: "Dumlupınar Zaferi." }],
    "09-07" => [{ year: "1566", text: "Kanuni Sultan Süleyman, Zigetvar kuşatmasında vefat etti." }],
    "09-09" => [{ year: "1922", text: "İzmir'in kurtuluşu." }],
    "09-12" => [{ year: "1683", text: "Viyana Kuşatması başarısızlıkla sonuçlandı." }],
    "09-20" => [{ year: "1187", text: "Selahaddin Eyyubi, Kudüs'ü kuşatmaya başladı." }],
    "09-26" => [{ year: "1087", text: "Büyük Selçuklu Sultanı Melikşah, İsfahan'da rasathane kurdu." }],

    # Ekim
    "10-02" => [{ year: "1187", text: "Selahaddin Eyyubi Kudüs'ü fethetti." }],
    "10-07" => [{ year: "1571", text: "İnebahtı Deniz Muharebesi." }],
    "10-12" => [{ year: "1459", text: "Fatih Sultan Mehmed, Sırbistan'ı tamamen fethetti." }],
    "10-20" => [{ year: "1520", text: "Kanuni Sultan Süleyman tahta çıktı." }],
    "10-29" => [{ year: "1923", text: "Türkiye Cumhuriyeti ilan edildi." }],

    # Kasım
    "11-03" => [{ year: "1839", text: "Tanzimat Fermanı ilan edildi." }],
    "11-10" => [{ year: "1938", text: "Mustafa Kemal Atatürk vefat etti." }],
    "11-15" => [{ year: "1574", text: "Selimiye Camii'nin inşaatı tamamlandı. Mimar Sinan'ın ustalık eseri." }],
    "11-19" => [{ year: "1922", text: "Son Osmanlı padişahı VI. Mehmed İstanbul'dan ayrıldı." }],
    "11-25" => [{ year: "1922", text: "Saltanat kaldırıldı." }],

    # Aralık
    "12-01" => [{ year: "1299", text: "Osman Gazi, Karacahisar'ı fethetti." }],
    "12-05" => [{ year: "1934", text: "Türk kadınlarına seçme ve seçilme hakkı verildi." }],
    "12-11" => [{ year: "1282", text: "Osman Gazi, Osmanlı Beyliği'ni ilan etti (bazı kaynaklara göre)." }],
    "12-17" => [{ year: "1273", text: "Mevlana Celaleddin Rumi vefat etti (Şeb-i Arus)." }],
    "12-19" => [{ year: "1187", text: "Selahaddin Eyyubi, Kudüs'ü Haçlılardan geri aldı." }],
    "12-21" => [{ year: "1475", text: "Fatih Sultan Mehmed, Kırım'ı Osmanlı topraklarına kattı." }],
    "12-25" => [{ year: "1612", text: "Sultanahmet Camii'nin inşaatı tamamlandı." }],
  }

  # Bugünün olaylarını getir
  def self.today_events
    key = Date.today.strftime("%m-%d")
    events = EVENTS[key]

    # Eğer bugün için özel olay yoksa, yakın tarihleri veya genel bilgileri göster
    if events.blank?
      events = fallback_events
    end

    events
  end

  # Belirli bir tarih için olayları getir
  def self.events_for(date)
    key = date.strftime("%m-%d")
    EVENTS[key] || []
  end

  # Hicri tarih hesaplama (yaklaşık — Kuwaiti algoritması)
  def self.hijri_date
    today = Date.today
    jd = today.jd
    l = jd - 1948440 + 10632
    n = ((l - 1) / 10631.0).floor
    l = l - 10631 * n + 354
    j = ((10985 - l) / 5316.0).floor * ((50 * l) / 17719.0).floor + (l / 5670.0).floor * ((43 * l) / 15238.0).floor
    l = l - ((30 - j) / 15.0).floor * ((17719 * j) / 50.0).floor - (j / 16.0).floor * ((15238 * j) / 43.0).floor + 29
    m = ((24 * l) / 709.0).floor
    d = l - (709 * m / 24.0).floor
    y = 30 * n + j - 30

    hijri_months = ["Muharrem", "Safer", "Rebiülevvel", "Rebiülahir", "Cemaziyelevvel", "Cemaziyelahir", "Recep", "Şaban", "Ramazan", "Şevval", "Zilkade", "Zilhicce"]
    month_name = hijri_months[m.to_i - 1] || "?"

    "#{d.to_i} #{month_name} #{y.to_i}"
  end

  # Miladi tarih (Türkçe)
  def self.miladi_date
    months = ["Ocak", "Şubat", "Mart", "Nisan", "Mayıs", "Haziran", "Temmuz", "Ağustos", "Eylül", "Ekim", "Kasım", "Aralık"]
    today = Date.today
    "#{today.day} #{months[today.month - 1]} #{today.year}"
  end

  private

  # Bugün için olay yoksa gösterilecek genel bilgiler
  def self.fallback_events
    all_events = EVENTS.values.flatten
    # Rastgele 3 olay seç (günlük seed ile tutarlı)
    seed = Date.today.yday
    all_events.shuffle(random: Random.new(seed)).first(3)
  end
end
