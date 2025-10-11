class Shift < ApplicationRecord
  belongs_to :ability_time_slot
  belongs_to :employee

  validates :ability_time_slot_id, uniqueness: { scope: :employee_id }
  validate :employee_has_required_ability

  delegate :start_datetime, :end_datetime, to: :ability_time_slot

  private

  def employee_has_required_ability
    return if employee.blank? || ability_time_slot.blank?

    unless employee.abilities.include?(ability_time_slot.ability)
      errors.add(:employee, "does not have the required ability: #{ability_time_slot.ability.name}")
    end
  end
end
