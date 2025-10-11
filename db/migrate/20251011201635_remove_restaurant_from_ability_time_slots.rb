class RemoveRestaurantFromAbilityTimeSlots < ActiveRecord::Migration[8.1]
  def change
    remove_reference :ability_time_slots, :restaurant, null: false, foreign_key: true, index: true
  end
end
