# ============================================================
# Admin Mekan Yönetimi
# ============================================================
module Admin
  class PlacesController < BaseController
    def index
      @places = Place.includes(:category).order(created_at: :desc)
      @places = @places.where(status: params[:status].to_i) if params[:status].present?
    end

    def edit
      @place = Place.find(params[:id])
      @categories = Category.ordered
    end

    def update
      @place = Place.find(params[:id])
      if @place.update(place_params)
        redirect_to admin_places_path, notice: "Mekan güncellendi."
      else
        @categories = Category.ordered
        render :edit, status: :unprocessable_entity
      end
    end

    def approve
      place = Place.find(params[:id])
      place.update!(status: 1, approved_by: current_user)
      # Kullanıcıya bildirim
      EmailService.send_contribution_approved(place.submitted_by, place.name) if place.submitted_by
      redirect_to admin_places_path, notice: "\"#{place.name}\" onaylandı."
    end

    def reject
      place = Place.find(params[:id])
      place.update!(status: 2)
      EmailService.send_contribution_rejected(place.submitted_by, place.name, params[:reason]) if place.submitted_by
      redirect_to admin_places_path, notice: "\"#{place.name}\" reddedildi."
    end

    def destroy
      place = Place.find(params[:id])
      place.destroy
      redirect_to admin_places_path, notice: "Mekan silindi."
    end

    # Görsel sil
    def remove_image
      place = Place.find(params[:id])
      if params[:type] == "hero"
        place.hero_image.purge
        redirect_to edit_admin_place_path(place), notice: "Kapak görseli silindi."
      elsif params[:type] == "gallery" && params[:image_id].present?
        image = place.gallery_images.find_by(id: params[:image_id])
        image&.purge
        redirect_to edit_admin_place_path(place), notice: "Galeri görseli silindi."
      else
        redirect_to edit_admin_place_path(place), alert: "Geçersiz işlem."
      end
    end

    # Galeri görselini kapak yap
    def set_hero
      place = Place.find(params[:id])
      image = place.gallery_images.find_by(id: params[:image_id])
      if image
        # Mevcut hero'yu galeriye taşı
        if place.hero_image.attached?
          place.gallery_images.attach(place.hero_image.blob)
        end
        # Seçilen galeri görselini hero yap
        place.hero_image.attach(image.blob)
        image.purge
        redirect_to edit_admin_place_path(place), notice: "Kapak görseli değiştirildi."
      else
        redirect_to edit_admin_place_path(place), alert: "Görsel bulunamadı."
      end
    end

    private

    def place_params
      params.require(:place).permit(:name, :slug, :description, :long_description, :latitude, :longitude, :year, :district, :city, :architect, :era, :image_url, :status, :visit_info, :category_id)
    end
  end
end
