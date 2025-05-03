class Patient < ApplicationRecord
  enum patient_gender: { make: "male", female: "female", other: "other"}
  has_many :consultations
end
