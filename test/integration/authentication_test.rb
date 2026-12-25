require "test_helper"

class AuthenticationTest < ActionDispatch::IntegrationTest
  include ActionMailer::TestHelper
  include ActiveJob::TestHelper

  setup do
    @user = User.create!(email: "user@example.com", password: "password", name: "회원")
  end

  test "Devise 가 만든 비밀번호 해시로 로그인할 수 있다" do
    # Devise 5.0.4 (stretches 12, pepper 없음) 의 해시 형식
    @user.update_column(:password_digest, BCrypt::Password.create("old-password", cost: 12).to_s)
    sign_in_as @user, password: "old-password"
    assert_redirected_to root_path
    follow_redirect!
    assert_select "#p_logout"
  end

  test "이메일의 대소문자와 공백은 무시한다" do
    post user_session_path, params: { user: { email: " USER@example.com ", password: "password", remember_me: "0" } }
    assert_redirected_to root_path
  end

  test "비밀번호가 틀리면 로그인되지 않는다" do
    assert_no_difference -> { Session.count } do
      sign_in_as @user, password: "wrong-password"
    end
    assert_response :unprocessable_entity
    assert_select "#message-alert", I18n.t("authentication.invalid")
  end

  test "로그인하면 접속 기록이 남는다" do
    sign_in_as @user
    @user.reload
    assert_equal 1, @user.sign_in_count
    assert_equal "127.0.0.1", @user.current_sign_in_ip
    assert_not_nil @user.last_sign_in_at
  end

  test "로그인이 필요한 페이지는 로그인 후 원래 페이지로 돌아온다" do
    get new_talk_path
    assert_redirected_to new_user_session_path
    sign_in_as @user
    assert_redirected_to new_talk_path
  end

  test "로그인 유지를 선택한 경우에만 쿠키에 만료일이 있고 4주 뒤 만료된다" do
    sign_in_as @user
    assert_no_match(/session_id=[^;]+;[^\n]*expires/i, session_cookie)
    delete destroy_user_session_path

    sign_in_as @user, remember_me: "1"
    assert_match(/expires/i, session_cookie)
    assert_not @user.sessions.last.expired?
    travel 29.days
    assert @user.sessions.last.expired?
  end

  test "마이페이지는 로그인이 필요하다" do
    get mypage_path
    assert_redirected_to new_user_session_path
    sign_in_as @user
    follow_redirect!
    assert_response :success
  end

  test "로그아웃하면 세션이 삭제된다" do
    sign_in_as @user
    delete destroy_user_session_path
    assert_redirected_to root_path
    assert_equal 0, @user.sessions.count
    get new_talk_path
    assert_redirected_to new_user_session_path
  end

  test "회원가입하면 바로 로그인된다" do
    get new_user_registration_path
    assert_response :success
    assert_difference -> { User.count } do
      post user_registration_path, params: { user: { email: "new@example.com", password: "password", password_confirmation: "password", name: "" } }
    end
    assert_redirected_to root_path
    get new_talk_path
    assert_response :success
  end

  test "잘못된 회원가입은 거부된다" do
    [{ email: "user@example.com" }, { password: "short", password_confirmation: "short" },
     { password: "", password_confirmation: "" }, { password_confirmation: "different" }].each do |invalid|
      params = { email: "new@example.com", password: "password", password_confirmation: "password" }.merge(invalid)
      assert_no_difference -> { User.count }, invalid.inspect do
        post user_registration_path, params: { user: params }
      end
      assert_response :unprocessable_entity
      assert_select ".auth-error", 1, invalid.inspect
    end
  end

  test "사진을 첨부해 가입할 수 있고 오류는 한 번만 표시된다" do
    photo = -> { fixture_file_upload(Rails.root.join("public/images/users/01.jpg"), "image/jpeg") }
    params = { email: "photo@example.com", password: "password", password_confirmation: "password" }

    post user_registration_path, params: { user: params.merge(password_confirmation: "different", user_pictures_attributes: { "0" => { picture: photo.call } }) }
    assert_response :unprocessable_entity
    assert_select ".auth-error", 1
    assert_select ".auth-card .alert", 0

    post user_registration_path, params: { user: params.merge(user_pictures_attributes: { "0" => { picture: photo.call } }) }
    assert_redirected_to root_path
    user = User.find_by!(email: "photo@example.com")
    assert_equal 1, user.reload.user_pictures_count
  ensure
    user&.user_pictures&.each(&:remove_picture!)
  end

  test "회원정보 수정은 현재 비밀번호가 필요하다" do
    sign_in_as @user
    get edit_user_registration_path
    assert_response :success

    put user_registration_path, params: { user: { name: "변경", current_password: "wrong" } }
    assert_response :unprocessable_entity
    assert_equal "회원", @user.reload.name

    put user_registration_path, params: { user: { name: "변경", current_password: "password" } }
    assert_redirected_to root_path
    assert_equal "변경", @user.reload.name
    assert @user.authenticate("password")
  end

  test "비로그인 상태로 회원정보를 수정하거나 탈퇴할 수 없다" do
    get edit_user_registration_path
    assert_redirected_to new_user_session_path
    assert_no_difference -> { User.count } do
      delete user_registration_path
    end
    assert_redirected_to new_user_session_path
  end

  test "메일 링크로 비밀번호를 재설정하고 기존 세션은 끊긴다" do
    @user.sessions.create!
    perform_enqueued_jobs do
      post user_password_path, params: { user: { email: @user.email } }
    end
    mail = ActionMailer::Base.deliveries.last
    assert_equal [@user.email], mail.to
    token = mail.text_part.decoded[/token=(\S+)/, 1]

    get edit_user_password_path(token: CGI.unescape(token))
    assert_response :success
    put user_password_path, params: { token: CGI.unescape(token), user: { password: "", password_confirmation: "" } }
    assert_response :unprocessable_entity
    put user_password_path, params: { token: CGI.unescape(token), user: { password: "new-password", password_confirmation: "new-password" } }
    assert_redirected_to new_user_session_path
    assert @user.reload.authenticate("new-password")
    assert_equal 0, @user.sessions.count

    # 사용한 링크는 다시 쓸 수 없다
    get edit_user_password_path(token: CGI.unescape(token))
    assert_redirected_to new_user_password_path
  end

  test "없는 이메일도 같은 안내를 보여주고 메일은 보내지 않는다" do
    assert_no_enqueued_emails do
      post user_password_path, params: { user: { email: "nobody@example.com" } }
    end
    assert_redirected_to root_path
  end

  private

  def session_cookie
    Array(response.headers["Set-Cookie"]).flat_map { |c| c.split("\n") }.find { |c| c.start_with?("session_id=") }
  end
end
