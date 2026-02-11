import * as functions from 'firebase-functions';
import * as admin from 'firebase-admin';
import { verifyWebhookSignature } from './webhookVerification';
import { handleWebhookEvent } from './webhookHandlers';

if (!admin.apps.length) {
  admin.initializeApp();
}


// Main Webhook Handler
export const aeropayWebhook = functions.https.onRequest(async (req, res): Promise<void> => {
  console.log("🚀 FORCED DEPLOY: Version 2.0");
  // 1. Validate Method
  if (req.method !== "POST") {
    res.status(405).send("Method Not Allowed");
    return;
  }

  // 2. Get Signing Key
  const signingKey = functions.config().aeropay?.signing_key;
  if (!signingKey) {
    console.error("Missing Aeropay Signing Key");
    res.status(500).send("Server Configuration Error");
    return;
  }

  // 3. Verify Signature
  const signature = req.headers['x-aeropay-signature'] as string ||
    req.headers['x-signature'] as string ||
    req.headers['signature'] as string;

  if (!signature) {
    console.error('Missing webhook signature');
    res.status(401).send('Missing signature');
    return;
  }

  // Get raw body for signature verification
  // IMPORTANT: Cloud Functions for Firebase provides `req.rawBody` as a Buffer
  // We must use this exact buffer for signature verification
  const rawBody = (req as any).rawBody;

  if (!rawBody) {
    console.error('Missing rawBody. Ensure this is a Cloud Function (v2 or v1 onRequest).');
    res.status(500).send('Server Error: Missing rawBody');
    return;
  }

  const rawBodyString = rawBody.toString('utf8');

  // Verify webhook signature
  if (!verifyWebhookSignature(rawBodyString, signature, signingKey)) {
    console.error('Invalid webhook signature');
    res.status(401).send('Invalid signature');
    return;
  }

  try {
    const payload = JSON.parse(rawBodyString);
    console.log(`Received Event: ${payload.type || payload.event_type || payload.topic}`, payload);

    // Handle events
    await handleWebhookEvent(payload);

    res.status(200).send({ success: true });
    return;
  } catch (error) {
    console.error("Error processing webhook:", error);
    res.status(500).send("Internal Error");
    return;
  }
});