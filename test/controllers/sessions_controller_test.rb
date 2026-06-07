require "test_helper"

class SessionsControllerTest < ActionDispatch::IntegrationTest
  setup do
    @user = users(:one)
  end

  test "should get new" do
    get new_session_url

    assert_response :success
  end

  test "should login with valid credentials" do
    post session_url, params: {
      email_address: @user.email_address,
      password: "password"
    }

    assert_redirected_to root_url
  end

  test "should not login with invalid password" do
    post session_url, params: {
      email_address: @user.email_address,
      password: "wrong-password"
    }

    assert_response :unprocessable_entity
  end

  test "should logout" do
    post session_url, params: {
      email_address: @user.email_address,
      password: "password"
    }

    delete session_url

    assert_redirected_to root_url
  end
end
