class Doctors::DashboardController < Doctors::BaseController

  def show

  end

  def graph
    @patient_summary = Patient.where(doctor_id: current_user.doctor.id).group("DATE(created_at)").order("DATE(created_at)").count
  end



end
