# ============================================================
# Şifre Sıfırlama Controller
# ============================================================
class PasswordResetsController < ApplicationController
  def new
    set_meta_tags(title: "Şifremi Unuttum")
  end

  def create
    user = User.find_by(email: params[:email]&.downcase&.strip)
    if user
      # Basit token oluştur
      token = SecureRandom.urlsafe_base64(32)
      user.update_columns(password_reset_token: token, password_reset_sent_at: Time.current)
      # Resend ile mail gönder
      reset_url = "https://inziva.net/reset-password?token=#{token}"
      EmailService.send_password_reset(user, reset_url)
    end
    redirect_to login_path, notice: "Şifre sıfırlama linki e-posta adresinize gönderildi."
  end

  def edit
    @user = User.find_by(password_reset_token: params[:token])
    if @user.nil? || @user.password_reset_sent_at.nil? || @user.password_reset_sent_at < 2.hours.ago
      redirect_to login_path, alert: "Sıfırlama linki geçersiz veya süresi dolmuş."
      return
    end
    set_meta_tags(title: "Yeni Şifre Belirle")
  end

  def update
    @user = User.find_by(password_reset_token: params[:token])
    if @user && @user.password_reset_sent_at && @user.password_reset_sent_at > 2.hours.ago
      if params[:password].present? && params[:password].length >= 8
        @user.update!(password: params[:password], password_confirmation: params[:password])
        @user.update_columns(password_reset_token: nil, password_reset_sent_at: nil)
        redirect_to login_path, notice: "Şifreniz güncellendi. Giriş yapabilirsiniz."
      else
        redirect_to reset_password_path(token: params[:token]), alert: "Şifre en az 8 karakter olmalıdır."
      end
    else
      redirect_to login_path, alert: "Sıfırlama linki geçersiz."
    end
  end
end
