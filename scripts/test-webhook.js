const crypto = require("crypto");
// const fetch = require("node-fetch"); // Line removed or commented out
// 1. CONFIGURATION
const WEBHOOK_URL = "https://us-central1-treeblazz-680ae.cloudfunctions.net/aeropayWebhook"; // Your confirmed URL
const SIGNING_KEY = "6bf9dacc76049d750c3349932269623a29484f147e64eb9d54a818c58382d66c"; // Key from firebase functions:config:get

// 2. MOCK PAYLOAD (What Aeropay sends)
const mockPayload = {
  topic: "transaction_completed",
  data: {
    id: "12345",
    status: "complete",
    amount: "10.00",
    date: new Date().toISOString()
  },
  date: new Date().toISOString(),
  url: WEBHOOK_URL
};

// 3. GENERATE SIGNATURE (Mimic Aeropay's specific formatting)
// Aeropay requires spaces after colons and commas: { "key": "value", ... }
const payloadString = JSON.stringify(mockPayload)
  .replace(/":/g, '": ')
  .replace(/,/g, ', ');

const hmac = crypto.createHmac("sha256", SIGNING_KEY);
const signature = hmac.update(payloadString).digest("hex");

// 4. SEND REQUEST
console.log("🚀 Sending Test Webhook...");
console.log("Generated Signature:", signature);

fetch(WEBHOOK_URL, {
  method: "POST",
  headers: {
    "Content-Type": "application/json",
    "X-Aeropay-Signature": signature // The header Aeropay sends
  },
  body: payloadString // Send exact string that was signed
})
  .then(async (res) => {
    console.log(`\nStatus Code: ${res.status}`);
    const text = await res.text();
    console.log("Response:", text);

    if (res.status === 200) {
      console.log("✅ SUCCESS: Signature verified!");
    } else {
      console.log("❌ FAILED: Check your server logs.");
    }
  })
  .catch(err => console.error("Error:", err));