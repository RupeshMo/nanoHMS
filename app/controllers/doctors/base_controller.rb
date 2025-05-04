class Doctors::BaseController < ApplicationController
  layout "dashboard"
  before_action :authenticate_user!
  before_action :require_doctor

  private

  def require_doctor
    if !current_user.doctor?
      redirect_to "/", alert: "Access Denied"
    end
  end
end