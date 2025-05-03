require "test_helper"

class Doctors::DashboardControllerTest < ActionDispatch::IntegrationTest
  test "should get show" do
    get doctors_dashboard_show_url
    assert_response :success
  end
end
