class AddDoctorToPatients < ActiveRecord::Migration[7.2]
  def change
    add_column :patients, :doctor_id, :integer
  end
end
