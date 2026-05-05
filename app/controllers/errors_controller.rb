# ============================================================
# Hata Sayfaları Controller
# ============================================================
class ErrorsController < ApplicationController
  def not_found
    set_meta_tags(title: "Sayfa Bulunamadı")
    render status: :not_found
  end
end
