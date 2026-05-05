# ============================================================
# Structured Data Helper — JSON-LD
# ============================================================
# Schema.org yapılandırılmış veri üretir.
# AI chatbot'lar ve arama motorları için optimize edilmiştir.
# ============================================================
module StructuredDataHelper
  def place_json_ld(place)
    data = {
      "@context": "https://schema.org",
      "@type": ["LandmarksOrHistoricalBuildings", "TouristAttraction"],
      "name": place.name,
      "description": place.description,
      "address": {
        "@type": "PostalAddress",
        "addressLocality": place.district,
        "addressRegion": place.city || "İstanbul",
        "addressCountry": "TR"
      },
      "geo": {
        "@type": "GeoCoordinates",
        "latitude": place.latitude,
        "longitude": place.longitude
      },
      "foundingDate": place.year,
      "url": "https://inziva.net/places/#{place.slug}",
      "isAccessibleForFree": true,
      "touristType": "Cultural tourism",
      "availableLanguage": "tr"
    }

    # Hero görsel
    if place.image_url.present?
      data[:image] = place.image_url
    end

    # Mimar bilgisi
    if place.architect.present?
      data[:architect] = { "@type": "Person", "name": place.architect }
    end

    # sameAs — Wikipedia ve Wikidata bağlantıları
    same_as = []
    same_as << "https://tr.wikipedia.org/wiki/#{place.name.gsub(' ', '_')}"
    data[:sameAs] = same_as

    # Kategori
    data[:additionalType] = case place.category&.slug
    when "camiler" then "https://schema.org/Mosque"
    when "tarihi" then "https://schema.org/LandmarksOrHistoricalBuildings"
    else "https://schema.org/TouristAttraction"
    end

    data.compact.to_json
  end

  def place_faq_json_ld(place)
    questions = []

    # Yapım yılı sorusu
    if place.year.present?
      questions << {
        "@type": "Question",
        "name": "#{place.name} ne zaman yapıldı?",
        "acceptedAnswer": {
          "@type": "Answer",
          "text": "#{place.name}, #{place.year} yılında#{place.architect.present? ? ' ' + place.architect + ' tarafından' : ''} inşa edilmiştir. #{place.district}, #{place.city || 'İstanbul'}'da yer almaktadır."
        }
      }
    end

    # Mimar sorusu
    if place.architect.present?
      questions << {
        "@type": "Question",
        "name": "#{place.name}'nın mimarı kimdir?",
        "acceptedAnswer": {
          "@type": "Answer",
          "text": "#{place.name}'nın mimarı #{place.architect}'dir.#{place.year.present? ? ' Yapı ' + place.year + ' yılında tamamlanmıştır.' : ''}"
        }
      }
    end

    # Konum sorusu
    questions << {
      "@type": "Question",
      "name": "#{place.name} nerede?",
      "acceptedAnswer": {
        "@type": "Answer",
        "text": "#{place.name}, #{place.district}, #{place.city || 'İstanbul'}'da yer almaktadır.#{place.latitude.present? ? ' Koordinatları: ' + place.latitude.to_s + ', ' + place.longitude.to_s : ''}"
      }
    }

    return nil if questions.empty?

    {
      "@context": "https://schema.org",
      "@type": "FAQPage",
      "mainEntity": questions
    }.to_json
  end

  def book_json_ld(book)
    {
      "@context": "https://schema.org",
      "@type": "Book",
      "name": book.title,
      "author": { "@type": "Person", "name": book.author.name },
      "publisher": book.publisher,
      "datePublished": book.year
    }.compact.to_json
  end

  def breadcrumb_json_ld(items)
    {
      "@context": "https://schema.org",
      "@type": "BreadcrumbList",
      "itemListElement": items.each_with_index.map { |item, i|
        { "@type": "ListItem", "position": i + 1, "name": item[:name], "item": item[:url] }
      }
    }.to_json
  end

  def organization_json_ld
    {
      "@context": "https://schema.org",
      "@type": "Organization",
      "name": "İnziva",
      "url": "https://inziva.net",
      "description": "Türkiye'deki tarihi mekanların külliyatını sunan bağımsız açık hava kütüphanesi.",
      "logo": "https://inziva.net/logos/inziva-beyaz-arkaplan-logo.png",
      "sameAs": [],
      "foundingDate": "2026",
      "knowsAbout": ["Osmanlı Mimarisi", "Türk-İslam Sanatı", "Tarihi Yapılar", "Kültürel Miras"]
    }.to_json
  end
end
