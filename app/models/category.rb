# ============================================================
# Kategori Modeli
# ============================================================
# Mekan kategorileri: Cami, Tarihi Yapı, Kütüphane, vb.
# ============================================================
class Category < ApplicationRecord
  has_many :places

  validates :name, presence: true
  validates :slug, presence: true, uniqueness: true

  scope :ordered, -> { order(:position) }
end
