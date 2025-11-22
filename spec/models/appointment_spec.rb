require 'rails_helper'

RSpec.describe Appointment, type: :model do
  let(:patient) { Patient.create!(name: "Test Patient", email: "test@example.com") }
  let(:doctor)  { Doctor.create!(name: "Test Doctor", branch: "Kardiyoloji") }
  let(:date)    { Time.zone.parse("2025-11-22 10:00") }

  it "valid bir randevu oluşturur" do
    appointment = Appointment.new(
      patient: patient,
      doctor: doctor,
      date: date,
      status: "scheduled"
    )

    expect(appointment).to be_valid
  end

  it "aynı doktora aynı saatte ikinci randevuya izin vermez" do
    Appointment.create!(
      patient: patient,
      doctor: doctor,
      date: date,
      status: "scheduled"
    )

    appointment2 = Appointment.new(
      patient: patient,
      doctor: doctor,
      date: date,
      status: "scheduled"
    )

    expect(appointment2).not_to be_valid
  end
end
