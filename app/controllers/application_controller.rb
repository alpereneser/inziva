# ============================================================
# Uygulama Ana Controller
# ============================================================
class ApplicationController < ActionController::Base
  include Pagy::Backend

  before_action :set_default_meta_tags
  helper_method :current_user, :logged_in?

  private

  # Mevcut oturumdaki kullanıcı
  def current_user
    @current_user ||= begin
      token = session[:token] || cookies.signed[:remember_token]
      if token
        s = Session.find_by(token: token)
        if s
          session[:token] = s.token unless session[:token]
          s.user
        end
      end
    end
  end

  # Giriş yapılmış mı?
  def logged_in?
    current_user.present?
  end

  # Giriş zorunlu sayfalar için
  def require_login
    unless logged_in?
      redirect_to login_path, alert: "Bu işlem için giriş yapmalısınız."
    end
  end

  # Varsayılan SEO meta tag'leri
  def set_default_meta_tags
    set_meta_tags(
      site: "İnziva",
      description: "Anlamlı mekanları keşfet, derinlemesine öğren.",
      og: { site_name: "İnziva", type: "website", locale: "tr_TR", image: "https://inziva.net/logos/inziva-beyaz-arkaplan-logo.png" },
      twitter: { card: "summary_large_image", image: "https://inziva.net/logos/inziva-beyaz-arkaplan-logo.png" }
    )
  end
end
