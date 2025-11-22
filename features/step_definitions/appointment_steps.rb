Given(/^"(.+)" adlı bir hasta kayıtlıdır$/) do |name|
  @patient = Patient.create!(name: name, email: "test@example.com")
end

Given(/^"(.+)" branşında "(.+)" adlı bir doktor vardır$/) do |branch, name|
  @doctor = Doctor.create!(name: name, branch: branch)
end

When(/^Ayşe 22 Kasım 2025 günü saat 10:00 için randevu oluşturur$/) do
  @appointment_time = Time.zone.parse("2025-11-22 10:00")
  @appointment = Appointment.create!(
    patient: @patient,
    doctor: @doctor,
    date: @appointment_time,
    status: "scheduled"
  )
end

Then(/^randevu başarıyla kaydedilmiş olmalıdır$/) do
  expect(@appointment).to be_persisted
end

Then(/^doktorun 10:00 slotu artık müsait olmamalıdır$/) do
  again = Appointment.new(
    patient: @patient,
    doctor: @doctor,
    date: @appointment_time,
    status: "scheduled"
  )
  expect(again).not_to be_valid
end
