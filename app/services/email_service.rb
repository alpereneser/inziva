# ============================================================
# E-posta Gönderim Servisi (Resend)
# ============================================================
class EmailService
  FROM_EMAIL = "İnziva <noreply@inziva.net>"

  # E-posta doğrulama maili
  def self.send_verification(user, verification_url)
    return unless ENV["RESEND_API_KEY"].present?
    Resend::Emails.send({
      from: FROM_EMAIL, to: user.email,
      subject: "E-posta Adresinizi Doğrulayın — İnziva",
      html: verification_email_html(user, verification_url)
    })
  rescue => e
    Rails.logger.error("Resend email error: #{e.message}")
  end

  # Şifre sıfırlama maili
  def self.send_password_reset(user, reset_url)
    return unless ENV["RESEND_API_KEY"].present?
    Resend::Emails.send({
      from: FROM_EMAIL, to: user.email,
      subject: "Şifre Sıfırlama — İnziva",
      html: password_reset_html(user, reset_url)
    })
  rescue => e
    Rails.logger.error("Resend error: #{e.message}")
  end

  # Öneri onaylandı
  def self.send_contribution_approved(user, place_name)
    return unless ENV["RESEND_API_KEY"].present?
    Resend::Emails.send({
      from: FROM_EMAIL, to: user.email,
      subject: "Öneriniz Onaylandı! — İnziva",
      html: "<div style='font-family:Inter,system-ui,sans-serif;max-width:480px;margin:0 auto;padding:32px 24px'><h2>Tebrikler!</h2><p style='color:#4B5563;line-height:1.6'>\"<strong>#{place_name}</strong>\" öneriniz onaylandı ve külliyata eklendi.</p></div>"
    })
  rescue => e
    Rails.logger.error("Resend error: #{e.message}")
  end

  # Öneri reddedildi
  def self.send_contribution_rejected(user, place_name, reason = nil)
    return unless ENV["RESEND_API_KEY"].present?
    Resend::Emails.send({
      from: FROM_EMAIL, to: user.email,
      subject: "Öneriniz Hakkında — İnziva",
      html: "<div style='font-family:Inter,system-ui,sans-serif;max-width:480px;margin:0 auto;padding:32px 24px'><h2>Öneri Değerlendirmesi</h2><p style='color:#4B5563;line-height:1.6'>\"<strong>#{place_name}</strong>\" öneriniz şu an için külliyata eklenemedi.</p>#{reason.present? ? "<p style='padding:12px;background:#F9FAFB;border-radius:8px;color:#4B5563'><strong>Sebep:</strong> #{reason}</p>" : ''}</div>"
    })
  rescue => e
    Rails.logger.error("Resend error: #{e.message}")
  end

  private

  def self.verification_email_html(user, url)
    <<~HTML
      <div style="font-family: 'Inter', -apple-system, system-ui, sans-serif; max-width: 520px; margin: 0 auto; background: #FFFFFF;">
        <!-- Header -->
        <div style="background: #1B3A5C; padding: 28px 32px; text-align: center; border-radius: 12px 12px 0 0;">
          <img src="https://inziva.net/logos/inziva-beyaz-logo.png" alt="İnziva" style="height: 36px; width: auto;">
        </div>

        <!-- İçerik -->
        <div style="padding: 36px 32px; border: 1px solid #E5E7EB; border-top: none; border-radius: 0 0 12px 12px;">
          <h2 style="font-size: 20px; font-weight: 700; color: #1A1A1A; margin: 0 0 8px;">Hoş geldiniz, #{user.name}!</h2>
          <p style="font-size: 15px; color: #4B5563; line-height: 1.6; margin: 0 0 8px;">
            İnziva topluluğuna katıldığınız için teşekkürler.
          </p>
          <p style="font-size: 15px; color: #4B5563; line-height: 1.6; margin: 0 0 24px;">
            Hesabınızı aktifleştirmek ve mekanları keşfetmeye başlamak için e-posta adresinizi doğrulayın.
          </p>

          <!-- Buton -->
          <div style="text-align: center; margin: 0 0 24px;">
            <a href="#{url}" style="display: inline-block; padding: 14px 36px; background: #1B3A5C; color: #FFFFFF; text-decoration: none; border-radius: 9999px; font-size: 15px; font-weight: 600;">E-postamı Doğrula</a>
          </div>

          <!-- Bilgi -->
          <div style="padding: 14px 16px; background: #F9FAFB; border: 1px solid #E5E7EB; border-radius: 8px; margin: 0 0 24px;">
            <p style="font-size: 13px; color: #6B7280; margin: 0; line-height: 1.5;">
              <strong>⏱ Bu link 24 saat geçerlidir.</strong><br>
              Eğer bu hesabı siz oluşturmadıysanız bu e-postayı görmezden gelebilirsiniz.
            </p>
          </div>

          <!-- Neler yapabilirsiniz -->
          <p style="font-size: 13px; font-weight: 600; color: #1A1A1A; margin: 0 0 8px;">Doğruladıktan sonra:</p>
          <ul style="font-size: 13px; color: #4B5563; line-height: 1.8; padding-left: 16px; margin: 0 0 16px;">
            <li>Mekanları keşfedin ve kütüphanenize kaydedin</li>
            <li>Bildiğiniz mekanları önerin</li>
            <li>Külliyata kitap ve belgesel ekleyin</li>
          </ul>

          <!-- Link -->
          <p style="font-size: 12px; color: #9CA3AF; line-height: 1.5; margin: 0;">
            Buton çalışmıyorsa:<br>
            <a href="#{url}" style="color: #1B3A5C; word-break: break-all;">#{url}</a>
          </p>
        </div>

        <!-- Footer -->
        <div style="padding: 20px 32px; text-align: center;">
          <p style="font-size: 12px; color: #9CA3AF; margin: 0;">
            İnziva.net — Anlamlı mekanları keşfet, derinlemesine öğren.
          </p>
        </div>
      </div>
    HTML
  end

  def self.password_reset_html(user, url)
    <<~HTML
      <div style="font-family: 'Inter', -apple-system, system-ui, sans-serif; max-width: 520px; margin: 0 auto; background: #FFFFFF;">
        <!-- Header -->
        <div style="background: #1B3A5C; padding: 28px 32px; text-align: center; border-radius: 12px 12px 0 0;">
          <img src="https://inziva.net/logos/inziva-beyaz-logo.png" alt="İnziva" style="height: 36px; width: auto;">
        </div>

        <!-- İçerik -->
        <div style="padding: 36px 32px; border: 1px solid #E5E7EB; border-top: none; border-radius: 0 0 12px 12px;">
          <h2 style="font-size: 20px; font-weight: 700; color: #1A1A1A; margin: 0 0 8px;">Şifre Sıfırlama</h2>
          <p style="font-size: 15px; color: #4B5563; line-height: 1.6; margin: 0 0 8px;">Merhaba <strong>#{user.name}</strong>,</p>
          <p style="font-size: 15px; color: #4B5563; line-height: 1.6; margin: 0 0 24px;">
            Hesabınız için bir şifre sıfırlama talebi aldık. Aşağıdaki butona tıklayarak yeni şifrenizi belirleyebilirsiniz.
          </p>

          <!-- Buton -->
          <div style="text-align: center; margin: 0 0 24px;">
            <a href="#{url}" style="display: inline-block; padding: 14px 36px; background: #1B3A5C; color: #FFFFFF; text-decoration: none; border-radius: 9999px; font-size: 15px; font-weight: 600;">Yeni Şifre Belirle</a>
          </div>

          <!-- Uyarı -->
          <div style="padding: 14px 16px; background: #F9FAFB; border: 1px solid #E5E7EB; border-radius: 8px; margin: 0 0 24px;">
            <p style="font-size: 13px; color: #6B7280; margin: 0; line-height: 1.5;">
              <strong>⏱ Bu link 2 saat geçerlidir.</strong><br>
              Eğer bu talebi siz yapmadıysanız bu e-postayı görmezden gelebilirsiniz. Hesabınız güvende.
            </p>
          </div>

          <!-- Link (buton çalışmazsa) -->
          <p style="font-size: 12px; color: #9CA3AF; line-height: 1.5; margin: 0;">
            Buton çalışmıyorsa bu linki tarayıcınıza yapıştırın:<br>
            <a href="#{url}" style="color: #1B3A5C; word-break: break-all;">#{url}</a>
          </p>
        </div>

        <!-- Footer -->
        <div style="padding: 20px 32px; text-align: center;">
          <p style="font-size: 12px; color: #9CA3AF; margin: 0;">
            İnziva.net — Anlamlı mekanları keşfet, derinlemesine öğren.
          </p>
          <p style="font-size: 11px; color: #D1D5DB; margin: 8px 0 0;">
            Bu e-posta inziva.net hesabınız için gönderilmiştir.
          </p>
        </div>
      </div>
    HTML
  end
end
