require "test_helper"

class UserTest < ActiveSupport::TestCase
  def valid_user
    User.new(
      first_name: "Vahram",
      last_name: "Tsaturyan",
      country: "AM",
      country_code: 374,
      phone: "99123456",
      email_address: "vahram#{SecureRandom.hex(4)}@example.com",
      password: "Password1!",
      terms_accepted: true
    )
  end

  test "valid user" do
    assert valid_user.valid?
  end

  test "first name must be longer than 3 characters" do
    user = valid_user
    user.first_name = "Va"

    assert_not user.valid?
    assert_includes user.errors[:first_name], "is too short (minimum is 4 characters)"
  end

  test "last name must be longer than 3 characters" do
    user = valid_user
    user.last_name = "Ts"

    assert_not user.valid?
    assert_includes user.errors[:last_name], "is too short (minimum is 4 characters)"
  end

  test "country code must be numeric" do
    user = valid_user
    user.country_code = nil

    assert_not user.valid?
    assert_includes user.errors[:country_code], "can't be blank"
  end

  test "email must have valid format" do
    user = valid_user
    user.email_address = "wrong-email"

    assert_not user.valid?
    assert_includes user.errors[:email_address], "is invalid"
  end

  test "password must include uppercase letter" do
    user = valid_user
    user.password = "password1!"

    assert_not user.valid?
    assert_includes user.errors[:password], "must include at least 1 capital letter"
  end

  test "password must include number" do
    user = valid_user
    user.password = "Password!"

    assert_not user.valid?
    assert_includes user.errors[:password], "must include at least 1 number"
  end

  test "password must include symbol" do
    user = valid_user
    user.password = "Password1"

    assert_not user.valid?
    assert_includes user.errors[:password], "must include at least 1 symbol"
  end

  test "terms must be accepted" do
    user = valid_user
    user.terms_accepted = false

    assert_not user.valid?
    assert_includes user.errors[:terms_accepted], "must be accepted"
  end
end
