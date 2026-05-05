# ============================================================
# Push Notification Servisi (Web Push API)
# ============================================================
# PWA üzerinden kullanıcılara push bildirim gönderir.
# VAPID key'ler production'da generate edilecek.
# ============================================================
class PushNotificationService
  # Kullanıcıya push bildirim gönder
  def self.send_to_user(user, title:, body:, url: "/")
    return unless user.push_endpoint.present?

    # Web Push gem ile gönderim (production'da aktif)
    # WebPush.payload_send(
    #   message: { title: title, body: body, url: url }.to_json,
    #   endpoint: user.push_endpoint,
    #   p256dh: user.push_p256dh,
    #   auth: user.push_auth,
    #   vapid: { subject: "mailto:iletisim@inziva.net", public_key: ENV["VAPID_PUBLIC_KEY"], private_key: ENV["VAPID_PRIVATE_KEY"] }
    # )
    Rails.logger.info("Push notification: #{title} → #{user.username}")
  rescue => e
    Rails.logger.error("Push error: #{e.message}")
  end

  # Öneri onaylandığında
  def self.notify_approval(user, place_name)
    send_to_user(user, title: "Öneriniz Onaylandı! 🎉", body: "\"#{place_name}\" külliyata eklendi.", url: "/profile")
  end

  # Yeni mekan eklendi (takipçilere)
  def self.notify_new_place(place)
    # İleride: şehir/kategori takip eden kullanıcılara
  end
end
