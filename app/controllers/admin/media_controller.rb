# ============================================================
# Admin Medya Yönetimi
# ============================================================
module Admin
  class MediaController < BaseController
    def index
      @media = Medium.includes(:place).order(:title)
    end

    def new
      @medium = Medium.new
      @places = Place.approved.order(:name)
    end

    def create
      @medium = Medium.new(media_params)
      if @medium.save
        redirect_to admin_media_index_path, notice: "\"#{@medium.title}\" eklendi."
      else
        @places = Place.approved.order(:name)
        render :new, status: :unprocessable_entity
      end
    end

    def destroy
      medium = Medium.find(params[:id])
      medium.destroy
      redirect_to admin_media_index_path, notice: "Medya silindi."
    end

    private

    def media_params
      params.require(:medium).permit(:title, :source, :duration, :media_type, :embed_id, :place_id)
    end
  end
end
