# ============================================================
# Kullanıcı Modeli
# ============================================================
class User < ApplicationRecord
  has_secure_password

  has_one_attached :avatar

  has_many :sessions, dependent: :destroy
  has_many :contributions, dependent: :destroy
  has_many :saved_places, dependent: :destroy
  has_many :favorites, through: :saved_places, source: :place
  has_many :submitted_places, class_name: "Place", foreign_key: "submitted_by_id"
  has_many :approved_places, class_name: "Place", foreign_key: "approved_by_id"

  validates :name, presence: true
  validates :username, presence: true, uniqueness: { message: "bu kullanıcı adı zaten alınmış" }, format: { with: /\A[a-z0-9_]+\z/, message: "sadece küçük harf, rakam ve alt çizgi" }
  validates :email, presence: true, uniqueness: { message: "bu e-posta adresi zaten kayıtlı" }

  enum :role, { user: 0, curator: 1, admin: 2 }

  def generate_email_token!
    update!(email_token: SecureRandom.urlsafe_base64(24), email_token_sent_at: Time.current)
  end

  def email_verified?
    email_verified == true
  end

  def email_token_valid?
    email_token.present? && email_token_sent_at.present? && email_token_sent_at > 24.hours.ago
  end

  def verify_email!
    update!(email_verified: true, email_token: nil, email_token_sent_at: nil)
  end

  def display_name
    name || username
  end

  # Avatar URL — Active Storage veya avatar_url alanı
  def avatar_display_url
    if avatar.attached?
      Rails.application.routes.url_helpers.rails_blob_path(avatar, only_path: true)
    elsif avatar_url.present?
      avatar_url
    end
  end
end
