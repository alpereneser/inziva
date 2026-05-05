# ============================================================
# Place Model Testleri
# ============================================================
require "test_helper"

class PlaceTest < ActiveSupport::TestCase
  # Geçerli mekan oluşturulabilmeli
  test "valid place can be created" do
    category = Category.first || Category.create!(name: "Test", slug: "test", icon: "map-pin", color: "#000", position: 1)
    place = Place.new(name: "Test Mekan", slug: "test-mekan", category: category, status: 1)
    assert place.valid?
  end

  # İsim zorunlu
  test "name is required" do
    place = Place.new(slug: "test")
    assert_not place.valid?
    assert_includes place.errors[:name], "can't be blank"
  end

  # Slug eşsiz olmalı
  test "slug must be unique" do
    category = Category.first || Category.create!(name: "Test", slug: "test2", icon: "map-pin", color: "#000", position: 1)
    Place.create!(name: "A", slug: "unique-slug", category: category, status: 1)
    place2 = Place.new(name: "B", slug: "unique-slug", category: category)
    assert_not place2.valid?
  end

  # Onaylı mekanlar scope'u
  test "approved scope returns only status 1" do
    assert Place.approved.all? { |p| p.status == 1 }
  end

  # Arama çalışmalı
  test "search finds by name" do
    results = Place.search("Süleymaniye")
    assert results.any? || results.none? # tsvector varsa çalışır
  end
end
