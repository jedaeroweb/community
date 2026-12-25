class Users::PasswordsController < ApplicationController
  layout 'user/login'

  before_action :redirect_if_authenticated
  before_action :set_user_by_token, only: [:edit, :update]
  rate_limit to: 10, within: 3.minutes, only: :create,
             with: -> { redirect_to new_user_password_path, alert: t("authentication.rate_limited") }

  def new
  end

  def create
    if (user = User.find_by(email: params.expect(user: [:email])[:email].to_s))
      PasswordsMailer.reset(user).deliver_later
    end

    # 가입 여부가 드러나지 않도록 항상 같은 안내를 보여준다
    redirect_to root_path, notice: t("authentication.reset_instructions_sent")
  end

  def edit
  end

  def update
    attributes = params.expect(user: [:password, :password_confirmation])

    if attributes[:password].blank?
      @user.errors.add(:password, :blank)
      render :edit, status: :unprocessable_entity
    elsif @user.update(attributes)
      @user.sessions.destroy_all
      redirect_to new_user_session_path, notice: t("authentication.password_updated")
    else
      render :edit, status: :unprocessable_entity
    end
  end

  private

  def set_user_by_token
    @user = User.find_by_password_reset_token(params[:token].to_s)
    redirect_to new_user_password_path, alert: t("authentication.reset_token_invalid") unless @user
  end
end
