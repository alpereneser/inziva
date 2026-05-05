# ============================================================
# User Model Testleri
# ============================================================
require "test_helper"

class UserTest < ActiveSupport::TestCase
  # Geçerli kullanıcı oluşturulabilmeli
  test "valid user can be created" do
    user = User.new(name: "Test", username: "testuser99", email: "test99@test.com", password: "test1234")
    assert user.valid?
  end

  # İsim zorunlu
  test "name is required" do
    user = User.new(username: "x", email: "x@x.com", password: "12345678")
    assert_not user.valid?
  end

  # Username eşsiz
  test "username must be unique" do
    User.create!(name: "A", username: "uniqueuser", email: "a@a.com", password: "12345678")
    user2 = User.new(name: "B", username: "uniqueuser", email: "b@b.com", password: "12345678")
    assert_not user2.valid?
  end

  # Email eşsiz
  test "email must be unique" do
    User.create!(name: "A", username: "emailtest1", email: "same@email.com", password: "12345678")
    user2 = User.new(name: "B", username: "emailtest2", email: "same@email.com", password: "12345678")
    assert_not user2.valid?
  end

  # Username formatı
  test "username only allows lowercase and underscore" do
    user = User.new(name: "T", username: "UPPER", email: "u@u.com", password: "12345678")
    assert_not user.valid?
  end
end
