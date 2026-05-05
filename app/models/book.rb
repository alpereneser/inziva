# ============================================================
# Kitap Modeli
# ============================================================
# Mekanlarla ilişkili kitaplar ve akademik kaynaklar.
# ============================================================
class Book < ApplicationRecord
  belongs_to :author
  has_many :place_books, dependent: :destroy
  has_many :places, through: :place_books

  validates :title, presence: true
  validates :slug, presence: true, uniqueness: true
end
