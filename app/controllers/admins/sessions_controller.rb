require 'ipaddr'

class Admins::SessionsController < ApplicationController
  include AdminAuthentication

  layout 'admin/login'

  before_action :redirect_if_admin_authenticated, only: [:new, :create]
  rate_limit to: 10, within: 3.minutes, only: :create,
             with: -> { redirect_to new_admin_session_path, alert: t("authentication.rate_limited") }

  def new
  end

  def create
    credentials = params.expect(admin: [:email, :password, :remember_me])

    if (admin = Admin.authenticate_by(email: credentials[:email].to_s, password: credentials[:password].to_s))
      start_new_admin_session_for admin, remember_me: credentials[:remember_me] == "1"
      AdminLoginLog.create!(admin_id: admin.id, client_ip: IPAddr.new(request.remote_ip).to_i)
      redirect_to admin_root_path, notice: t("authentication.signed_in")
    else
      flash.now[:alert] = t("authentication.invalid")
      render :new, status: :unprocessable_entity
    end
  end

  def destroy
    terminate_admin_session
    redirect_to new_admin_session_path, notice: t("authentication.signed_out"), status: :see_other
  end

  private

  def redirect_if_admin_authenticated
    redirect_to admin_root_path if current_admin
  end
end
