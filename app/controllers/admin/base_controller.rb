# ============================================================
# Admin Base Controller
# ============================================================
# Tüm admin controller'larının miras aldığı temel sınıf.
# Güvenlik: Sadece admin/curator rolü erişebilir.
# ============================================================
module Admin
  class BaseController < ApplicationController
    layout "admin"
    before_action :require_admin

    private

    def require_admin
      unless logged_in? && (current_user.admin? || current_user.curator?)
        if logged_in?
          redirect_to root_path, alert: "Bu alana erişim yetkiniz yok."
        else
          redirect_to admin_login_path
        end
      end
    end

    # Sadece admin rolü (kullanıcı yönetimi, silme vb.)
    def require_full_admin
      unless logged_in? && current_user.admin?
        redirect_to admin_root_path, alert: "Bu işlem için admin yetkisi gerekli."
      end
    end
  end
end
