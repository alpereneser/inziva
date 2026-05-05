// ============================================================
// Stimulus Controllers — Auto-load
// ============================================================
import { application } from "controllers/application"

import FlashController from "controllers/flash_controller"
application.register("flash", FlashController)

import ScrollTopController from "controllers/scroll_top_controller"
application.register("scroll-top", ScrollTopController)
