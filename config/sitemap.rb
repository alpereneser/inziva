# ============================================================
# İnziva.net — Sitemap Yapılandırması
# ============================================================
SitemapGenerator::Sitemap.default_host = "https://inziva.net"

SitemapGenerator::Sitemap.create do
  # Statik sayfalar
  add '/about', changefreq: 'monthly', priority: 0.6
  add '/kulliyat', changefreq: 'weekly', priority: 0.8
  add '/privacy', changefreq: 'yearly', priority: 0.3
  add '/terms', changefreq: 'yearly', priority: 0.3
  add '/faq', changefreq: 'monthly', priority: 0.4

  # Mekan sayfaları (en önemli)
  Place.approved.find_each do |place|
    add "/places/#{place.slug}", lastmod: place.updated_at, changefreq: 'weekly', priority: 0.9
  end

  # Kategori sayfaları
  Category.find_each do |cat|
    add "/categories/#{cat.slug}", changefreq: 'weekly', priority: 0.7
  end

  # Şehir sayfaları
  Place.approved.distinct.pluck(:city).compact.each do |city|
    add "/cities/#{city.parameterize}", changefreq: 'weekly', priority: 0.7
  end

  # Public profiller
  User.where(profile_completed: true).find_each do |user|
    add "/u/#{user.username}", changefreq: 'monthly', priority: 0.4
  end
end
