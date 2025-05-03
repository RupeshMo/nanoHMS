require "test_helper"

class Doctors::Patients::ConsultationsControllerTest < ActionDispatch::IntegrationTest
  test "should get index" do
    get doctors_patients_consultations_index_url
    assert_response :success
  end

  test "should get show" do
    get doctors_patients_consultations_show_url
    assert_response :success
  end
end
