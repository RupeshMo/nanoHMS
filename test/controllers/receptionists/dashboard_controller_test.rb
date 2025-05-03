require "test_helper"

class Receptionists::DashboardControllerTest < ActionDispatch::IntegrationTest
  test "should get show" do
    get receptionists_dashboard_show_url
    assert_response :success
  end
end
