# 로그인 횟수와 최근 접속 시각/IP 기록
module SignInTrackable
  extend ActiveSupport::Concern

  def track_sign_in!(ip_address)
    now = Time.current

    update_columns(
      last_sign_in_at: current_sign_in_at || now,
      last_sign_in_ip: current_sign_in_ip || ip_address,
      current_sign_in_at: now,
      current_sign_in_ip: ip_address,
      sign_in_count: sign_in_count.to_i + 1
    )
  end
end
