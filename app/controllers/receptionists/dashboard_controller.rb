class Receptionists::DashboardController < Receptionists::BaseController


  def show
    
  end

  def new
    @announcement = Announcement.new
  end

  def announce
    @announcement = Announcement.create!(announcement_params)
    
    respond_to do |format|
      format.turbo_stream
      format.html { redirect_to receptionists_dashboard_show_path }
    end
  end
  

  def doctors
    @doctors = Doctor.all
  end


  def announcement_params
    params.require(:announcement).permit(:message, :title)
  end

end
