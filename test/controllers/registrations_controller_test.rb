require "test_helper"

class RegistrationsControllerTest < ActionDispatch::IntegrationTest
  test "should get new" do
    get new_registration_url

    assert_response :success
  end

  test "should create user" do
    assert_difference("User.count", 1) do
      post registrations_url, params: {
        user: {
          first_name: "Vahram",
          last_name: "Tsaturyan",
          country: "AM",
          country_code: 374,
          phone: "99123456",
          email_address: "vahram@example.com",
          password: "Password1!",
          terms_accepted: "1"
        }
      }
    end

    assert_redirected_to root_url
  end

  test "should not create user with invalid data" do
    assert_no_difference("User.count") do
      post registrations_url, params: {
        user: {
          first_name: "Va",
          last_name: "Ts",
          country: "AM",
          country_code: "abc",
          phone: "99123456",
          email_address: "wrong-email",
          password: "password",
          terms_accepted: "0"
        }
      }
    end

    assert_response :unprocessable_entity
  end
end
