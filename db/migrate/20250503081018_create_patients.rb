class CreatePatients < ActiveRecord::Migration[7.2]
  def change
    create_table :patients do |t|
      t.string :patient_name
      t.string :patient_email
      t.string :patient_mobile
      t.text :patient_address
      t.string :patient_gender
      t.date :patient_dob
      t.integer :patient_age
      t.decimal :registration_fee

      t.timestamps
    end
    add_index :patients, :patient_email, unique: true
  end
end
