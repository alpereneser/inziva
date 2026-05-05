# ============================================================
# İletişim Controller
# ============================================================
class ContactController < ApplicationController
  def index
    set_meta_tags(title: "İletişim")
  end

  def create
    name = params[:name]&.strip
    email = params[:email]&.strip
    subject = params[:subject]
    message = params[:message]&.strip
    expertise = params[:expertise]&.strip

    subject_labels = {
      "curator" => "Küratör Başvurusu",
      "join" => "Projeye Dahil Olma",
      "suggestion" => "Öneri / Geri Bildirim",
      "bug" => "Hata Bildirimi",
      "other" => "Diğer"
    }

    # Resend ile mail gönder
    if ENV["RESEND_API_KEY"].present?
      Resend::Emails.send({
        from: "İnziva İletişim <noreply@inziva.net>",
        to: "alperen@inziva.net",
        subject: "[İnziva] #{subject_labels[subject] || 'İletişim'} — #{name}",
        html: <<~HTML
          <div style="font-family:Inter,system-ui,sans-serif;max-width:520px;margin:0 auto;padding:24px">
            <h2 style="color:#1B3A5C;margin-bottom:16px">Yeni İletişim Formu</h2>
            <table style="width:100%;border-collapse:collapse;font-size:14px">
              <tr><td style="padding:8px 0;font-weight:600;width:100px">Konu:</td><td>#{subject_labels[subject]}</td></tr>
              <tr><td style="padding:8px 0;font-weight:600">İsim:</td><td>#{name}</td></tr>
              <tr><td style="padding:8px 0;font-weight:600">E-posta:</td><td><a href="mailto:#{email}">#{email}</a></td></tr>
              #{expertise.present? ? "<tr><td style='padding:8px 0;font-weight:600'>Uzmanlık:</td><td>#{expertise}</td></tr>" : ""}
            </table>
            <div style="margin-top:16px;padding:16px;background:#F9FAFB;border-radius:8px;font-size:14px;line-height:1.6">
              #{message.gsub("\n", "<br>")}
            </div>
          </div>
        HTML
      })
    end

    redirect_to contact_path, notice: "Mesajınız alındı! En kısa sürede dönüş yapacağız."
  rescue => e
    Rails.logger.error("Contact form error: #{e.message}")
    redirect_to contact_path, notice: "Mesajınız alındı!"
  end
end
