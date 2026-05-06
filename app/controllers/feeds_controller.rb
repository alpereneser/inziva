# ============================================================
# RSS Feed Controller
# ============================================================
# Atom/RSS formatında mekan ve içerik feed'leri sunar.
# AI crawler'lar, RSS okuyucular ve otomasyon araçları için.
# ============================================================
class FeedsController < ApplicationController
  layout false

  # Ana feed — son eklenen mekanlar
  def index
    @places = Place.approved.includes(:category).order(created_at: :desc).limit(50)
    @title = "İnziva — Yeni Mekanlar"
    @description = "Türkiye ve dünyadan tarihi mekanlar, düşünce yurtları ve kültürel miras alanları."
    render template: "feeds/index", formats: [:xml]
  end

  # Tüm mekanlar feed'i
  def places
    @places = Place.approved.includes(:category).order(created_at: :desc)
    @title = "İnziva — Tüm Mekanlar (#{@places.count})"
    @description = "İnziva platformundaki tüm mekanların tam listesi."
    render template: "feeds/index", formats: [:xml]
  end

  # Kategori bazlı feed
  def category
    cat = Category.find_by(slug: params[:category])
    if cat
      @places = cat.places.approved.order(created_at: :desc)
      @title = "İnziva — #{cat.name}"
      @description = "#{cat.name} kategorisindeki mekanlar."
    else
      @places = Place.none
      @title = "İnziva — Bulunamadı"
      @description = ""
    end
    render template: "feeds/index", formats: [:xml]
  end
end
