const { defineConfig } = require("cypress");

module.exports = defineConfig({
  e2e: {
    baseUrl: "http://localhost:3000",
    video: true,                  // 🎥 Video kaydı aktif
    screenshotOnRunFailure: true, // ❗ Test fail olursa screenshot
    retries: 0,                   // İstersen artırılabilir
    setupNodeEvents(on, config) {
      // event listeners buraya (gerekirse)
    },
  },
});
