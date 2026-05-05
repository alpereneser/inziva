# ============================================================
# Email Digest Servisi
# ============================================================
# Haftalık yeni mekanlar, günlük "Bugün Tarihte" bildirimi.
# Solid Queue job olarak çalıştırılır.
# ============================================================
class DigestService
  # Haftalık digest — yeni eklenen mekanlar
  def self.send_weekly_digest
    new_places = Place.approved.where("created_at > ?", 1.week.ago).limit(5)
    return if new_places.empty?

    User.where(email_verified: true).find_each do |user|
      send_digest_email(user, new_places)
    end
  end

  # Tek kullanıcıya digest gönder
  def self.send_digest_email(user, places)
    return unless ENV["RESEND_API_KEY"].present?

    places_html = places.map { |p| "<li style='margin-bottom:8px'><strong>#{p.name}</strong> — #{p.category.name} · #{p.district}</li>" }.join

    Resend::Emails.send({
      from: EmailService::FROM_EMAIL,
      to: user.email,
      subject: "Bu Hafta İnziva'da — #{places.count} Yeni Mekan",
      html: <<~HTML
        <div style="font-family:Inter,system-ui,sans-serif; max-width:480px; margin:0 auto; padding:32px 24px;">
          <h2 style="color:#1A1A1A; font-size:20px">Merhaba #{user.name},</h2>
          <p style="color:#4B5563; line-height:1.6">Bu hafta külliyata eklenen yeni mekanlar:</p>
          <ul style="color:#4B5563; line-height:1.8; padding-left:20px">#{places_html}</ul>
          <div style="text-align:center; margin:24px 0">
            <a href="https://inziva.net" style="display:inline-block; padding:12px 28px; background:#1B3A5C; color:white; text-decoration:none; border-radius:9999px; font-weight:600">Keşfet</a>
          </div>
          <hr style="border:none; border-top:1px solid #E5E7EB; margin:24px 0">
          <p style="font-size:11px; color:#9CA3AF; text-align:center">İnziva.net — Anlamlı mekanları keşfet, derinlemesine öğren.</p>
        </div>
      HTML
    })
  rescue => e
    Rails.logger.error("Digest email error: #{e.message}")
  end

  # Sadece mail aboneliği (kayıtsız kullanıcılar için — ileride)
  def self.send_info_email(email, subject, content)
    return unless ENV["RESEND_API_KEY"].present?

    Resend::Emails.send({
      from: EmailService::FROM_EMAIL,
      to: email,
      subject: subject,
      html: "<div style='font-family:Inter,system-ui,sans-serif; max-width:480px; margin:0 auto; padding:32px 24px;'>#{content}</div>"
    })
  rescue => e
    Rails.logger.error("Info email error: #{e.message}")
  end
end
