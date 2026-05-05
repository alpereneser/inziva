# ============================================================
# Kategori Sayfaları Controller (SEO)
# ============================================================
class CategoriesController < ApplicationController
  def show
    @category = Category.find_by(slug: params[:id])

    if @category.nil?
      redirect_to root_path
      return
    end

    @places = @category.places.approved.includes(:category)

    set_meta_tags(
      title: "#{@category.name} — Mekanlar",
      description: "#{@category.name} kategorisindeki tüm mekanlar."
    )
  end
end
