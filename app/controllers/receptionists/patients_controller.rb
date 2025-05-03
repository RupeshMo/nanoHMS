class Receptionists::PatientsController < ApplicationController
  layout "dashboard"
  before_action :authenticate_user!
  before_action :require_receptionists

 # app/controllers/receptionists/patients_controller.rb
def index
  @patients = Patient.all
  respond_to do |format|
    format.html do
      if turbo_frame_request?
        render partial: "receptionists/patients/index", locals: { patients: @patients }
      else
        render :index
      end
    end
  end
end

def new
  @patient = Patient.new
  respond_to do |format|
    format.html do
      if turbo_frame_request?
        render partial: "receptionists/patients/new", locals: { patient: @patient }
      else
        render :new
      end
    end
  end
end


  def create
    @patient = Patient.new(patient_params)
    if @patient.save
      redirect_to receptionists_patients_path, notice: "Patient registered successfully."
    else
      render :new
    end
  end

  def edit
    @patient = Patient.find(params[:id])
  end

  def update
    @patient = Patient.find(params[:id])
    if @patient.update(patient_params)
      redirect_to receptionists_patients_path, notice: "Patient updated successfully."
    else
      render :edit
    end
  end

  def destroy
    @patient = Patient.find(params[:id])
    @patient.destroy
    redirect_to receptionists_patients_path, notice: "Patient deleted."
  end

  private

  def patient_params
    params.require(:patient).permit(:patient_name, :patient_email, :patient_mobile, :patient_address, :patient_gender, :patient_dob, :patient_age, :registration_fee)
  end

  
  private
  def require_receptionists
    if !current_user.receptionist?
      redirect_to "/", alert: "Access Denied"
    end
  end
end
