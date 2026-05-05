# ============================================================
# Şehir Sayfaları Controller (GEO-SEO)
# ============================================================
class CitiesController < ApplicationController
  def index
    @cities = Place.approved.distinct.pluck(:city).compact.sort
    set_meta_tags(title: "Şehirler", description: "İnziva'daki tüm şehirler ve mekanları.")
  end

  def show
    @city = params[:id].tr('-', ' ').titleize
    @places = Place.approved.where("city ILIKE ?", "%#{params[:id].tr('-', ' ')}%").includes(:category)

    if @places.empty?
      redirect_to root_path
      return
    end

    set_meta_tags(
      title: "#{@city} — Keşfedilecek Mekanlar",
      description: "#{@city} şehrindeki tarihi mekanlar, camiler, kütüphaneler ve tabiat alanları."
    )
  end
end
