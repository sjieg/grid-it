class CreateShifts < ActiveRecord::Migration[8.1]
  def change
    create_table :shifts do |t|
      t.references :ability_time_slot, null: false, foreign_key: true
      t.references :employee, null: false, foreign_key: true

      t.timestamps
    end

    add_index :shifts, [:ability_time_slot_id, :employee_id], unique: true
  end
end
