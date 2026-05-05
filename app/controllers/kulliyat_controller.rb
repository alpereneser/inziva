# ============================================================
# Külliyat Controller
# ============================================================
# Mekanların ardındaki bilgi dünyası: kitaplar, yazarlar,
# belgeseller ve tarihî kaynaklar. Kategori bazlı istatistikler
# gerçek veritabanı ilişkilerinden hesaplanır.
# ============================================================
class KulliyatController < ApplicationController
  def index
    @books = Book.includes(:author, :places).order(:title)
    @authors = Author.order(:name)
    @media = Medium.includes(:place).order(:title)
    @places = Place.approved.includes(:category).order(params[:sort] == "year" ? :year : :name)

    # Kategori bazlı gerçek istatistikler
    @topics = build_topics

    # Filtre: topic parametresi varsa sadece o kategorinin verilerini göster
    if params[:topic].present?
      slug_map = Category.pluck(:name, :slug).to_h { |name, slug| [name.parameterize, slug] }
      category_slug = slug_map[params[:topic]]
      @filtered_category = Category.find_by(slug: category_slug) if category_slug

      if @filtered_category
        filtered_place_ids = @filtered_category.places.approved.pluck(:id)
        book_ids = PlaceBook.where(place_id: filtered_place_ids).pluck(:book_id).uniq
        @books = Book.includes(:author, :places).where(id: book_ids).order(:title).to_a
        @media = Medium.includes(:place).where(place_id: filtered_place_ids).order(:title).to_a
        @places = Place.approved.includes(:category).where(id: filtered_place_ids).order(:name).to_a
        author_ids = book_ids.any? ? Book.where(id: book_ids).pluck(:author_id).uniq : []
        @authors = Author.where(id: author_ids).order(:name).to_a
      end
    end

    set_meta_tags(title: "Külliyat", description: "Mekanların ardındaki bilgi dünyası.")
  end

  private

  # Kategorilere göre gerçek istatistikleri hesaplar
  def build_topics
    categories = Category.ordered.includes(:places)

    categories.map do |category|
      place_ids = category.places.approved.pluck(:id)
      next if place_ids.empty? && category.slug == "kafe" # Boş ve alakasız kategorileri atla

      book_count = PlaceBook.where(place_id: place_ids).select(:book_id).distinct.count
      media_count = Medium.where(place_id: place_ids).count
      place_count = place_ids.size

      {
        name: category.name,
        slug: category.slug,
        icon: category.icon,
        color: category.color,
        books: book_count,
        places: place_count,
        media: media_count
      }
    end.compact.select { |t| t[:places] > 0 || t[:books] > 0 }
  end

end
