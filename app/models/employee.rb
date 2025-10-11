class Employee < ApplicationRecord
  has_many :employee_abilities, dependent: :destroy
  has_many :abilities, through: :employee_abilities
  has_many :shifts, dependent: :destroy
  has_many :ability_time_slots, through: :shifts

  validates :name, presence: true
  validates :age, numericality: { greater_than: 0, allow_nil: true }
  validates :wage, numericality: { greater_than_or_equal_to: 0, allow_nil: true }
  validates :score, numericality: { greater_than_or_equal_to: 0, allow_nil: true }

  # Calculate cost effectiveness (score per wage unit)
  def cost_effectiveness
    return 0 if wage.nil? || wage.zero? || score.nil?
    score / wage
  end
end
