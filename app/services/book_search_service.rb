# ============================================================
# Kitap Arama Servisi
# ============================================================
# Katmanlı arama: Google Books → Open Library → Elle ekleme
# Veri bir kez çekilir, DB'ye kaydedilir.
# ============================================================
class BookSearchService
  GOOGLE_BOOKS_URL = "https://www.googleapis.com/books/v1/volumes"
  OPEN_LIBRARY_URL = "https://openlibrary.org/search.json"

  # Ana arama metodu — önce Google, sonra Open Library
  def self.search(query)
    results = search_google_books(query)
    results = search_open_library(query) if results.empty?
    results
  end

  # ISBN ile arama
  def self.find_by_isbn(isbn)
    result = search_google_books("isbn:#{isbn}")
    result = search_open_library(isbn) if result.empty?
    result.first
  end

  private

  # Google Books API araması
  def self.search_google_books(query)
    return [] unless ENV["GOOGLE_API_KEY"].present?

    response = HTTParty.get(GOOGLE_BOOKS_URL, query: {
      q: query,
      key: ENV["GOOGLE_API_KEY"],
      maxResults: 5,
      langRestrict: "tr",
      printType: "books"
    }, timeout: 5)

    return [] unless response.success? && response["items"].present?

    response["items"].map do |item|
      info = item["volumeInfo"]
      {
        source: "google_books",
        external_id: item["id"],
        title: info["title"],
        author: info["authors"]&.first || "Bilinmiyor",
        publisher: info["publisher"],
        year: info["publishedDate"]&.slice(0, 4),
        description: info["description"]&.truncate(200),
        cover_url: info["imageLinks"]&.dig("thumbnail")&.gsub("http:", "https:"),
        isbn: info["industryIdentifiers"]&.find { |i| i["type"] == "ISBN_13" }&.dig("identifier"),
        page_count: info["pageCount"]
      }
    end
  rescue => e
    Rails.logger.error("Google Books API error: #{e.message}")
    []
  end

  # Open Library API araması (yedek)
  def self.search_open_library(query)
    response = HTTParty.get(OPEN_LIBRARY_URL, query: {
      q: query,
      limit: 5
    }, timeout: 5)

    return [] unless response.success? && response["docs"].present?

    response["docs"].first(5).map do |doc|
      isbn = doc["isbn"]&.first
      {
        source: "open_library",
        external_id: doc["key"],
        title: doc["title"],
        author: doc["author_name"]&.first || "Bilinmiyor",
        publisher: doc["publisher"]&.first,
        year: doc["first_publish_year"]&.to_s,
        description: nil,
        cover_url: isbn ? "https://covers.openlibrary.org/b/isbn/#{isbn}-M.jpg" : nil,
        isbn: isbn,
        page_count: doc["number_of_pages_median"]
      }
    end
  rescue => e
    Rails.logger.error("Open Library API error: #{e.message}")
    []
  end
end
