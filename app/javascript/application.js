// ============================================================
// İnziva.net — JavaScript Entry Point
// ============================================================
// Turbo devre dışı — inline script'ler controller'a taşınana kadar
import "@hotwired/turbo-rails"
Turbo.session.drive = false

import "controllers"
