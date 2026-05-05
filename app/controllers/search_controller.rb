# ============================================================
# Arama Controller
# ============================================================
# Full-text arama — mekanlar, kitaplar, yazarlar.
# ============================================================
class SearchController < ApplicationController
  def index
    @query = params[:q] || ""

    if @query.present?
      @places = Place.approved.where("name ILIKE :q OR district ILIKE :q OR description ILIKE :q", q: "%#{@query}%").includes(:category).limit(10)
      @books = Book.where("title ILIKE ?", "%#{@query}%").includes(:author).limit(5)
      @authors = Author.where("name ILIKE ?", "%#{@query}%").limit(5)
      @users = User.where("name ILIKE :q OR username ILIKE :q", q: "%#{@query}%").limit(5)
    else
      @places = []
      @books = []
      @authors = []
      @users = []
    end

    # JSON formatı (live search için)
    respond_to do |format|
      format.html { set_meta_tags(title: @query.present? ? "\"#{@query}\" araması" : "Ara") }
      format.json { render json: build_search_json }
    end
  end

  private

  def build_search_json
    results = []
    @places.each do |p|
      results << { type: "place", name: p.name, url: "/places/#{p.slug}", meta: "#{p.category.name} · #{p.district}", icon: p.category.icon }
    end
    @authors.each do |a|
      results << { type: "author", name: a.name, url: "/authors/#{a.slug}", meta: a.expertise, icon: "user" }
    end
    @books.each do |b|
      results << { type: "book", name: b.title, url: "#", meta: "#{b.author.name} · #{b.year}", icon: "book-open" }
    end
    results
  end
end
