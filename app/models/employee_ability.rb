class EmployeeAbility < ApplicationRecord
  belongs_to :employee
  belongs_to :ability

  validates :employee_id, uniqueness: { scope: :ability_id }
end
