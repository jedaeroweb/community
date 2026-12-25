class Users::OmniauthCallbacksController < ApplicationController
  # 외부 인증 제공자가 POST 로 돌아오는 경우(애플 등) CSRF 토큰이 없다. state 검증은 OmniAuth 가 한다.
  skip_before_action :verify_authenticity_token

  def create
    auth = request.env["omniauth.auth"]
    provider = AuthenticationProvider.find_by(name: auth&.provider)
    return failure if provider.nil?

    if (user = provider.user_authentications.find_by(uid: auth.uid)&.user)
      sign_in_and_redirect(user)
    elsif authenticated?
      redirect_to root_path
    else
      sign_up_and_redirect(auth, provider)
    end
  end

  def failure
    error = request.env["omniauth.error.type"]
    logger.warn("OmniAuth failure: #{error}") if error
    redirect_to new_user_session_path, alert: t("authentication.omniauth_failure")
  end

  # 설정되지 않은 제공자로 접근한 경우
  def passthru
    render plain: "Not found. Authentication passthru.", status: :not_found
  end

  private

  def sign_up_and_redirect(auth, provider)
    user = User.create_from_omniauth(auth)

    if user.persisted?
      UserAuthentication.create_from_omniauth(auth, user, provider)
      sign_in_and_redirect(user)
    else
      redirect_to new_user_registration_path, alert: user.errors.full_messages.first
    end
  end

  def sign_in_and_redirect(user)
    start_new_session_for user
    redirect_to after_authentication_url, notice: t("authentication.signed_in")
  end
end
