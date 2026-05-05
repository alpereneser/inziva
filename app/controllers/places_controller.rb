# ============================================================
# Mekan Controller
# ============================================================
# Mekan detay sayfası — DB'den veri çeker.
# ============================================================
class PlacesController < ApplicationController
  def show
    @place = Place.includes(:category, :media, books: :author, hero_image_attachment: :blob, gallery_images_attachments: :blob).find_by(slug: params[:id])

    if @place.nil?
      redirect_to root_path
      return
    end

    @related = Place.approved.where(category: @place.category).where.not(id: @place.id).limit(3)
    @same_architect = @place.architect.present? ? Place.approved.where(architect: @place.architect).where.not(id: @place.id).limit(3) : []
    @same_era = @place.era_period.present? ? Place.approved.where(era_period: @place.era_period).where.not(id: @place.id).limit(3) : []

    set_meta_tags(
      title: @place.name,
      description: @place.description,
      canonical: place_url(@place.slug),
      og: {
        title: @place.name,
        description: @place.description,
        type: "place",
        image: @place.image_url
      }
    )
  end
end
