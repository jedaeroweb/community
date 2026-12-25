# 회원(Session)과 관리자(AdminSession) 로그인 세션의 공통 동작
module LoginSession
  extend ActiveSupport::Concern

  REMEMBER_FOR = 4.weeks

  included do
    before_validation { self.user_agent = user_agent&.truncate(255) }
  end

  def expired?
    remember_me? && created_at < REMEMBER_FOR.ago
  end
end
