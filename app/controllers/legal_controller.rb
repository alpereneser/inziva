# ============================================================
# Yasal Sayfalar Controller
# ============================================================
class LegalController < ApplicationController
  def privacy
    set_meta_tags(title: "Gizlilik Politikası")
  end

  def terms
    set_meta_tags(title: "Kullanım Şartları")
  end

  def guidelines
    set_meta_tags(title: "Topluluk Kuralları")
  end

  def faq
    set_meta_tags(title: "Sıkça Sorulan Sorular")
  end
end
