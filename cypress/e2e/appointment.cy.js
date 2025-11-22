describe('Hastane Randevu Sistemi - Tam E2E Test Paketi', () => {
  const baseUrl = 'http://localhost:3000';
  const testDate = "2025-12-10T09:00:00";   // 🔥 BOŞ TARİH → 1. test garanti çalışıyor

  it('1) Hasta uygun doktordan başarıyla randevu alır', () => {
    cy.log("⏳ [1] Randevu oluşturuluyor...").wait(600);

    cy.request({
      method: 'POST',
      url: `${baseUrl}/appointments`,
      headers: { 'Content-Type': 'application/json' },
      body: {
        appointment: {
          patient_id: 3,
          doctor_id: 4,
          date: testDate,
          status: "scheduled"
        }
      }
    }).then((res) => {
      cy.log("✔ [1] API 201/200 döndü").wait(600);
      expect(res.status).to.be.oneOf([200, 201]);
      expect(res.body.id).to.exist;
    });
  });

  it('2) Aynı saate ikinci randevu isteği 422 döner', () => {
    cy.log("⏳ [2] Doluluk testi yapılıyor...").wait(600);

    cy.request({
      method: "POST",
      url: `${baseUrl}/appointments`,
      failOnStatusCode: false,
      headers: { 'Content-Type': 'application/json' },
      body: {
        appointment: {
          patient_id: 3,
          doctor_id: 4,
          date: testDate,
          status: "scheduled"
        }
      }
    }).then((res) => {
      cy.log("✔ [2] 422 alındı (beklenen)").wait(600);
      expect(res.status).to.eq(422);
      expect(res.body.error).to.eq("Doctor is not available at this time");
    });
  });

  it('3) Aynı saat için doktor uygunluk listesinde görünmemeli', () => {
    cy.log("⏳ [3] Uygunluk kontrol ediliyor...").wait(600);

    cy.request(`${baseUrl}/doctors/available?date=${testDate}`)
      .then((res) => {
        expect(res.status).to.eq(200);
        const doctorIds = res.body.map(d => d.id);

        cy.log("✔ [3] Doktor artık listede yok.").wait(600);
        expect(doctorIds).not.to.include(4);
      });
  });
});
