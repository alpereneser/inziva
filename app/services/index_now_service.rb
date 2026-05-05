# ============================================================
# IndexNow Servisi
# ============================================================
# Yeni içerik eklendiğinde Bing/Yandex'e anında bildirim.
# ============================================================
class IndexNowService
  INDEXNOW_URL = "https://api.indexnow.org/indexnow"
  KEY = "inziva-indexnow-key"

  def self.notify(urls)
    return unless Rails.env.production?

    HTTParty.post(INDEXNOW_URL, {
      headers: { "Content-Type" => "application/json" },
      body: {
        host: "inziva.net",
        key: KEY,
        urlList: Array(urls)
      }.to_json
    })
  rescue => e
    Rails.logger.error("IndexNow error: #{e.message}")
  end

  # Mekan onaylandığında çağır
  def self.notify_place(place)
    notify(["https://inziva.net/places/#{place.slug}"])
  end
end
