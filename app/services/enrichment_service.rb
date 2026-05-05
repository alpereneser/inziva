# ============================================================
# Mekan Zenginleştirme Servisi
# ============================================================
# Wikipedia, Wikidata, YouTube ve Google Books'tan
# otomatik olarak mekan bilgilerini zenginleştirir.
# ============================================================
class EnrichmentService
  WIKIPEDIA_API = "https://tr.wikipedia.org/w/api.php"
  WIKIDATA_SPARQL = "https://query.wikidata.org/sparql"
  YOUTUBE_API = "https://www.googleapis.com/youtube/v3/search"
  COMMONS_API = "https://commons.wikimedia.org/w/api.php"

  # Ana zenginleştirme metodu — mekan adıyla tüm kaynakları tarar
  def self.enrich(place)
    results = {}

    # Wikipedia'dan tarihçe
    wiki = fetch_wikipedia(place.name)
    if wiki.present?
      results[:long_description] = wiki[:extract]
      results[:wikipedia_url] = wiki[:url]
    end

    # YouTube'dan belgeseller
    videos = fetch_youtube("#{place.name} belgesel tarih")
    results[:videos] = videos if videos.any?

    # Google Books'tan kitaplar
    books = BookSearchService.search(place.name)
    results[:books] = books if books.any?

    # Wikimedia Commons'tan görseller
    images = fetch_commons_images(place.name)
    results[:images] = images if images.any?

    results
  end

  # Wikipedia Türkçe API — mekan hakkında özet ve tam metin
  def self.fetch_wikipedia(query)
    # Önce arama yap
    search_response = HTTParty.get(WIKIPEDIA_API, query: {
      action: "query", list: "search", srsearch: query,
      srlimit: 1, format: "json"
    })

    return nil unless search_response.success?
    results = search_response.parsed_response.dig("query", "search")
    return nil if results.blank?

    page_title = results.first["title"]

    # Tam metni çek
    extract_response = HTTParty.get(WIKIPEDIA_API, query: {
      action: "query", titles: page_title, prop: "extracts",
      exintro: false, explaintext: true, format: "json"
    })

    return nil unless extract_response.success?
    pages = extract_response.parsed_response.dig("query", "pages")
    return nil if pages.blank?

    page = pages.values.first
    extract = page["extract"]
    return nil if extract.blank?

    {
      title: page_title,
      extract: extract.truncate(3000),
      url: "https://tr.wikipedia.org/wiki/#{page_title.gsub(' ', '_')}"
    }
  rescue => e
    Rails.logger.error("Wikipedia API error: #{e.message}")
    nil
  end

  # YouTube Data API — belgesel arama
  def self.fetch_youtube(query)
    return [] unless ENV["GOOGLE_API_KEY"].present?

    response = HTTParty.get(YOUTUBE_API, query: {
      part: "snippet", q: query, type: "video",
      maxResults: 5, relevanceLanguage: "tr",
      videoDuration: "long", key: ENV["GOOGLE_API_KEY"]
    })

    return [] unless response.success?

    items = response.parsed_response["items"] || []
    items.map do |item|
      {
        title: item.dig("snippet", "title"),
        video_id: item.dig("id", "videoId"),
        channel: item.dig("snippet", "channelTitle"),
        thumbnail: item.dig("snippet", "thumbnails", "medium", "url"),
        url: "https://youtu.be/#{item.dig('id', 'videoId')}"
      }
    end
  rescue => e
    Rails.logger.error("YouTube API error: #{e.message}")
    []
  end

  # Wikimedia Commons — ücretsiz görseller
  def self.fetch_commons_images(query)
    response = HTTParty.get(COMMONS_API, query: {
      action: "query", generator: "search", gsrsearch: "#{query} Turkey",
      gsrnamespace: 6, gsrlimit: 10, prop: "imageinfo",
      iiprop: "url|size|mime", iiurlwidth: 1200, format: "json"
    })

    return [] unless response.success?

    pages = response.parsed_response.dig("query", "pages")
    return [] if pages.blank?

    pages.values.select { |p|
      info = p.dig("imageinfo", 0)
      info && info["mime"]&.start_with?("image/") && info["width"].to_i > 600
    }.map { |p|
      info = p.dig("imageinfo", 0)
      { url: info["thumburl"] || info["url"], width: info["width"], title: p["title"] }
    }.first(8)
  rescue => e
    Rails.logger.error("Commons API error: #{e.message}")
    []
  end

  # Toplu zenginleştirme — tüm mekanları zenginleştir
  def self.enrich_all
    Place.approved.find_each do |place|
      next if place.long_description.present? && place.long_description.length > 500

      result = enrich(place)
      if result[:long_description].present?
        place.update_columns(long_description: result[:long_description])
        Rails.logger.info("Enriched: #{place.name}")
      end

      # Rate limiting — API'leri yormamak için
      sleep(2)
    end
  end
end
