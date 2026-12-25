class Users::RegistrationsController < ApplicationController
  layout 'user/login'

  before_action :redirect_if_authenticated, only: [:new, :create]
  before_action :require_authentication, only: [:edit, :update, :destroy]
  before_action :set_user, only: [:edit, :update, :destroy]

  def new
    @user = User.new
  end

  def create
    @user = User.new(sign_up_params)

    if Rails.env.production? && !verify_turnstile
      flash.now[:alert] = "로봇 차단됨"
      return render :new, status: :unprocessable_entity
    end

    if @user.save
      start_new_session_for @user
      redirect_to after_authentication_url, notice: t("authentication.signed_up")
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
  end

  def update
    attributes = account_update_params
    current_password = attributes.delete(:current_password)
    # 새 비밀번호를 입력하지 않으면 기존 비밀번호를 유지한다
    attributes = attributes.except(:password, :password_confirmation) if attributes[:password].blank?

    if !@user.authenticate(current_password.to_s)
      @user.assign_attributes(attributes.slice(:name, :email))
      @user.errors.add(:base, t("authentication.current_password_invalid"))
      render :edit, status: :unprocessable_entity
    elsif @user.update(attributes)
      @user.sessions.where.not(id: Current.session.id).destroy_all if @user.saved_change_to_password_digest?
      redirect_to root_path, notice: t("authentication.account_updated")
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @user.destroy!
    terminate_session
    redirect_to root_path, notice: t("authentication.account_destroyed"), status: :see_other
  end

  private

  # 레이아웃이 쓰는 current_user 와 분리된 객체를 수정한다
  def set_user
    @user = User.find(current_user.id)
  end

  def sign_up_params
    params.require(:user).permit(:name, :email, :password, :password_confirmation, user_pictures_attributes: [:picture])
  end

  def account_update_params
    params.require(:user).permit(:name, :email, :password, :password_confirmation, :current_password, user_pictures_attributes: [:id, :picture])
  end
end
