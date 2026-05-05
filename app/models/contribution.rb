# ============================================================
# Katkı Modeli
# ============================================================
# Kullanıcıların mekan sayfalarına yaptığı katkılar.
# Türler: book_suggestion, media_suggestion, edit_suggestion, photo_suggestion
# Durumlar: 0=pending, 1=approved, 2=rejected
# ============================================================
class Contribution < ApplicationRecord
  belongs_to :user
  belongs_to :place
  belongs_to :reviewer, class_name: "User", optional: true

  enum :status, { pending: 0, approved: 1, rejected: 2 }

  validates :contribution_type, presence: true

  scope :recent, -> { order(created_at: :desc) }
  scope :for_place, ->(place) { where(place: place) }
end
