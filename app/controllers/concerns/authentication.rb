# 회원 인증. 공개 사이트이므로 로그인이 필요한 컨트롤러에서만
# before_action :require_authentication 을 지정한다.
module Authentication
  extend ActiveSupport::Concern

  included do
    helper_method :authenticated?, :current_user
  end

  private

  def authenticated?
    resume_session.present?
  end

  def current_user
    resume_session&.user
  end

  def require_authentication
    authenticated? || request_authentication
  end

  def redirect_if_authenticated
    redirect_to root_path, notice: t("authentication.already_authenticated") if authenticated?
  end

  def resume_session
    Current.session ||= find_session_by_cookie
  end

  def find_session_by_cookie
    return if cookies.signed[:session_id].blank?

    session_record = Session.find_by(id: cookies.signed[:session_id])
    session_record unless session_record&.expired?
  end

  def request_authentication
    respond_to do |format|
      format.html do
        # 로그인 후 GET 으로 돌아가므로 GET 요청만 기억한다
        session[:return_to_after_authenticating] = request.fullpath if request.get?
        redirect_to new_user_session_path, alert: t("authentication.unauthenticated")
      end
      format.any { head :unauthorized }
    end
  end

  def after_authentication_url
    session.delete(:return_to_after_authenticating) || root_path
  end

  def start_new_session_for(user, remember_me: false)
    user.sessions.create!(ip_address: request.remote_ip, user_agent: request.user_agent, remember_me: remember_me).tap do |session_record|
      user.track_sign_in!(request.remote_ip)
      Current.session = session_record
      cookies.signed[:session_id] = {
        value: session_record.id, httponly: true, same_site: :lax,
        expires: (LoginSession::REMEMBER_FOR.from_now if remember_me)
      }.compact
    end
  end

  def terminate_session
    resume_session&.destroy
    Current.session = nil
    cookies.delete(:session_id)
    reset_session
  end
end
