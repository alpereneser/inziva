# ============================================================
# Yazar/Mimar Detay Controller
# ============================================================
class AuthorsController < ApplicationController
  def show
    @author = Author.find_by(slug: params[:id])
    redirect_to root_path and return unless @author

    @books = @author.books.includes(:places)
    @places = Place.approved.where(architect: @author.name).includes(:category)

    set_meta_tags(
      title: "#{@author.name} — Eserleri ve Külliyatı",
      description: @author.bio.presence || "#{@author.name} hakkında bilgi ve eserleri."
    )
  end
end
