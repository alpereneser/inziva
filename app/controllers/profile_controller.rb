# ============================================================
# Profil Controller
# ============================================================
class ProfileController < ApplicationController
  before_action :require_login

  def index
    @user = current_user
    @contributions = @user.contributions.recent.limit(10)
    @saved_count = @user.saved_places.count
    @contribution_count = @user.contributions.count
    @show_complete_banner = !@user.profile_completed?
    set_meta_tags(title: "Profil — #{@user.name}")
  end

  def edit
    @user = current_user
    set_meta_tags(title: "Profili Düzenle")
  end

  def update
    @user = current_user

    if @user.update(profile_params)
      @user.update(profile_completed: true) unless @user.profile_completed?
      redirect_to profile_path, notice: "Profiliniz güncellendi."
    else
      flash.now[:alert] = @user.errors.full_messages.join(", ")
      render :edit, status: :unprocessable_entity
    end
  end

  # Hesap ayarları sayfası
  def account
    @user = current_user
    set_meta_tags(title: "Hesap Ayarları")
  end

  # Hesap bilgilerini güncelle (email, username, şifre)
  def update_account
    @user = current_user

    # Şifre değişikliği
    if params[:new_password].present?
      unless @user.authenticate(params[:current_password])
        flash.now[:alert] = "Mevcut şifreniz hatalı."
        render :account, status: :unprocessable_entity
        return
      end
      @user.password = params[:new_password]
    end

    # Email değişikliği
    if params[:email].present? && params[:email] != @user.email
      @user.email = params[:email].downcase.strip
    end

    # Username değişikliği
    if params[:username].present? && params[:username] != @user.username
      @user.username = params[:username].downcase.strip
    end

    if @user.save
      redirect_to profile_path, notice: "Hesap bilgileriniz güncellendi."
    else
      flash.now[:alert] = @user.errors.full_messages.join(", ")
      render :account, status: :unprocessable_entity
    end
  end

  # Hesap silme
  def destroy
    user = current_user
    Session.where(user: user).destroy_all
    session.delete(:token)
    cookies.delete(:remember_token)
    user.destroy
    redirect_to root_path, notice: "Hesabınız silindi."
  end

  # Veri dışa aktarma (JSON)
  def export
    user = current_user
    data = {
      profile: user.attributes.except("password_digest", "email_token", "password_reset_token"),
      saved_places: user.saved_places.includes(:place).map { |sp| { place: sp.place.name, saved_at: sp.created_at } },
      contributions: user.contributions.map { |c| { type: c.contribution_type, status: c.status, data: c.data, created_at: c.created_at } }
    }
    send_data data.to_json, filename: "inziva-verilerim-#{Date.today}.json", type: "application/json"
  end

  private

  def profile_params
    params.permit(:name, :bio, :city, :occupation, :title, :institution, :interests, :website, :avatar_url, :avatar)
  end
end
