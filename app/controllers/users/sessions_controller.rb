class Users::SessionsController < ApplicationController
  layout 'user/login'

  before_action :redirect_if_authenticated, only: [:new, :create]
  rate_limit to: 10, within: 3.minutes, only: :create,
             with: -> { redirect_to new_user_session_path, alert: t("authentication.rate_limited") }

  def new
  end

  def create
    credentials = params.expect(user: [:email, :password, :remember_me])

    if (user = User.authenticate_by(email: credentials[:email].to_s, password: credentials[:password].to_s))
      start_new_session_for user, remember_me: credentials[:remember_me] == "1"
      redirect_to after_authentication_url, notice: t("authentication.signed_in")
    else
      flash.now[:alert] = t("authentication.invalid")
      render :new, status: :unprocessable_entity
    end
  end

  def destroy
    terminate_session
    redirect_to root_path, notice: t("authentication.signed_out"), status: :see_other
  end
end
