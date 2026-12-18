class NoticesController < ApplicationController
  #impressionist :actions => [:show]
  before_action :set_notice, only: [:show]

  # GET /notices
  # GET /notices.json
  def index

    condition = {  enable: true }

    @notice_count = Notice.where(condition).count
    @notices = Notice.where(condition).page(params[:page]).per(params[:per_page].presence || 10).order('id desc')
  end

  # GET /notices/1
  # GET /notices/1.json
  def show
    set_article_meta(@notice, image: @notice.notice_picture&.picture&.url)
    @comment  = Comment.build_from(@notice, current_user, "")
  end

  private

  # Use callbacks to share common setup or constraints between actions.
  def set_notice
    @notice = Notice.find(params[:id])
  end
end
