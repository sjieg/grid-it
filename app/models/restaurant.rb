class Restaurant < ApplicationRecord
  has_many :schedules, dependent: :destroy
  has_many :ability_time_slots, through: :schedules

  validates :name, presence: true
end
