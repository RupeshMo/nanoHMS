class Receptionists::PatientsController < Receptionists::BaseController

  def index
    @patients = Patient.all
  end

  def new
    @patient = Patient.new
  end


  def create
    @patient = Patient.new(patient_params)
    if @patient.save
      redirect_to receptionists_patients_path, notice: "Patient registered successfully."
    else
      render :new
    end
  end

  def show
    @patient = Patient.find(params[:id])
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
    params.require(:patient).permit(:patient_name, :patient_email, :patient_mobile, :patient_address, :patient_gender, :patient_dob, :patient_age, :registration_fee, :doctor_id)
  end

end
