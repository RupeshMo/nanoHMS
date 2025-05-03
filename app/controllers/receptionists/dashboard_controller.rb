class Receptionists::DashboardController < ApplicationController
  layout "dashboard"
  before_action :authenticate_user!
  before_action :require_receptionists

  def show
    # debugger
  end


  private
  def require_receptionists
    if !current_user.receptionist?
      redirect_to "/", alert: "Access Denied"
    end
  end
end
