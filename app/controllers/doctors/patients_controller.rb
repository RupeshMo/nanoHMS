class Doctors::PatientsController < ApplicationController

  before_action :authenticate_user!
  before_action :require_doctor
  def index
    @patients = Patient.all
  end

  def show
  end

  private

  def require_doctor
    if !current_user.doctor?
      redirect_to "/", alert: "Access Denied"
    end
  end
end
