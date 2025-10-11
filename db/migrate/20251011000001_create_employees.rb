class CreateEmployees < ActiveRecord::Migration[8.1]
  def change
    create_table :employees do |t|
      t.string :name, null: false
      t.integer :age
      t.decimal :wage, precision: 10, scale: 2
      t.decimal :score, precision: 5, scale: 2

      t.timestamps
    end

    add_index :employees, :name
  end
end
