# ============================================================
# Mekan Modeli
# ============================================================
# Ana varlık. Haritada gösterilen, külliyatı olan mekanlar.
# ============================================================
class Place < ApplicationRecord
  belongs_to :category
  belongs_to :submitted_by, class_name: "User", optional: true
  belongs_to :approved_by, class_name: "User", optional: true

  has_one_attached :hero_image
  has_many_attached :gallery_images

  has_many :place_books, dependent: :destroy
  has_many :books, through: :place_books
  has_many :media, class_name: "Medium", dependent: :destroy
  has_many :contributions, dependent: :destroy

  validates :name, presence: true
  validates :slug, presence: true, uniqueness: true

  scope :approved, -> { where(status: 1) }
  scope :by_category, ->(slug) { joins(:category).where(categories: { slug: slug }) if slug.present? && slug != 'all' }
  scope :by_city, ->(city) { where("district ILIKE ?", "%#{city}%") if city.present? && city != 'all' }
  scope :by_era, ->(era) { where("era_period ILIKE ?", "%#{era}%") if era.present? }
  # Full-text arama (PostgreSQL tsvector — hızlı)
  scope :search, ->(query) {
    if query.present?
      where("search_vector @@ plainto_tsquery('simple', ?)", query)
        .order(Arel.sql("ts_rank(search_vector, plainto_tsquery('simple', #{connection.quote(query)})) DESC"))
    end
  }

  def books_count
    place_books.count
  end

  def media_count
    media.count
  end

  # Katkıda bulunanlar listesi
  def contributors
    user_ids = contributions.approved.pluck(:user_id).uniq
    user_ids << submitted_by_id if submitted_by_id
    User.where(id: user_ids.compact.uniq)
  end
end
