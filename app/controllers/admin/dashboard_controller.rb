# ============================================================
# Admin Dashboard Controller
# ============================================================
module Admin
  class DashboardController < BaseController
    def index
      @total_places = Place.count
      @approved_places = Place.approved.count
      @pending_places = Place.where(status: 0).count
      @total_users = User.count
      @total_books = Book.count
      @total_media = Medium.count
      @pending_contributions = Contribution.pending.where.not(contribution_type: "saved").count
      @recent_users = User.order(created_at: :desc).limit(5)
      @recent_contributions = Contribution.pending.where.not(contribution_type: "saved").includes(:user, :place).order(created_at: :desc).limit(5)
      @places_for_enrichment = Place.approved.where("long_description IS NULL OR length(long_description) < 200").limit(10)
    end

    # Tek mekan zenginleştir
    def enrich_place
      place = Place.find(params[:id])
      result = EnrichmentService.enrich(place)

      if result[:long_description].present?
        place.update_columns(long_description: result[:long_description])
      end

      # Videoları medya olarak ekle
      if result[:videos].present?
        result[:videos].each do |v|
          next if Medium.exists?(place: place, url: v[:url])
          Medium.create(
            title: v[:title], source: v[:channel], duration: "~",
            media_type: "belgesel", url: v[:url], place: place
          )
        end
      end

      redirect_to admin_root_path, notice: "#{place.name} zenginleştirildi! (#{result.keys.join(', ')})"
    end

    # Tüm mekanları zenginleştir
    def enrich_all
      count = 0
      Place.approved.where("long_description IS NULL OR length(long_description) < 200").find_each do |place|
        result = EnrichmentService.enrich(place)
        if result[:long_description].present?
          place.update_columns(long_description: result[:long_description])
          count += 1
        end
      end
      redirect_to admin_root_path, notice: "#{count} mekan zenginleştirildi!"
    end

    # Zenginleştirme sayfası — önizleme
    def enrichment
      if params[:place_id].present?
        @selected_place = Place.find(params[:place_id])
        @enrichment_results = EnrichmentService.enrich(@selected_place)
      end
    end

    # Zenginleştirme uygula (tek alan)
    def apply_enrichment
      place = Place.find(params[:place_id])
      field = params[:field]
      value = params[:value]
      if %w[long_description description visit_info].include?(field)
        place.update_columns(field.to_sym => value)
        redirect_to admin_enrichment_path(place_id: place.id), notice: "#{field} güncellendi!"
      else
        redirect_to admin_enrichment_path(place_id: place.id), alert: "Geçersiz alan."
      end
    end

    # Medya veya kitap ekle (zenginleştirmeden)
    def add_enrichment_media
      place = Place.find(params[:place_id])

      if params[:type] == "book"
        # Yazar bul veya oluştur
        author = Author.find_or_create_by!(name: params[:author]) do |a|
          a.slug = params[:author].parameterize
          a.bio = ""
        end
        # Kitap oluştur ve mekana bağla
        book = Book.find_or_create_by!(title: params[:title], author: author) do |b|
          b.slug = params[:title].parameterize
          b.publisher = params[:publisher]
          b.year = params[:year]
        end
        PlaceBook.find_or_create_by!(place: place, book: book)
        redirect_to admin_enrichment_path(place_id: place.id), notice: "Kitap eklendi: #{book.title}"
      else
        unless Medium.exists?(place: place, url: params[:url])
          Medium.create!(title: params[:title], source: params[:channel], url: params[:url], duration: "~", media_type: "belgesel", place: place)
        end
        redirect_to admin_enrichment_path(place_id: place.id), notice: "Medya eklendi!"
      end
    end

    # Wikimedia Commons görselini indir ve galeriye ekle
    def add_enrichment_image
      place = Place.find(params[:place_id])
      image_url = params[:image_url]
      filename = params[:filename].presence || "commons_image.jpg"

      require "open-uri"
      require "tempfile"

      begin
        # Görseli indir
        tempfile = Tempfile.new(["commons_", ".jpg"])
        tempfile.binmode

        URI.open(image_url, "User-Agent" => "InzivaBot/1.0 (https://inziva.net)") do |remote|
          tempfile.write(remote.read)
        end
        tempfile.rewind

        # Hero image yoksa hero olarak ekle, varsa galeriye
        if !place.hero_image.attached?
          place.hero_image.attach(
            io: tempfile,
            filename: filename,
            content_type: "image/jpeg"
          )
          redirect_to admin_enrichment_path(place_id: place.id), notice: "Hero görsel eklendi!"
        else
          place.gallery_images.attach(
            io: tempfile,
            filename: filename,
            content_type: "image/jpeg"
          )
          redirect_to admin_enrichment_path(place_id: place.id), notice: "Galeri görseli eklendi!"
        end
      rescue => e
        Rails.logger.error("Image download error: #{e.message}")
        redirect_to admin_enrichment_path(place_id: place.id), alert: "Görsel indirilemedi: #{e.message}"
      ensure
        tempfile&.close
        tempfile&.unlink
      end
    end
  end
end
