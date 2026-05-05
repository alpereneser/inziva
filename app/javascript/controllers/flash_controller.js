// ============================================================
// Flash Controller — Otomatik kapanan bildirimler
// ============================================================
import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  connect() {
    // 5 saniye sonra otomatik kapat
    setTimeout(() => {
      this.element.style.opacity = '0'
      setTimeout(() => this.element.remove(), 300)
    }, 5000)
  }

  close() {
    this.element.style.opacity = '0'
    setTimeout(() => this.element.remove(), 300)
  }
}
