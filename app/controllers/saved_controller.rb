# ============================================================
# Kayıtlı Mekanlar Controller
# ============================================================
class SavedController < ApplicationController
  before_action :require_login

  def index
    @saved_places = current_user.saved_places.includes(place: :category).order(created_at: :desc)
    set_meta_tags(title: "Kütüphanem")
  end

  def create
    place = Place.find(params[:place_id])

    # Duplikasyon kontrolü
    if current_user.saved_places.exists?(place: place)
      redirect_to saved_path, notice: "\"#{place.name}\" zaten kütüphanenizde."
      return
    end

    current_user.saved_places.create!(place: place)
    current_user.contributions.create(
      place: place, contribution_type: "saved", status: :approved,
      data: { action: "saved", place_name: place.name }
    )
    redirect_to saved_path, notice: "\"#{place.name}\" kütüphanenize eklendi."
  end

  def destroy
    saved = current_user.saved_places.find_by(place_id: params[:place_id])
    saved&.destroy
    redirect_to saved_path, notice: "Mekan kütüphaneden kaldırıldı."
  end
end
