class Receptionists::DashboardController < Receptionists::BaseController


  def show
    
  end

  def new
    @announcement = Announcement.new
  end

  def announce
    @announcement = Announcement.new(announcement_params)
    if @announcement.save
      redirect_to receptionists_dashboard_show_path, notice: "Announcement Sent!"
    else
      render :show, status: :unprocessible_entity
    end

  end

  def doctors
    @doctors = Doctor.all
  end


  def announcement_params
    params.require(:announcement).permit(:message, :title)
  end

end
