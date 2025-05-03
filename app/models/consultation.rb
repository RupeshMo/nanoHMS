class Consultation < ApplicationRecord
  belongs_to :patient
  belongs_to :doctor
  has_many :tests

  accepts_nested_attributes_for :tests, allow_destroy: true

end
