module SessionTestHelper
  def sign_in_as(user, password: "password", remember_me: "0")
    post user_session_path, params: { user: { email: user.email, password: password, remember_me: remember_me } }
  end

  def sign_in_as_admin(admin, password: "password", remember_me: "0")
    post admin_session_path, params: { admin: { email: admin.email, password: password, remember_me: remember_me } }
  end
end

ActiveSupport.on_load(:action_dispatch_integration_test) { include SessionTestHelper }
