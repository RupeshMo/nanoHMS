class CreateTests < ActiveRecord::Migration[7.2]
  def change
    create_table :tests do |t|
      t.references :consultation, null: false, foreign_key: true
      t.string :name
      t.string :status
      t.text :result

      t.timestamps
    end
  end
end
