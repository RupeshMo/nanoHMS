class User < ApplicationRecord
  # Include default devise modules. Others available are:
  # :confirmable, :lockable, :timeoutable, :trackable and :omniauthable
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable
  enum role: { receptionist: "receptionist", doctor: "doctor"}
  has_one :doctor, dependent: :destroy
  
  after_create :create_default_doctor

  private

  def create_default_doctor
    return unless doctor?
    create_doctor(consultation_fee: 500)
  end

end
