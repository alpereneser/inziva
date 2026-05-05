# ============================================================
# Mekan Önerisi Controller
# ============================================================
class SuggestController < ApplicationController
  before_action :require_login, only: [:create]

  def index
    set_meta_tags(title: "Mekan Öner")
    # Tekrar gönderme — eski veriyi yükle
    if params[:retry].present? && logged_in?
      @retry_data = current_user.contributions.find_by(id: params[:retry])&.data
    end
  end

  def create
    # Duplikasyon kontrolü
    existing = Place.where("LOWER(name) = ?", params[:name]&.downcase&.strip)
    if existing.exists?
      redirect_to suggest_path, alert: "Bu mekan zaten mevcut: #{existing.first.name}"
      return
    end

    category = Category.find_by(slug: params[:category])
    unless category
      redirect_to suggest_path, alert: "Lütfen bir kategori seçin."
      return
    end

    # En az 1 görsel zorunlu
    unless params[:hero_image].present?
      redirect_to suggest_path, alert: "Lütfen en az 1 görsel yükleyin (ana görsel zorunlu)."
      return
    end

    place = Place.new(
      name: params[:name]&.strip,
      slug: generate_unique_slug(params[:name]),
      category: category,
      district: params[:location],
      description: params[:description],
      year: params[:year],
      architect: params[:architect],
      latitude: params[:latitude].present? ? params[:latitude].to_f : nil,
      longitude: params[:longitude].present? ? params[:longitude].to_f : nil,
      city: params[:location]&.split(',')&.last&.strip || "İstanbul",
      status: 0,
      submitted_by: current_user
    )

    # Görselleri ekle
    place.hero_image.attach(params[:hero_image])
    if params[:gallery_images].present?
      params[:gallery_images].reject(&:blank?).first(10).each do |img|
        place.gallery_images.attach(img)
      end
    end

    if place.save
      current_user.contributions.create(
        place: place,
        contribution_type: "place_suggestion",
        status: :pending,
        data: { name: place.name, reason: params[:reason] }
      )
      redirect_to suggest_success_path
    else
      redirect_to suggest_path, alert: place.errors.full_messages.join(", ")
    end
  end

  def success
    set_meta_tags(title: "Öneri Gönderildi")
  end

  private

  def generate_unique_slug(name)
    base_slug = name&.parameterize
    slug = base_slug
    counter = 1
    while Place.exists?(slug: slug)
      slug = "#{base_slug}-#{counter}"
      counter += 1
    end
    slug
  end
end
