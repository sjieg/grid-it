class CreateAbilityTimeSlots < ActiveRecord::Migration[8.1]
  def change
    create_table :ability_time_slots do |t|
      t.references :schedule, null: false, foreign_key: true
      t.references :ability, null: false, foreign_key: true
      t.references :restaurant, null: false, foreign_key: true
      t.decimal :ability_ratio, precision: 3, scale: 2, null: false, default: 1.0
      t.datetime :start_datetime, null: false
      t.datetime :end_datetime, null: false

      t.timestamps
    end

    add_index :ability_time_slots, [ :schedule_id, :ability_id, :start_datetime ], name: 'index_ability_time_slots_on_schedule_ability_start'
    add_index :ability_time_slots, :start_datetime
    add_index :ability_time_slots, :end_datetime
  end
end
