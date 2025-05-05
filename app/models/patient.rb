class Patient < ApplicationRecord
  enum patient_gender: { male: "male", female: "female", other: "other"}
  validates :patient_name, presence: true, length: { maximum: 255 }
  validates :patient_email, presence: true, uniqueness: true, format: { with: URI::MailTo::EMAIL_REGEXP }
  validates :patient_mobile, presence: true, length: { is: 10 }, numericality: { only_integer: true }
  validates :patient_address, presence: true
  validates :patient_gender, presence: true, inclusion: { in: patient_genders.keys }
  validates :patient_dob, presence: true
  validates :patient_age, presence: true, numericality: { only_integer: true, greater_than_or_equal_to: 0 }
  validates :registration_fee, numericality: { greater_than_or_equal_to: 0.0 }, allow_nil: true
  validates :doctor_id, presence: true

  
  has_many :consultations, dependent: :destroy
  belongs_to :doctor
end
