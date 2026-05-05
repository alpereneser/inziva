# ============================================================
# Admin Kullanıcı Yönetimi
# ============================================================
module Admin
  class UsersController < BaseController
    before_action :require_full_admin

    def index
      @users = User.order(created_at: :desc)
    end

    def update_role
      user = User.find(params[:id])
      user.update!(role: params[:role])
      redirect_to admin_users_path, notice: "#{user.name} rolü güncellendi: #{user.role}"
    end
  end
end
