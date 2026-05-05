# ============================================================
# Medya Modeli (Belgesel, Ders Videosu)
# ============================================================
# Mekanlarla ilişkili video içerikler.
# ============================================================
class Medium < ApplicationRecord
  self.table_name = "media"

  belongs_to :place

  validates :title, presence: true
end
