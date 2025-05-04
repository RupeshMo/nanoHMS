class Receptionists::BaseController < ApplicationController
  layout "dashboard"
  before_action :authenticate_user!
  before_action :require_receptionists

  private
  def require_receptionists
    if !current_user.receptionist?
      redirect_to "/", alert: "Access Denied"
    end
  end
end