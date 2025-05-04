class Doctor < ApplicationRecord
  belongs_to :user
  has_many :patients
  has_many :consultations, dependent: :destroy
  validates :consultation_fee, presence: true, numericality: { greater_than: 0 }
  # validates :department, presence: true
end
