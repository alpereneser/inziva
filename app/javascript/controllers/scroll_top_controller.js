// ============================================================
// Scroll Top Controller — Yukarı kaydırma butonu
// ============================================================
import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  connect() {
    window.addEventListener('scroll', () => {
      this.element.classList.toggle('scroll-top--visible', window.scrollY > 400)
    })
  }

  scroll() {
    window.scrollTo({ top: 0, behavior: 'smooth' })
  }
}
