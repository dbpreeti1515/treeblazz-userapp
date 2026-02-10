import * as functions from 'firebase-functions';
import * as express from 'express';
import * as cors from 'cors';
import { verifyWebhookSignature } from './webhookVerification';
import { handleWebhookEvent } from './webhookHandlers';

const app = express();
app.use(cors({ origin: true }));
app.use(express.raw({ type: 'application/json' })); // Important: use raw body for signature verification

/**
 * Aeropay Webhook Endpoint
 * 
 * Configure this URL in Aeropay Dashboard:
 * https://{region}-{project-id}.cloudfunctions.net/aeropayWebhook
 */
export const aeropayWebhook = functions.https.onRequest(async (req, res) => {
  // Only accept POST requests
  if (req.method !== 'POST') {
    return res.status(405).send('Method Not Allowed');
  }

  try {
    // Get webhook secret from environment variables
    const webhookSecret = functions.config().aeropay?.webhook_secret;
    if (!webhookSecret) {
      console.error('Webhook secret not configured');
      return res.status(500).send('Webhook secret not configured');
    }

    // Get signature from headers
    // Aeropay may use different header names, adjust as needed
    const signature = req.headers['x-aeropay-signature'] as string ||
                     req.headers['x-signature'] as string ||
                     req.headers['signature'] as string;
    
    if (!signature) {
      console.error('Missing webhook signature');
      return res.status(401).send('Missing signature');
    }

    // Get raw body for signature verification
    const rawBody = req.body.toString();

    // Verify webhook signature
    if (!verifyWebhookSignature(rawBody, signature, webhookSecret)) {
      console.error('Invalid webhook signature');
      return res.status(401).send('Invalid signature');
    }

    // Parse webhook payload
    const payload = JSON.parse(rawBody);
    console.log('Received webhook:', payload);

    // Handle the webhook event
    await handleWebhookEvent(payload);

    // Always return 200 to acknowledge receipt
    res.status(200).send('Webhook received');
  } catch (error) {
    console.error('Webhook processing error:', error);
    // Still return 200 to prevent retries for processing errors
    // Log the error for investigation
    res.status(200).send('Webhook received but processing failed');
  }
});

