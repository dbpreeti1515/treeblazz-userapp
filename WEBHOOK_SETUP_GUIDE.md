# Quick Setup Guide: Aeropay Webhooks

## Prerequisites

1. Firebase project initialized
2. Node.js 18+ installed
3. Firebase CLI (use `npx firebase-tools` - no global install needed)
4. Aeropay merchant account with webhook access

> **Note**: Instead of installing Firebase CLI globally, we'll use `npx firebase-tools` which doesn't require permissions.

---

## Step 1: Login to Firebase

**First, authenticate with Firebase** (this opens a browser):

```bash
cd /Users/preetivishwakarma/AndroidStudioProjects/treeblazz
npx firebase-tools login
```

This will:
1. Open your browser
2. Ask you to sign in with your Google account
3. Grant Firebase CLI access
4. Return to terminal when complete

> **Note**: If you're already logged in, you can skip this step.

## Step 2: Initialize Firebase Functions

```bash
npx firebase-tools init functions

# Select:
# - TypeScript
# - Yes to install dependencies
# - Use existing functions directory: Yes
```

> **Alternative**: If you prefer to install globally, fix permissions first:
> ```bash
> mkdir ~/.npm-global
> npm config set prefix '~/.npm-global'
> echo 'export PATH=~/.npm-global/bin:$PATH' >> ~/.zshrc
> source ~/.zshrc
> npm install -g firebase-tools
> ```

---

## Step 3: Install Dependencies

```bash
cd functions
npm install
```

---

## Step 4: Configure Webhook Secret

```bash
# Set webhook secret (get this from Aeropay dashboard)
npx firebase-tools functions:config:set aeropay.webhook_secret="your-webhook-secret-here"
```

---

## Step 5: Build and Deploy

```bash
# Build TypeScript
npm run build

# Deploy to Firebase
npx firebase-tools deploy --only functions

# Note the webhook URL from the output:
# https://{region}-{project-id}.cloudfunctions.net/aeropayWebhook
```

---

## Step 6: Configure in Aeropay Dashboard

1. Log in to Aeropay Merchant Dashboard
2. Navigate to **Settings** → **Webhooks**
3. Click **Add Webhook**
4. Enter webhook URL: `https://{region}-{project-id}.cloudfunctions.net/aeropayWebhook`
5. Select events to subscribe:
   - ✅ `transaction.created`
   - ✅ `transaction.completed`
   - ✅ `transaction.failed`
   - ✅ `transaction.refunded`
   - ✅ `transaction.cancelled`
   - ✅ `refund.initiated`
   - ✅ `refund.completed`
   - ✅ `refund.failed`
6. Save webhook secret (use in Step 3)
7. Click **Save**

---

## Step 7: Test Webhook

### Option 1: Use Aeropay Test Mode
- Make a test transaction in your app
- Check Firebase Functions logs: `firebase functions:log`
- Verify Firestore updates

### Option 2: Use curl (Local Testing)

```bash
# Start emulator
npx firebase-tools emulators:start --only functions

# Send test webhook
curl -X POST http://localhost:5001/your-project/us-central1/aeropayWebhook \
  -H "Content-Type: application/json" \
  -H "X-Aeropay-Signature: test-signature" \
  -d '{
    "type": "transaction.completed",
    "data": {
      "transactionId": "test-123",
      "merchantId": "1584",
      "status": "completed"
    }
  }'
```

---

## Step 8: Integrate in Flutter App

### 7.1 Add Webhook Service to AeropayController

In `lib/features/payment/controller/aeropay_controller.dart`:

```dart
import '../services/webhook_service.dart';

// Add to class:
final webhookService = Get.put(WebhookService());

// After creating split transactions:
void _startListeningToWebhooks(String transactionId, String orderId) {
  webhookService.listenToTransaction(
    transactionId,
    onUpdate: (transaction) {
      _handleTransactionUpdate(transaction);
    },
    onError: (error) {
      log('Error listening to transaction: $error');
    },
  );

  webhookService.listenToOrder(
    orderId,
    onUpdate: (order) {
      _handleOrderUpdate(order);
    },
    onError: (error) {
      log('Error listening to order: $error');
    },
  );
}

void _handleTransactionUpdate(TransactionModel transaction) {
  final status = transaction.paymentStatus?.paymentStatus;
  
  if (status == 'completed') {
    Get.snackbar('Payment Completed', 'Your payment was successful!');
  } else if (status == 'failed') {
    Get.snackbar('Payment Failed', 'Your payment could not be processed.');
  } else if (status == 'refunded') {
    Get.snackbar('Refund Processed', 'Your refund has been processed.');
  }
}

void _handleOrderUpdate(OrderModel order) {
  log('Order status updated: ${order.status}');
}
```

### 7.2 Call After Transaction Creation

In `createSplitTransactions` method, after saving to Firestore:

```dart
// After saving transaction
_startListeningToWebhooks(splitTransactionId, orderId);
```

---

## Step 9: Monitor Webhooks

### View Logs

```bash
npx firebase-tools functions:log --only aeropayWebhook
```

### Check Firestore

1. Open Firebase Console
2. Go to Firestore Database
3. Check `Transactions` collection for updates
4. Check `Refunds` collection for refund records
5. Check `WebhookLogs` collection (if implemented)

---

## Troubleshooting

### Webhook Not Receiving Events

1. **Check URL**: Verify webhook URL in Aeropay dashboard matches deployed function URL
2. **Check Secret**: Ensure webhook secret matches in both places
3. **Check Logs**: `npx firebase-tools functions:log`
4. **Check Events**: Verify events are selected in Aeropay dashboard

### Signature Verification Failing

1. Ensure raw body is used (not parsed JSON)
2. Check header name matches (`X-Aeropay-Signature` or `X-Signature`)
3. Verify secret is correct

### Transaction Not Found

1. Check transaction ID format
2. Verify transaction exists in Firestore
3. Check query logic in `webhookHandlers.ts`

---

## Next Steps

1. ✅ Set up webhook endpoint
2. ✅ Configure in Aeropay dashboard
3. ✅ Test with sample transactions
4. ✅ Integrate Flutter listeners
5. ✅ Handle all edge cases
6. ✅ Set up monitoring and alerts

---

## Support

For issues:
- Check Firebase Functions logs
- Review Aeropay webhook documentation
- Verify Firestore security rules allow updates

