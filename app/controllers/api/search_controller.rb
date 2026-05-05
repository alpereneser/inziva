# ============================================================
# API Arama Controller
# ============================================================
# Kitap ve medya arama endpoint'leri (AJAX için).
# Katkı modalları ve admin panelinden kullanılır.
# ============================================================
module Api
  class SearchController < ApplicationController
    skip_before_action :verify_authenticity_token

    # GET /api/books/search?q=mimar+sinan
    def books
      query = params[:q]
      return render json: [] if query.blank?

      results = BookSearchService.search(query)
      render json: results
    end

    # GET /api/media/search?q=süleymaniye+belgesel
    def media
      query = params[:q]
      return render json: [] if query.blank?

      results = MediaSearchService.search(query)
      render json: results
    end
  end
end
