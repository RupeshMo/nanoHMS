class Doctors::Patients::ConsultationsController < ApplicationController
  layout "dashboard"
  before_action :set_patient
  def index
  end

  def new
    @consultation = @patient.consultations.new
    @consultation.tests.build
  end

  def create
    debugger
    @consultation = @patient.consultations.build(consultation_params)
    @consultation.doctor_id = current_user.doctor.id;
    
    if @consultation.save
      redirect_to doctors_patient_consultation_path(@patient, @consultation), notice: 'Consultation was successfully created.'
    else
      debugger
      render :new
    end
  end

  def show
  end

  private
  def set_patient
    @patient = Patient.find(params[:patient_id])
  end

  def consultation_params
    params.require(:consultation).permit(:notes, :date, tests_attributes: [:name, :status, :result])
  end
end
