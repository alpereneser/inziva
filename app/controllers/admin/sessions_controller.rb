# ============================================================
# Admin Giriş Controller
# ============================================================
module Admin
  class SessionsController < ApplicationController
    layout "admin_login"

    def new
      redirect_to admin_root_path if logged_in? && (current_user.admin? || current_user.curator?)
    end

    def create
      user = User.find_by(email: params[:email]&.downcase)

      if user&.authenticate(params[:password]) && (user.admin? || user.curator?)
        s = user.sessions.create!(ip_address: request.remote_ip, user_agent: request.user_agent)
        session[:token] = s.token
        redirect_to admin_root_path, notice: "Hoş geldiniz, #{user.name}."
      else
        flash.now[:alert] = "Geçersiz bilgiler veya yetkiniz yok."
        render :new, status: :unprocessable_entity
      end
    end
  end
end
