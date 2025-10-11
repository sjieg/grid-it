class Ability < ApplicationRecord
  has_many :employee_abilities, dependent: :destroy
  has_many :employees, through: :employee_abilities
  has_many :ability_time_slots, dependent: :destroy

  validates :name, presence: true, uniqueness: true
end
