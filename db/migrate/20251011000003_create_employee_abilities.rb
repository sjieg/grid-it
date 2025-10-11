class CreateEmployeeAbilities < ActiveRecord::Migration[8.1]
  def change
    create_table :employee_abilities do |t|
      t.references :employee, null: false, foreign_key: true
      t.references :ability, null: false, foreign_key: true

      t.timestamps
    end

    add_index :employee_abilities, [:employee_id, :ability_id], unique: true
  end
end
