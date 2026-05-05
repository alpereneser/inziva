# ============================================================
# Yazar Modeli
# ============================================================
# Kitap yazarları, mimarlar, araştırmacılar.
# ============================================================
class Author < ApplicationRecord
  has_many :books

  validates :name, presence: true
  validates :slug, presence: true, uniqueness: true
end
