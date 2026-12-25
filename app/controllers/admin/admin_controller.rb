class Admin::AdminController < ApplicationController
  include AdminAuthentication

  #load_and_authorize_resource except: [:create]
  load_and_authorize_resource

  def initialize(*params)
    super(*params)
    before_init
  end

  def before_init
    #  @script='admin/application'
    # @contact_count=Contact.where(:confirm=>false).count
  end

  def current_ability
    @current_ability ||= AdminAbility.new(current_admin)
  end

  rescue_from CanCan::AccessDenied do |_exception|
    if current_admin
      render file: "#{Rails.root}/public/403.html", status: 403, layout: false
    else
      redirect_to new_admin_session_path
    end
  end

  def layout
    if params[:no_layout]
      false
    else
      if params[:popup]
        'admin/popup'
      else
        'admin/application'
      end
    end
  end
end
