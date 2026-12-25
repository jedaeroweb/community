require "test_helper"

class AdminAuthenticationTest < ActionDispatch::IntegrationTest
  setup do
    @admin = Admin.create!(email: "admin@example.com", password: "password", name: "관리자")
  end

  test "비로그인 관리자 페이지는 관리자 로그인으로 이동한다" do
    get admin_root_path
    assert_redirected_to new_admin_session_path
    get new_admin_session_path
    assert_response :success
  end

  test "로그인하면 기록이 남고 로그아웃할 수 있다" do
    assert_difference -> { AdminLoginLog.count } do
      sign_in_as_admin @admin
    end
    assert_redirected_to admin_root_path
    get admin_root_path
    assert_response :success
    assert_select "#p_logout"

    delete destroy_admin_session_path
    assert_redirected_to new_admin_session_path
    get admin_root_path
    assert_redirected_to new_admin_session_path
  end

  test "비밀번호가 틀리면 로그인되지 않는다" do
    assert_no_difference [-> { AdminLoginLog.count }, -> { AdminSession.count }] do
      sign_in_as_admin @admin, password: "wrong"
    end
    assert_response :unprocessable_entity
  end

  test "회원 로그인으로 관리자 페이지에 들어갈 수 없다" do
    sign_in_as User.create!(email: "admin@example.com", password: "password")
    get admin_root_path
    assert_redirected_to new_admin_session_path
  end

  test "하루 동안 활동이 없으면 로그아웃되고 로그인 유지를 선택하면 유지된다" do
    sign_in_as_admin @admin
    travel 20.hours
    get admin_root_path
    assert_response :success
    travel 20.hours
    get admin_root_path
    assert_response :success
    travel 25.hours
    get admin_root_path
    assert_redirected_to new_admin_session_path

    sign_in_as_admin @admin, remember_me: "1"
    travel 2.days
    get admin_root_path
    assert_response :success
  end

  test "관리자 목록 페이지들이 열린다" do
    sign_in_as_admin @admin
    [admin_users_path, admin_blogs_path, admin_talks_path, admin_notices_path, admin_questions_path].each do |path|
      get path
      assert_response :success, path
    end
  end
end
