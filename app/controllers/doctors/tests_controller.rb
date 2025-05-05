class Doctors::TestsController < Doctors::BaseController
  
  def index
    @pending_tests = Test.where(status: 2)
  end

  
end
