Patient.destroy_all
Doctor.destroy_all
Appointment.destroy_all

p1 = Patient.create!(name: "Ayşe Yılmaz", email: "ayse@example.com")
p2 = Patient.create!(name: "Mehmet Demir", email: "mehmet@example.com")

d1 = Doctor.create!(name: "Dr. Ali",  branch: "Kardiyoloji")
d2 = Doctor.create!(name: "Dr. Elif", branch: "Dahiliye")

puts "Patients: #{Patient.count}, Doctors: #{Doctor.count}"
