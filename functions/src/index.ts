import * as admin from 'firebase-admin';

// Initialize Admin SDK once here if needed, or in individual files
if (!admin.apps.length) {
  admin.initializeApp();
}

// Export the webhook from the separate file
export { aeropayWebhook } from './webhooks/aeropayWebhook';

// Order notifications
export {
  notifyStoresOnNewOrder,
  notifyUserAndStoresOnOrderStatusUpdate,
} from './notifications/orderNotifications';