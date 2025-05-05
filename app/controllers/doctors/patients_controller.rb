class Doctors::PatientsController < Doctors::BaseController

  def index
    @patients = Patient.where(doctor_id: current_user.doctor.id)
  end

  def show
    
  end

  private

end
