class AuthsController < ApplicationController

  def index
    if user_signed_in? && current_user.role == "receptionist"
      redirect_to receptionists_dashboard_show_path
    elsif user_signed_in? && current_user.role == "doctor"
      redirect_to doctors_dashboard_show_path
    end
  end
end