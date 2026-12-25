require "test_helper"

class OmniauthTest < ActionDispatch::IntegrationTest
  setup do
    OmniAuth.config.test_mode = true
    AuthenticationProvider.create!(name: "github")
    OmniAuth.config.mock_auth[:github] = OmniAuth::AuthHash.new(
      provider: "github", uid: "42", info: { email: "gh@example.com", name: "깃헙" }, credentials: { token: "t" }
    )
  end

  teardown do
    OmniAuth.config.mock_auth.delete(:github)
    OmniAuth.config.test_mode = false
  end

  test "처음이면 가입하고 다음부터는 같은 회원으로 로그인한다" do
    assert_difference -> { User.count } => 1, -> { UserAuthentication.count } => 1, -> { Session.count } => 1 do
      sign_in_with_github
    end
    delete destroy_user_session_path

    assert_no_difference -> { User.count } do
      sign_in_with_github
    end
    assert_equal [User.find_by!(email: "gh@example.com")], Session.all.map(&:user)
  end

  test "이미 가입된 이메일이면 가입 페이지로 안내한다" do
    User.create!(email: "gh@example.com", password: "password")
    assert_no_difference -> { Session.count } do
      sign_in_with_github
    end
    assert_redirected_to new_user_registration_path
  end

  test "인증에 실패하면 로그인 페이지로 이동한다" do
    OmniAuth.config.mock_auth[:github] = :access_denied
    sign_in_with_github
    assert_redirected_to new_user_session_path
  end

  test "실제 제공자로 이동한다" do
    OmniAuth.config.test_mode = false
    { github: "github.com", facebook: "facebook.com", google_oauth2: "accounts.google.com" }.each do |provider, host|
      get "/users/auth/#{provider}"
      assert_response :redirect
      assert_includes URI(response.location).host, host
      assert_includes CGI.unescape(response.location), "/users/auth/#{provider}/callback"
    end
  end

  private

  def sign_in_with_github
    get user_github_omniauth_authorize_path
    follow_redirect!
  end
end
