# ============================================================
# Ana Sayfa Controller
# ============================================================
class HomeController < ApplicationController
  def index
    @categories = Category.ordered
    places = Place.approved.includes(:category, :place_books, :media, hero_image_attachment: :blob).order(:name)
    places = places.by_category(params[:category]) if params[:category].present?

    @page = (params[:page] || 1).to_i
    @per_page = 12
    @total_count = places.count
    @places = places.offset((@page - 1) * @per_page).limit(@per_page)
    @has_more = (@page * @per_page) < @total_count

    @featured = Place.approved.includes(:category, :place_books, :media, hero_image_attachment: :blob).order("RANDOM()").first unless @page > 1

    # Harita için tüm mekanlar (limit yok)
    @map_places = Place.approved.includes(:category)

    if @page > 1
      render partial: "home/places_cards", layout: false
    else
      set_meta_tags(
        title: "Keşfet",
        description: "İstanbul'un tarihi mekanlarını keşfedin.",
        canonical: root_url
      )
    end
  end
end
