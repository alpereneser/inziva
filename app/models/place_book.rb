# ============================================================
# Mekan-Kitap İlişki Modeli
# ============================================================
# Bir mekanla ilgili kitapları bağlar.
# ============================================================
class PlaceBook < ApplicationRecord
  belongs_to :place
  belongs_to :book
end
