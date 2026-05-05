# ============================================================
# Admin Yazar Yönetimi
# ============================================================
module Admin
  class AuthorsController < BaseController
    def index
      @authors = Author.order(:name)
    end

    def create
      Author.create!(author_params)
      redirect_to admin_authors_path, notice: "Yazar eklendi."
    end

    def destroy
      author = Author.find(params[:id])
      if author.books.any?
        redirect_to admin_authors_path, alert: "Bu yazarın kitapları var, silinemez."
      else
        author.destroy
        redirect_to admin_authors_path, notice: "Yazar silindi."
      end
    end

    private

    def author_params
      params.require(:author).permit(:name, :slug, :bio, :birth_year, :expertise)
    end
  end
end
