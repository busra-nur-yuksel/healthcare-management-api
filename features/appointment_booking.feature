Feature: Appointment Booking
  In order to manage hospital appointments
  As a patient
  I want to book an appointment with an available doctor

  Scenario: Hasta uygun doktordan randevu alır
    Given "Ayşe Yılmaz" adlı bir hasta kayıtlıdır
    And "Kardiyoloji" branşında "Dr. Ali" adlı bir doktor vardır
    When Ayşe 22 Kasım 2025 günü saat 10:00 için randevu oluşturur
    Then randevu başarıyla kaydedilmiş olmalıdır
    And doktorun 10:00 slotu artık müsait olmamalıdır
