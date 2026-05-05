
# ============================================================
# Medya Arama Servisi
# ============================================================
# Katmanlı: YouTube → Internet Archive → PeerTube → Manuel link
# YouTube nocookie embed, IA embed, PeerTube embed destekli.
# ============================================================
class MediaSearchService
  YOUTUBE_SEARCH_URL = "https://www.googleapis.com/youtube/v3/search"
  YOUTUBE_VIDEO_URL = "https://www.googleapis.com/youtube/v3/videos"
  ARCHIVE_SEARCH_URL = "https://archive.org/advancedsearch.php"

  # Ana arama — önce YouTube, sonra Internet Archive
  def self.search(query)
    results = search_youtube(query)
    results += search_internet_archive(query) if results.size < 3
    results
  end

  # YouTube embed URL oluştur (nocookie)
  def self.youtube_embed_url(video_id)
    "https://www.youtube-nocookie.com/embed/#{video_id}"
  end

  # Internet Archive embed URL
  def self.archive_embed_url(identifier)
    "https://archive.org/embed/#{identifier}"
  end

  # PeerTube embed URL
  def self.peertube_embed_url(instance_url, video_id)
    "#{instance_url}/videos/embed/#{video_id}"
  end

  # Embed URL'den kaynak türünü belirle
  def self.detect_source(url)
    case url
    when /youtube|youtu\.be/
      { source: "youtube", embed_url: url.gsub("youtube.com", "youtube-nocookie.com") }
    when /archive\.org/
      { source: "internet_archive", embed_url: url }
    when /peertube|tube\./
      { source: "peertube", embed_url: url }
    else
      { source: "other", embed_url: nil }
    end
  end

  private

  # YouTube Data API v3 araması
  def self.search_youtube(query)
    return [] unless ENV["GOOGLE_API_KEY"].present?

    response = HTTParty.get(YOUTUBE_SEARCH_URL, query: {
      part: "snippet",
      q: "#{query} belgesel türkçe",
      key: ENV["GOOGLE_API_KEY"],
      maxResults: 5,
      type: "video",
      relevanceLanguage: "tr",
      safeSearch: "strict",
      videoDuration: "long"
    }, timeout: 5)

    return [] unless response.success? && response["items"].present?

    response["items"].map do |item|
      {
        source: "youtube",
        external_id: item["id"]["videoId"],
        title: item["snippet"]["title"],
        channel: item["snippet"]["channelTitle"],
        description: item["snippet"]["description"]&.truncate(150),
        thumbnail: item["snippet"]["thumbnails"]["medium"]["url"],
        embed_url: youtube_embed_url(item["id"]["videoId"]),
        published_at: item["snippet"]["publishedAt"]
      }
    end
  rescue => e
    Rails.logger.error("YouTube API error: #{e.message}")
    []
  end

  # Internet Archive araması
  def self.search_internet_archive(query)
    response = HTTParty.get(ARCHIVE_SEARCH_URL, query: {
      q: "#{query} AND mediatype:movies AND language:Turkish",
      fl: ["identifier", "title", "creator", "description", "year"],
      rows: 5,
      output: "json"
    }, timeout: 5)

    return [] unless response.success?

    docs = response.dig("response", "docs") || []
    docs.map do |doc|
      {
        source: "internet_archive",
        external_id: doc["identifier"],
        title: doc["title"],
        channel: doc["creator"]&.first || "Internet Archive",
        description: doc["description"]&.truncate(150),
        thumbnail: "https://archive.org/services/img/#{doc['identifier']}",
        embed_url: archive_embed_url(doc["identifier"]),
        published_at: doc["year"]
      }
    end
  rescue => e
    Rails.logger.error("Internet Archive API error: #{e.message}")
    []
  end
end
