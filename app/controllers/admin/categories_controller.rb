# ============================================================
# Admin Kategori Yönetimi
# ============================================================
module Admin
  class CategoriesController < BaseController
    before_action :require_full_admin

    def index
      @categories = Category.ordered
    end

    def create
      Category.create!(category_params)
      redirect_to admin_categories_path, notice: "Kategori eklendi."
    end

    def update
      cat = Category.find(params[:id])
      cat.update!(category_params)
      redirect_to admin_categories_path, notice: "Kategori güncellendi."
    end

    def destroy
      cat = Category.find(params[:id])
      if cat.places.any?
        redirect_to admin_categories_path, alert: "Bu kategoride mekan var, silinemez."
      else
        cat.destroy
        redirect_to admin_categories_path, notice: "Kategori silindi."
      end
    end

    private

    def category_params
      params.require(:category).permit(:name, :slug, :icon, :color, :position)
    end
  end
end
