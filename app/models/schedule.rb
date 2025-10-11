class Schedule < ApplicationRecord
  belongs_to :restaurant
  has_many :ability_time_slots, dependent: :destroy
  has_many :shifts, through: :ability_time_slots

  validates :start_date, presence: true
  validates :end_date, presence: true
  validate :end_date_after_start_date

  private

  def end_date_after_start_date
    return if end_date.blank? || start_date.blank?

    if end_date < start_date
      errors.add(:end_date, "must be after the start date")
    end
  end
end

