# ============================================================
# Auth Controller
# ============================================================
# Giriş, kayıt, çıkış ve e-posta doğrulama.
# ============================================================
class AuthController < ApplicationController
  def login
    redirect_to root_path if logged_in?
    set_meta_tags(title: "Giriş Yap")
  end

  def register
    redirect_to root_path if logged_in?
    set_meta_tags(title: "Hesap Oluştur")
  end

  def create_session
    user = User.find_by(email: params[:email]&.downcase)

    if user&.authenticate(params[:password])
      unless user.email_verified?
        flash.now[:alert] = "Lütfen önce e-posta adresinizi doğrulayın. Gelen kutunuzu kontrol edin."
        set_meta_tags(title: "Giriş Yap")
        render :login, status: :unprocessable_entity
        return
      end

      s = user.sessions.create!(ip_address: request.remote_ip, user_agent: request.user_agent)
      session[:token] = s.token

      # Beni hatırla — cookie 30 gün
      if params[:remember_me] == "1"
        cookies.signed[:remember_token] = { value: s.token, expires: 30.days.from_now, httponly: true }
      end

      redirect_to profile_path, notice: "Hoş geldiniz, #{user.name}!"
    else
      flash.now[:alert] = "E-posta veya şifre hatalı."
      set_meta_tags(title: "Giriş Yap")
      render :login, status: :unprocessable_entity
    end
  end

  def create_user
    user = User.new(
      name: params[:name],
      username: params[:username]&.downcase&.strip,
      email: params[:email]&.downcase&.strip,
      password: params[:password],
      role: :user,
      email_verified: false
    )

    if user.save
      # Doğrulama token'ı oluştur ve mail gönder
      user.generate_email_token!
      verification_url = verify_email_url(token: user.email_token)
      EmailService.send_verification(user, verification_url)

      redirect_to email_sent_path
    else
      flash.now[:alert] = user.errors.full_messages.join(", ")
      set_meta_tags(title: "Hesap Oluştur")
      render :register, status: :unprocessable_entity
    end
  end

  # E-posta doğrulama sayfası (kayıt sonrası)
  def email_sent
    set_meta_tags(title: "E-postanızı Kontrol Edin")
  end

  # E-posta doğrulama (link tıklandığında)
  def verify_email
    user = User.find_by(email_token: params[:token])

    if user && user.email_token_valid?
      user.verify_email!
      # Otomatik giriş yap
      s = user.sessions.create!(ip_address: request.remote_ip, user_agent: request.user_agent)
      session[:token] = s.token
      redirect_to root_path, notice: "E-postanız doğrulandı. Hoş geldiniz, #{user.name}!"
    else
      redirect_to login_path, alert: "Doğrulama linki geçersiz veya süresi dolmuş."
    end
  end

  def logout
    Session.find_by(token: session[:token])&.destroy if session[:token]
    session.delete(:token)
    cookies.delete(:remember_token)
    redirect_to root_path, notice: "Çıkış yapıldı."
  end
end
