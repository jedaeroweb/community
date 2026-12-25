# 관리자 인증. 회원 로그인과 별개의 쿠키와 세션을 사용한다.
module AdminAuthentication
  extend ActiveSupport::Concern

  included do
    helper_method :current_admin
  end

  private

  def current_admin
    resume_admin_session&.admin
  end

  def resume_admin_session
    Current.admin_session ||= find_admin_session_by_cookie
  end

  def find_admin_session_by_cookie
    return if cookies.signed[:admin_session_id].blank?

    admin_session = AdminSession.find_by(id: cookies.signed[:admin_session_id])
    return if admin_session.nil? || admin_session.expired?

    admin_session.tap(&:record_activity)
  end

  def start_new_admin_session_for(admin, remember_me: false)
    admin.admin_sessions.create!(ip_address: request.remote_ip, user_agent: request.user_agent, remember_me: remember_me).tap do |admin_session|
      admin.track_sign_in!(request.remote_ip)
      Current.admin_session = admin_session
      cookies.signed[:admin_session_id] = {
        value: admin_session.id, httponly: true, same_site: :lax,
        expires: (LoginSession::REMEMBER_FOR.from_now if remember_me)
      }.compact
    end
  end

  def terminate_admin_session
    resume_admin_session&.destroy
    Current.admin_session = nil
    cookies.delete(:admin_session_id)
    reset_session
  end
end
