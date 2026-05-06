Rails.application.routes.draw do
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check

  # Render dynamic PWA files from app/views/pwa/* (remember to link manifest in application.html.erb)
  # get "manifest" => "rails/pwa#manifest", as: :pwa_manifest
  # get "service-worker" => "rails/pwa#service_worker", as: :pwa_service_worker

  root "home#index"

  # RSS Feeds
  get "feed", to: "feeds#index", defaults: { format: :xml }
  get "feed/places", to: "feeds#places", defaults: { format: :xml }
  get "feed/:category", to: "feeds#category", defaults: { format: :xml }

  # Mekan detay sayfası
  get "places/:id", to: "places#show", as: :place

  # Külliyat
  get "kulliyat", to: "kulliyat#index", as: :kulliyat

  # Mekan öner
  get "suggest", to: "suggest#index", as: :suggest
  post "suggest", to: "suggest#create"
  get "suggest/success", to: "suggest#success", as: :suggest_success

  # Hakkında
  get "about", to: "about#index", as: :about

  # Auth
  get "login", to: "auth#login", as: :login
  get "register", to: "auth#register", as: :register
  post "login", to: "auth#create_session"
  post "register", to: "auth#create_user"
  delete "logout", to: "auth#logout", as: :logout
  get "email-sent", to: "auth#email_sent", as: :email_sent
  get "verify-email", to: "auth#verify_email", as: :verify_email

  # Şifre sıfırlama
  get "forgot-password", to: "password_resets#new", as: :forgot_password
  post "forgot-password", to: "password_resets#create"
  get "reset-password", to: "password_resets#edit", as: :reset_password
  patch "reset-password", to: "password_resets#update"

  # Katkılar
  post "contributions", to: "contributions#create"

  # Arama
  get "search", to: "search#index", as: :search

  # API (AJAX arama)
  namespace :api do
    get "books/search", to: "search#books"
    get "media/search", to: "search#media"
  end

  # Kayıtlı
  get "saved", to: "saved#index", as: :saved
  post "saved/:place_id", to: "saved#create", as: :save_place
  delete "saved/:place_id", to: "saved#destroy", as: :unsave_place

  # Profil
  get "profile", to: "profile#index", as: :profile
  get "profile/edit", to: "profile#edit", as: :edit_profile
  patch "profile", to: "profile#update"
  get "profile/account", to: "profile#account", as: :account_settings
  patch "profile/account", to: "profile#update_account"
  delete "profile", to: "profile#destroy", as: :delete_account
  get "profile/export", to: "profile#export", as: :export_data

  # Public profil (/u/username)
  get "u/:id", to: "users#show", as: :user_profile

  # Marka Kiti
  get "brand", to: "brand#index", as: :brand

  # İletişim
  get "contact", to: "contact#index", as: :contact
  post "contact", to: "contact#create"

  # Yasal sayfalar
  get "privacy", to: "legal#privacy", as: :privacy
  get "terms", to: "legal#terms", as: :terms
  get "guidelines", to: "legal#guidelines", as: :guidelines
  get "faq", to: "legal#faq", as: :faq

  # Admin Panel
  get "admin/login", to: "admin/sessions#new", as: :admin_login
  post "admin/login", to: "admin/sessions#create"

  namespace :admin do
    root to: "dashboard#index"
    post "enrich/:id", to: "dashboard#enrich_place", as: :enrich_place
    post "enrich_all", to: "dashboard#enrich_all", as: :enrich_all
    get "enrichment", to: "dashboard#enrichment", as: :enrichment
    post "enrichment/apply", to: "dashboard#apply_enrichment", as: :apply_enrichment
    post "enrichment/add_media", to: "dashboard#add_enrichment_media", as: :add_enrichment_media
    post "enrichment/add_image", to: "dashboard#add_enrichment_image", as: :add_enrichment_image
    resources :places, only: [:index, :edit, :update, :destroy] do
      member do
        patch :approve
        patch :reject
        post :remove_image
        post :set_hero
      end
    end
    resources :contributions, only: [:index] do
      member do
        patch :approve
        patch :reject
      end
    end
    resources :users, only: [:index] do
      member do
        patch :update_role
      end
    end
    resources :categories, only: [:index, :create, :update, :destroy]
    resources :books, only: [:index, :new, :create, :destroy] do
      collection do
        get :search_api
      end
    end
    resources :media, only: [:index, :new, :create, :destroy]
    resources :authors, only: [:index, :create, :destroy]
  end

  # Yazar/Mimar detay
  get "authors/:id", to: "authors#show", as: :author_detail

  # Şehir ve Kategori (SEO)
  get "cities", to: "cities#index", as: :cities
  get "cities/:id", to: "cities#show", as: :city
  get "categories/:id", to: "categories#show", as: :category_page

  # 404 (Active Storage ve Rails internal path'leri hariç)
  match "*path", to: "errors#not_found", via: :all, constraints: ->(req) { !req.path.start_with?("/rails/") }
end
