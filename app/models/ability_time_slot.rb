class AbilityTimeSlot < ApplicationRecord
  belongs_to :schedule
  belongs_to :ability
  has_many :shifts, dependent: :destroy
  has_many :employees, through: :shifts

  delegate :restaurant, to: :schedule

  validates :start_datetime, presence: true
  validates :end_datetime, presence: true
  validates :ability_ratio, presence: true,
            numericality: { greater_than: 0, less_than_or_equal_to: 1 }
  validate :end_datetime_after_start_datetime

  scope :for_date_range, ->(start_date, end_date) {
    where("start_datetime >= ? AND end_datetime <= ?", start_date, end_date)
  }

  scope :overlapping, ->(start_time, end_time) {
    where("start_datetime < ? AND end_datetime > ?", end_time, start_time)
  }

  # Check if this time slot is fully staffed
  def fully_staffed?
    shifts.count >= required_employee_count
  end

  # Calculate required number of employees based on ability_ratio
  # This would typically be used in combination with other slots
  def required_employee_count
    (ability_ratio * 1).ceil # Base calculation, adjust as needed
  end

  private

  def end_datetime_after_start_datetime
    return if end_datetime.blank? || start_datetime.blank?

    if end_datetime <= start_datetime
      errors.add(:end_datetime, "must be after the start datetime")
    end
  end
end
