# 글 상세 페이지의 조회를 기록한다.
#
#   class TalksController < ApplicationController
#     include RecordsImpressions   # show 에서 @talk 의 조회를 기록
#   end
module RecordsImpressions
  extend ActiveSupport::Concern

  BOT_USER_AGENT = /(?<!cu)bot|crawl|spider|slurp|yeti|daum|facebookexternalhit|preview|headless|lighthouse|curl|wget|python|java\/|okhttp|go-http-client/i

  included do
    after_action :record_impression, only: :show
  end

  private

  def record_impression
    return unless request.get? && response.successful?
    return if request.user_agent.blank? || request.user_agent.match?(BOT_USER_AGENT)

    # 조회 기록에 실패해도 글은 보여준다
    Rails.error.handle(ActiveRecord::ActiveRecordError) do
      impressionable = instance_variable_get("@#{controller_name.singularize}")
      impressionable.impressions.create!(
        user_id: current_user&.id,
        controller_name: controller_name,
        action_name: action_name,
        request_hash: Digest::SHA256.hexdigest(request.request_id),
        session_hash: (Digest::SHA256.hexdigest(session.id.to_s) if session.id),
        ip_address: request.remote_ip,
        referrer: request.referer,
        params: request.filtered_parameters.except("controller", "action", "id", "format")
      )
    end
  end
end
