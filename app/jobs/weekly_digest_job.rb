# ============================================================
# Haftalık Digest Job
# ============================================================
# Solid Queue ile haftalık çalışır.
# Yeni eklenen mekanları kullanıcılara bildirir.
# ============================================================
class WeeklyDigestJob < ApplicationJob
  queue_as :default

  def perform
    DigestService.send_weekly_digest
    Rails.logger.info("Weekly digest sent at #{Time.current}")
  end
end
