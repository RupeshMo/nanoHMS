class Doctors::PatientsController < Doctors::BaseController

  def index
    @patients = Patient.all
  end

  def show
  end

  private

end
