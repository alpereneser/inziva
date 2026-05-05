# ============================================================
# Hakkında Controller
# ============================================================
# Proje tanıtım sayfası.
# ============================================================
class AboutController < ApplicationController
  def index
    set_meta_tags(title: "Hakkında", description: "İnziva.net — Anlamlı mekanları keşfet, derinlemesine öğren. Proje felsefesi ve vizyonu.")
  end
end
