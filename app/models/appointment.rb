class Appointment < ApplicationRecord
  belongs_to :patient
  belongs_to :doctor

  validates :date, presence: true
  validates :status, presence: true

  validate :doctor_cannot_have_two_appointments_same_time

  private

  def doctor_cannot_have_two_appointments_same_time
    return if doctor_id.blank? || date.blank?

    overlapping = Appointment.where(doctor_id: doctor_id, date: date)
    overlapping = overlapping.where.not(id: id) if persisted?

    if overlapping.exists?
      errors.add(:doctor_id, "aynı saatte ikinci randevu alamaz")
    end
  end
end
