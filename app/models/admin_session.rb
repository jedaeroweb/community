class AdminSession < ApplicationRecord
  include LoginSession

  # 로그인 유지를 선택하지 않은 관리자는 이 시간 동안 활동이 없으면 로그아웃
  IDLE_TIMEOUT = 1.day
  TOUCH_INTERVAL = 5.minutes

  belongs_to :admin

  def expired?
    super || (!remember_me? && updated_at < IDLE_TIMEOUT.ago)
  end

  def record_activity
    touch if updated_at < TOUCH_INTERVAL.ago
  end
end
