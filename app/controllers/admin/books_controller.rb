# ============================================================
# Admin Kitap Yönetimi
# ============================================================
module Admin
  class BooksController < BaseController
    def index
      @books = Book.includes(:author).order(:title)
    end

    def new
      @book = Book.new
      @authors = Author.order(:name)
    end

    def create
      @book = Book.new(book_params)
      if @book.save
        # Mekan bağlantısı
        if params[:place_id].present?
          PlaceBook.find_or_create_by(place_id: params[:place_id], book_id: @book.id)
        end
        redirect_to admin_books_path, notice: "\"#{@book.title}\" eklendi."
      else
        @authors = Author.order(:name)
        render :new, status: :unprocessable_entity
      end
    end

    def destroy
      book = Book.find(params[:id])
      book.destroy
      redirect_to admin_books_path, notice: "Kitap silindi."
    end

    # API ile kitap arama (AJAX)
    def search_api
      results = BookSearchService.search(params[:q])
      render json: results
    end

    private

    def book_params
      params.require(:book).permit(:title, :slug, :publisher, :year, :summary, :author_id)
    end
  end
end
