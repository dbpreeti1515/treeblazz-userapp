# Aeropay Webhooks Implementation Guide

Complete step-by-step guide for implementing Aeropay webhooks in your Flutter + Firebase application.

---

## 📋 Table of Contents

1. [Overview](#overview)
2. [Architecture](#architecture)
3. [Step 1: Firebase Cloud Functions Setup](#step-1-firebase-cloud-functions-setup)
4. [Step 2: Webhook Security & Verification](#step-2-webhook-security--verification)
5. [Step 3: Webhook Handler Implementation](#step-3-webhook-handler-implementation)
6. [Step 4: Flutter App Integration](#step-4-flutter-app-integration)
7. [Step 5: Database Update Logic](#step-5-database-update-logic)
8. [Step 6: Refund Handling](#step-6-refund-handling)
9. [Step 7: Edge Cases & Error Handling](#step-7-edge-cases--error-handling)
10. [Step 8: Testing](#step-8-testing)

---

## Overview

Aeropay webhooks notify your application about transaction status changes, refunds, and other events. Since Flutter apps can't directly receive HTTP webhooks, we'll use **Firebase Cloud Functions** as the webhook receiver.

### Webhook Events to Handle

Based on Aeropay documentation, you'll receive webhooks for:

1. **Transaction Status Changes**
   - `transaction.created`
   - `transaction.completed`
   - `transaction.failed`
   - `transaction.refunded`
   - `transaction.cancelled`

2. **User Events**
   - `user.created`
   - `user.updated`
   - `user.verified`

3. **Bank Account Events**
   - `bank_account.linked`
   - `bank_account.unlinked`
   - `bank_account.verified`

4. **Refund Events**
   - `refund.initiated`
   - `refund.completed`
   - `refund.failed`

---

## Architecture

```
Aeropay API → Webhook → Firebase Cloud Function → Firestore Update → Flutter App (Real-time Listener)
                                                      ↓
                                              Admin Dashboard
```

---

## Step 1: Firebase Cloud Functions Setup

### 1.1 Initialize Firebase Functions

```bash
# Navigate to your project root
cd /Users/preetivishwakarma/AndroidStudioProjects/treeblazz

# Initialize Firebase Functions (if not already done)
firebase init functions

# Select:
# - TypeScript or JavaScript (recommend TypeScript)
# - Install dependencies: Yes
```

### 1.2 Install Required Dependencies

```bash
cd functions
npm install express cors crypto
# or if using TypeScript
npm install --save-dev @types/express @types/cors
```

### 1.3 Create Functions Directory Structure

```
functions/
├── src/
│   ├── index.ts (or index.js)
│   ├── webhooks/
│   │   ├── aeropayWebhook.ts
│   │   ├── webhookVerification.ts
│   │   └── webhookHandlers.ts
│   └── utils/
│       ├── firestoreHelpers.ts
│       └── logger.ts
├── package.json
└── tsconfig.json (if TypeScript)
```

---

## Step 2: Webhook Security & Verification

Aeropay webhooks should be verified using HMAC signature. Create the verification utility:

### `functions/src/webhooks/webhookVerification.ts`

```typescript
import * as crypto from 'crypto';

/**
 * Verify Aeropay webhook signature
 * @param payload - Raw request body
 * @param signature - X-Aeropay-Signature header value
 * @param secret - Your webhook secret from Aeropay dashboard
 * @returns true if signature is valid
 */
export function verifyWebhookSignature(
  payload: string,
  signature: string,
  secret: string
): boolean {
  try {
    // Aeropay uses HMAC SHA256
    const expectedSignature = crypto
      .createHmac('sha256', secret)
      .update(payload)
      .digest('hex');
    
    // Use constant-time comparison to prevent timing attacks
    return crypto.timingSafeEqual(
      Buffer.from(signature),
      Buffer.from(expectedSignature)
    );
  } catch (error) {
    console.error('Webhook signature verification error:', error);
    return false;
  }
}
```

---

## Step 3: Webhook Handler Implementation

### `functions/src/webhooks/aeropayWebhook.ts`

```typescript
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
    const webhookSecret = functions.config().aeropay.webhook_secret;
    if (!webhookSecret) {
      console.error('Webhook secret not configured');
      return res.status(500).send('Webhook secret not configured');
    }

    // Get signature from headers
    const signature = req.headers['x-aeropay-signature'] as string;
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
    res.status(200).send('Webhook received but processing failed');
  }
});
```

### `functions/src/webhooks/webhookHandlers.ts`

```typescript
import * as admin from 'firebase-admin';
import { logger } from '../utils/logger';

// Initialize Firebase Admin (if not already done)
if (!admin.apps.length) {
  admin.initializeApp();
}

const db = admin.firestore();

/**
 * Handle incoming webhook events from Aeropay
 */
export async function handleWebhookEvent(payload: any): Promise<void> {
  const eventType = payload.type || payload.event_type;
  const eventData = payload.data || payload;

  logger.info(`Processing webhook event: ${eventType}`, { eventData });

  try {
    switch (eventType) {
      // Transaction Events
      case 'transaction.created':
      case 'transaction.completed':
      case 'transaction.failed':
      case 'transaction.refunded':
      case 'transaction.cancelled':
        await handleTransactionEvent(eventType, eventData);
        break;

      // Refund Events
      case 'refund.initiated':
      case 'refund.completed':
      case 'refund.failed':
        await handleRefundEvent(eventType, eventData);
        break;

      // User Events
      case 'user.created':
      case 'user.updated':
      case 'user.verified':
        await handleUserEvent(eventType, eventData);
        break;

      // Bank Account Events
      case 'bank_account.linked':
      case 'bank_account.unlinked':
      case 'bank_account.verified':
        await handleBankAccountEvent(eventType, eventData);
        break;

      default:
        logger.warn(`Unknown webhook event type: ${eventType}`);
    }
  } catch (error) {
    logger.error(`Error handling webhook event ${eventType}:`, error);
    throw error;
  }
}

/**
 * Handle transaction-related webhook events
 */
async function handleTransactionEvent(
  eventType: string,
  data: any
): Promise<void> {
  const transactionId = data.transactionId || data.uuid;
  const merchantId = data.merchantId;
  const status = data.status || eventType.split('.')[1]; // Extract status from event type

  if (!transactionId) {
    logger.error('Transaction ID missing in webhook data');
    return;
  }

  // Find the transaction in Firestore
  const transactionsRef = db.collection('Transactions');
  const snapshot = await transactionsRef
    .where('splitTransactions', 'array-contains-any', [
      { transactionId: transactionId },
      { uuid: transactionId }
    ])
    .limit(1)
    .get();

  if (snapshot.empty) {
    // Try finding by splitTransactionId or transactionId directly
    const directSnapshot = await transactionsRef
      .where('transactionId', '==', transactionId)
      .limit(1)
      .get();

    if (directSnapshot.empty) {
      logger.warn(`Transaction not found: ${transactionId}`);
      return;
    }

    await updateTransactionStatus(directSnapshot.docs[0].id, transactionId, merchantId, status, data);
    return;
  }

  // Update the split transaction within the main transaction
  const doc = snapshot.docs[0];
  const transactionData = doc.data();
  const splitTransactions = transactionData.splitTransactions || [];

  // Find and update the specific split transaction
  const updatedSplitTransactions = splitTransactions.map((splitTx: any) => {
    if (splitTx.transactionId === transactionId || splitTx.uuid === transactionId) {
      return {
        ...splitTx,
        success: status === 'completed' || status === 'created',
        errorCode: status === 'failed' ? data.error?.code : splitTx.errorCode,
        errorMessage: status === 'failed' ? data.error?.message : splitTx.errorMessage,
        timestamp: data.timestamp || splitTx.timestamp,
      };
    }
    return splitTx;
  });

  // Determine overall transaction status
  const allCompleted = updatedSplitTransactions.every(
    (tx: any) => tx.success === true
  );
  const anyFailed = updatedSplitTransactions.some(
    (tx: any) => tx.success === false
  );

  let overallStatus = 'pending';
  if (allCompleted) {
    overallStatus = 'completed';
  } else if (anyFailed) {
    overallStatus = 'failed';
  }

  // Update the transaction document
  await doc.ref.update({
    splitTransactions: updatedSplitTransactions,
    'paymentStatus.paymentStatus': overallStatus,
    'paymentStatus.type': allCompleted,
    'timestamps.updatedAt': admin.firestore.FieldValue.serverTimestamp(),
    lastWebhookEvent: eventType,
    lastWebhookTimestamp: admin.firestore.FieldValue.serverTimestamp(),
  });

  // If transaction is completed, update order status
  if (overallStatus === 'completed') {
    const orderId = transactionData.orderId;
    if (orderId) {
      await updateOrderStatus(orderId, 'paid');
    }
  }

  // If transaction failed, handle failure
  if (overallStatus === 'failed') {
    await handleTransactionFailure(doc.id, transactionData);
  }

  logger.info(`Transaction ${transactionId} updated to status: ${overallStatus}`);
}

/**
 * Handle refund-related webhook events
 */
async function handleRefundEvent(
  eventType: string,
  data: any
): Promise<void> {
  const refundId = data.refundId;
  const transactionId = data.transactionId;
  const amount = data.amount;
  const status = eventType.split('.')[1]; // 'initiated', 'completed', 'failed'

  if (!transactionId) {
    logger.error('Transaction ID missing in refund webhook');
    return;
  }

  // Find the transaction
  const transactionsRef = db.collection('Transactions');
  const snapshot = await transactionsRef
    .where('splitTransactions', 'array-contains-any', [
      { transactionId: transactionId }
    ])
    .limit(1)
    .get();

  if (snapshot.empty) {
    logger.warn(`Transaction not found for refund: ${transactionId}`);
    return;
  }

  const doc = snapshot.docs[0];
  const transactionData = doc.data();

  // Create or update refund record
  const refundData = {
    refundId: refundId,
    transactionId: transactionId,
    amount: amount,
    status: status,
    createdAt: admin.firestore.FieldValue.serverTimestamp(),
    updatedAt: admin.firestore.FieldValue.serverTimestamp(),
    webhookEvent: eventType,
  };

  // Store refund in a separate collection
  await db.collection('Refunds').doc(refundId || transactionId).set(
    refundData,
    { merge: true }
  );

  // Update transaction with refund info
  const refunds = transactionData.refunds || [];
  refunds.push(refundData);

  await doc.ref.update({
    refunds: refunds,
    'paymentStatus.paymentStatus': status === 'completed' ? 'refunded' : transactionData.paymentStatus?.paymentStatus,
    'timestamps.updatedAt': admin.firestore.FieldValue.serverTimestamp(),
  });

  // If refund completed, update order status
  if (status === 'completed') {
    const orderId = transactionData.orderId;
    if (orderId) {
      await updateOrderStatus(orderId, 'refunded');
      // Restore product stock if needed
      await restoreProductStock(orderId);
    }
  }

  logger.info(`Refund ${refundId} processed with status: ${status}`);
}

/**
 * Handle user-related webhook events
 */
async function handleUserEvent(
  eventType: string,
  data: any
): Promise<void> {
  const userId = data.userId;
  if (!userId) {
    logger.error('User ID missing in user webhook');
    return;
  }

  // Update user document in Firestore if needed
  // This depends on your user data structure
  logger.info(`User event ${eventType} for user: ${userId}`);
}

/**
 * Handle bank account-related webhook events
 */
async function handleBankAccountEvent(
  eventType: string,
  data: any
): Promise<void> {
  const userId = data.userId;
  const bankAccountId = data.bankAccountId;

  if (!userId || !bankAccountId) {
    logger.error('User ID or Bank Account ID missing in bank account webhook');
    return;
  }

  // Update user's bank accounts in Firestore
  const usersRef = db.collection('Users');
  const userSnapshot = await usersRef.where('id', '==', userId).limit(1).get();

  if (userSnapshot.empty) {
    logger.warn(`User not found: ${userId}`);
    return;
  }

  const userDoc = userSnapshot.docs[0];
  const userData = userDoc.data();
  const accounts = userData.accounts || [];

  const updatedAccounts = accounts.map((account: any) => {
    if (account.bankAccountId === bankAccountId) {
      return {
        ...account,
        linked: eventType === 'bank_account.linked' || eventType === 'bank_account.verified',
        status: eventType === 'bank_account.verified' ? 'verified' : account.status,
        updatedAt: admin.firestore.FieldValue.serverTimestamp(),
      };
    }
    return account;
  });

  await userDoc.ref.update({
    accounts: updatedAccounts,
  });

  logger.info(`Bank account ${bankAccountId} updated for user: ${userId}`);
}

/**
 * Update transaction status (helper function)
 */
async function updateTransactionStatus(
  docId: string,
  transactionId: string,
  merchantId: string,
  status: string,
  webhookData: any
): Promise<void> {
  const docRef = db.collection('Transactions').doc(docId);
  const doc = await docRef.get();

  if (!doc.exists) {
    logger.error(`Transaction document not found: ${docId}`);
    return;
  }

  const transactionData = doc.data()!;
  const splitTransactions = transactionData.splitTransactions || [];

  // Update the specific split transaction
  const updatedSplitTransactions = splitTransactions.map((splitTx: any) => {
    if (
      splitTx.transactionId === transactionId ||
      splitTx.uuid === transactionId ||
      splitTx.merchantId === merchantId
    ) {
      return {
        ...splitTx,
        success: status === 'completed' || status === 'created',
        errorCode: status === 'failed' ? webhookData.error?.code : splitTx.errorCode,
        errorMessage: status === 'failed' ? webhookData.error?.message : splitTx.errorMessage,
        timestamp: webhookData.timestamp || splitTx.timestamp,
      };
    }
    return splitTx;
  });

  // Determine overall status
  const allCompleted = updatedSplitTransactions.every((tx: any) => tx.success === true);
  const anyFailed = updatedSplitTransactions.some((tx: any) => tx.success === false);

  let overallStatus = 'pending';
  if (allCompleted) {
    overallStatus = 'completed';
  } else if (anyFailed) {
    overallStatus = 'failed';
  }

  await docRef.update({
    splitTransactions: updatedSplitTransactions,
    'paymentStatus.paymentStatus': overallStatus,
    'paymentStatus.type': allCompleted,
    'timestamps.updatedAt': admin.firestore.FieldValue.serverTimestamp(),
    lastWebhookEvent: `transaction.${status}`,
    lastWebhookTimestamp: admin.firestore.FieldValue.serverTimestamp(),
  });
}

/**
 * Update order status
 */
async function updateOrderStatus(orderId: string, status: string): Promise<void> {
  const ordersRef = db.collection('Orders');
  const snapshot = await ordersRef.where('id', '==', orderId).limit(1).get();

  if (snapshot.empty) {
    logger.warn(`Order not found: ${orderId}`);
    return;
  }

  await snapshot.docs[0].ref.update({
    paymentStatus: status,
    updatedAt: admin.firestore.FieldValue.serverTimestamp(),
  });

  logger.info(`Order ${orderId} updated to status: ${status}`);
}

/**
 * Handle transaction failure
 */
async function handleTransactionFailure(
  docId: string,
  transactionData: any
): Promise<void> {
  // Log failure, send notifications, etc.
  logger.error(`Transaction failed: ${docId}`, transactionData);

  // You might want to:
  // 1. Send notification to user
  // 2. Create a support ticket
  // 3. Update order status to 'payment_failed'
  
  const orderId = transactionData.orderId;
  if (orderId) {
    await updateOrderStatus(orderId, 'payment_failed');
  }
}

/**
 * Restore product stock after refund
 */
async function restoreProductStock(orderId: string): Promise<void> {
  const ordersRef = db.collection('Orders');
  const snapshot = await ordersRef.where('id', '==', orderId).limit(1).get();

  if (snapshot.empty) {
    return;
  }

  const orderData = snapshot.docs[0].data();
  const subOrders = orderData.subOrders || [];

  for (const subOrder of subOrders) {
    const items = subOrder.items || [];
    for (const item of items) {
      const productId = item.product?.id;
      const quantity = item.quantity;

      if (productId && quantity) {
        const productsRef = db.collection('Products');
        const productSnapshot = await productsRef.doc(productId).get();

        if (productSnapshot.exists) {
          const currentStock = productSnapshot.data()?.stock || 0;
          await productSnapshot.ref.update({
            stock: currentStock + quantity,
            updatedAt: admin.firestore.FieldValue.serverTimestamp(),
          });
        }
      }
    }
  }

  logger.info(`Product stock restored for order: ${orderId}`);
}
```

### `functions/src/utils/logger.ts`

```typescript
export const logger = {
  info: (message: string, data?: any) => {
    console.log(`[INFO] ${message}`, data || '');
  },
  warn: (message: string, data?: any) => {
    console.warn(`[WARN] ${message}`, data || '');
  },
  error: (message: string, error?: any) => {
    console.error(`[ERROR] ${message}`, error || '');
  },
};
```

### `functions/src/index.ts`

```typescript
import * as functions from 'firebase-functions';
import { aeropayWebhook } from './webhooks/aeropayWebhook';

export { aeropayWebhook };
```

### `functions/package.json`

```json
{
  "name": "functions",
  "scripts": {
    "build": "tsc",
    "serve": "npm run build && firebase emulators:start --only functions",
    "shell": "npm run build && firebase functions:shell",
    "start": "npm run shell",
    "deploy": "firebase deploy --only functions",
    "logs": "firebase functions:log"
  },
  "engines": {
    "node": "18"
  },
  "main": "lib/index.js",
  "dependencies": {
    "firebase-admin": "^12.0.0",
    "firebase-functions": "^4.5.0",
    "express": "^4.18.2",
    "cors": "^2.8.5"
  },
  "devDependencies": {
    "typescript": "^4.9.0",
    "@types/express": "^4.17.21",
    "@types/cors": "^2.8.17"
  },
  "private": true
}
```

---

## Step 4: Flutter App Integration

### 4.1 Create Webhook Service in Flutter

Create `lib/features/payment/services/webhook_service.dart`:

```dart
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:get/get.dart';
import '../../../data/models/transection_model.dart';
import '../../../data/models/order_model.dart';

/// Service to listen to webhook-triggered Firestore updates
class WebhookService extends GetxService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  
  StreamSubscription<DocumentSnapshot>? _transactionSubscription;
  StreamSubscription<DocumentSnapshot>? _orderSubscription;

  /// Listen to transaction updates from webhooks
  void listenToTransaction(String transactionId, {
    required Function(TransactionModel) onUpdate,
    required Function(String) onError,
  }) {
    _transactionSubscription?.cancel();
    
    _transactionSubscription = _firestore
        .collection('Transactions')
        .where('transactionId', isEqualTo: transactionId)
        .limit(1)
        .snapshots()
        .listen(
      (snapshot) {
        if (snapshot.docs.isNotEmpty) {
          final data = snapshot.docs.first.data();
          final transaction = TransactionModel.fromJson(data);
          onUpdate(transaction);
        }
      },
      onError: (error) => onError(error.toString()),
    );
  }

  /// Listen to order updates from webhooks
  void listenToOrder(String orderId, {
    required Function(OrderModel) onUpdate,
    required Function(String) onError,
  }) {
    _orderSubscription?.cancel();
    
    _orderSubscription = _firestore
        .collection('Orders')
        .where('id', isEqualTo: orderId)
        .limit(1)
        .snapshots()
        .listen(
      (snapshot) {
        if (snapshot.docs.isNotEmpty) {
          final data = snapshot.docs.first.data();
          final order = OrderModel.fromJson(data);
          onUpdate(order);
        }
      },
      onError: (error) => onError(error.toString()),
    );
  }

  /// Listen to all transactions for a user
  Stream<QuerySnapshot> listenToUserTransactions(String userId) {
    return _firestore
        .collection('Transactions')
        .where('userId', isEqualTo: userId)
        .orderBy('timestamps.createdAt', descending: true)
        .snapshots();
  }

  /// Listen to all refunds
  Stream<QuerySnapshot> listenToRefunds(String transactionId) {
    return _firestore
        .collection('Refunds')
        .where('transactionId', isEqualTo: transactionId)
        .orderBy('createdAt', descending: true)
        .snapshots();
  }

  @override
  void onClose() {
    _transactionSubscription?.cancel();
    _orderSubscription?.cancel();
    super.onClose();
  }
}
```

### 4.2 Update AeropayController to Use Webhook Service

Add to `aeropay_controller.dart`:

```dart
import '../services/webhook_service.dart';

// In AeropayController class:
final webhookService = Get.put(WebhookService());

// After creating split transactions, start listening:
void _startListeningToWebhooks(String transactionId, String orderId) {
  // Listen to transaction updates
  webhookService.listenToTransaction(
    transactionId,
    onUpdate: (transaction) {
      _handleTransactionUpdate(transaction);
    },
    onError: (error) {
      log('Error listening to transaction: $error');
    },
  );

  // Listen to order updates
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
    // Show success message
    Get.snackbar('Payment Completed', 'Your payment was successful!');
  } else if (status == 'failed') {
    // Show error message
    Get.snackbar('Payment Failed', 'Your payment could not be processed.');
  } else if (status == 'refunded') {
    // Show refund message
    Get.snackbar('Refund Processed', 'Your refund has been processed.');
  }
}

void _handleOrderUpdate(OrderModel order) {
  // Handle order status updates
  log('Order status updated: ${order.status}');
}
```

---

## Step 5: Database Update Logic

### 5.1 Transaction Document Structure

Your Firestore `Transactions` collection should have:

```json
{
  "transactionId": "uuid",
  "splitTransactionId": "uuid",
  "orderId": "order-123",
  "userId": "user-123",
  "paymentStatus": {
    "type": true,
    "paymentStatus": "completed"
  },
  "splitTransactions": [
    {
      "merchantId": "1584",
      "merchantName": "TreeBlazz",
      "transactionId": "tx-123",
      "uuid": "uuid-123",
      "amount": "10.00",
      "success": true,
      "timestamp": "2024-01-01T00:00:00Z"
    },
    {
      "merchantId": "2004",
      "merchantName": "Dispensary Partner",
      "transactionId": "tx-456",
      "uuid": "uuid-456",
      "amount": "50.00",
      "success": true,
      "timestamp": "2024-01-01T00:00:00Z"
    },
    {
      "merchantId": "2005",
      "merchantName": "Delivery Partner",
      "transactionId": "tx-789",
      "uuid": "uuid-789",
      "amount": "5.00",
      "success": true,
      "timestamp": "2024-01-01T00:00:00Z"
    }
  ],
  "refunds": [],
  "lastWebhookEvent": "transaction.completed",
  "lastWebhookTimestamp": "2024-01-01T00:00:00Z",
  "timestamps": {
    "createdAt": "2024-01-01T00:00:00Z",
    "updatedAt": "2024-01-01T00:00:00Z"
  }
}
```

### 5.2 Order Document Updates

When webhook updates transaction status, also update the order:

```typescript
// In webhookHandlers.ts
async function updateOrderFromTransaction(transactionData: any): Promise<void> {
  const orderId = transactionData.orderId;
  if (!orderId) return;

  const status = transactionData.paymentStatus?.paymentStatus;
  let orderStatus = 'pending';

  switch (status) {
    case 'completed':
      orderStatus = 'paid';
      break;
    case 'failed':
      orderStatus = 'payment_failed';
      break;
    case 'refunded':
      orderStatus = 'refunded';
      break;
  }

  await updateOrderStatus(orderId, orderStatus);
}
```

---

## Step 6: Refund Handling

### 6.1 Admin Dashboard Refund Flow

When admin initiates refund from dashboard:

1. **Admin Dashboard** → Call Aeropay Refund API
2. **Aeropay** → Process refund → Send webhook
3. **Cloud Function** → Receive webhook → Update Firestore
4. **Flutter App** → Listen to updates → Show notification

### 6.2 Create Refund Function in Cloud Functions

```typescript
// functions/src/webhooks/refundHandler.ts

import * as admin from 'firebase-admin';
import * as functions from 'firebase-functions';

/**
 * Admin-initiated refund handler
 * Called from admin dashboard
 */
export const processRefund = functions.https.onCall(async (data, context) => {
  // Verify admin authentication
  if (!context.auth || !context.auth.token.admin) {
    throw new functions.https.HttpsError(
      'permission-denied',
      'Only admins can process refunds'
    );
  }

  const { transactionId, amount, reason } = data;

  if (!transactionId || !amount) {
    throw new functions.https.HttpsError(
      'invalid-argument',
      'Transaction ID and amount are required'
    );
  }

  try {
    // Call Aeropay refund API
    const refundResponse = await callAeropayRefundAPI(transactionId, amount, reason);

    // Create refund record
    await admin.firestore().collection('Refunds').add({
      transactionId: transactionId,
      amount: amount,
      reason: reason,
      status: 'initiated',
      initiatedBy: context.auth.uid,
      initiatedAt: admin.firestore.FieldValue.serverTimestamp(),
      aeropayRefundId: refundResponse.refundId,
    });

    return { success: true, refundId: refundResponse.refundId };
  } catch (error) {
    console.error('Refund processing error:', error);
    throw new functions.https.HttpsError('internal', 'Refund processing failed');
  }
});

async function callAeropayRefundAPI(
  transactionId: string,
  amount: string,
  reason: string
): Promise<any> {
  // Implement Aeropay refund API call
  // POST /refund or similar endpoint
  // Check Aeropay docs for exact endpoint
}
```

### 6.3 Flutter Refund Service

Create `lib/features/payment/services/refund_service.dart`:

```dart
import 'package:cloud_functions/cloud_functions.dart';
import 'package:get/get.dart';

class RefundService extends GetxService {
  final FirebaseFunctions _functions = FirebaseFunctions.instance;

  /// Initiate refund from admin dashboard
  Future<Map<String, dynamic>> initiateRefund({
    required String transactionId,
    required String amount,
    String? reason,
  }) async {
    try {
      final callable = _functions.httpsCallable('processRefund');
      final result = await callable.call({
        'transactionId': transactionId,
        'amount': amount,
        'reason': reason ?? 'Admin initiated refund',
      });

      return result.data as Map<String, dynamic>;
    } catch (e) {
      log('Error initiating refund: $e');
      rethrow;
    }
  }

  /// Get refund status
  Future<List<Map<String, dynamic>>> getRefunds(String transactionId) async {
    // Query Firestore for refunds
    // Implementation depends on your structure
    return [];
  }
}
```

---

## Step 7: Edge Cases & Error Handling

### 7.1 Duplicate Webhook Handling

```typescript
// In webhookHandlers.ts
async function handleWebhookEvent(payload: any): Promise<void> {
  const webhookId = payload.id || payload.webhook_id;
  const eventType = payload.type || payload.event_type;

  // Check if webhook was already processed
  const webhookLogRef = admin.firestore()
    .collection('WebhookLogs')
    .doc(webhookId);

  const existingLog = await webhookLogRef.get();
  
  if (existingLog.exists) {
    logger.info(`Webhook ${webhookId} already processed, skipping`);
    return; // Idempotency: don't process duplicate webhooks
  }

  try {
    // Process webhook
    await processWebhookEvent(eventType, payload.data);

    // Log webhook as processed
    await webhookLogRef.set({
      webhookId: webhookId,
      eventType: eventType,
      processedAt: admin.firestore.FieldValue.serverTimestamp(),
      status: 'processed',
    });
  } catch (error) {
    // Log failure
    await webhookLogRef.set({
      webhookId: webhookId,
      eventType: eventType,
      processedAt: admin.firestore.FieldValue.serverTimestamp(),
      status: 'failed',
      error: error.toString(),
    });
    throw error;
  }
}
```

### 7.2 Retry Logic for Failed Webhooks

```typescript
// Retry failed webhook processing
export const retryFailedWebhooks = functions.pubsub
  .schedule('every 5 minutes')
  .onRun(async (context) => {
    const failedWebhooks = await admin.firestore()
      .collection('WebhookLogs')
      .where('status', '==', 'failed')
      .where('retryCount', '<', 3)
      .limit(10)
      .get();

    for (const doc of failedWebhooks.docs) {
      const webhookData = doc.data();
      // Retry processing
      // Implementation...
    }
  });
```

### 7.3 Handle Partial Transaction Failures

```typescript
async function handlePartialTransactionFailure(
  transactionDocId: string,
  failedMerchantId: string
): Promise<void> {
  const docRef = admin.firestore().collection('Transactions').doc(transactionDocId);
  const doc = await docRef.get();
  const data = doc.data()!;

  // Mark specific split transaction as failed
  const splitTransactions = data.splitTransactions || [];
  const updatedSplitTransactions = splitTransactions.map((tx: any) => {
    if (tx.merchantId === failedMerchantId) {
      return { ...tx, success: false };
    }
    return tx;
  });

  // Determine if we should refund completed transactions
  const completedCount = updatedSplitTransactions.filter(
    (tx: any) => tx.success === true
  ).length;

  if (completedCount > 0) {
    // Initiate refunds for completed transactions
    for (const tx of updatedSplitTransactions) {
      if (tx.success === true) {
        await initiateRefundForTransaction(tx.transactionId, tx.amount);
      }
    }
  }

  await docRef.update({
    splitTransactions: updatedSplitTransactions,
    'paymentStatus.paymentStatus': 'partial_failure',
    'paymentStatus.type': false,
  });
}
```

---

## Step 8: Testing

### 8.1 Local Testing with Firebase Emulator

```bash
# Start Firebase emulators
firebase emulators:start

# Test webhook locally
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

### 8.2 Deploy Cloud Functions

```bash
# Set webhook secret
firebase functions:config:set aeropay.webhook_secret="your-webhook-secret"

# Deploy
firebase deploy --only functions

# Get webhook URL
# https://{region}-{project-id}.cloudfunctions.net/aeropayWebhook
```

### 8.3 Configure in Aeropay Dashboard

1. Go to Aeropay Merchant Dashboard
2. Navigate to Webhooks section
3. Add webhook URL: `https://{region}-{project-id}.cloudfunctions.net/aeropayWebhook`
4. Select events to subscribe to:
   - `transaction.*`
   - `refund.*`
   - `user.*`
   - `bank_account.*`
5. Save webhook secret (use in Cloud Functions config)

---

## Step 9: Monitoring & Logging

### 9.1 Webhook Logging

```typescript
// Log all webhooks for debugging
await admin.firestore().collection('WebhookLogs').add({
  webhookId: payload.id,
  eventType: payload.type,
  payload: payload,
  receivedAt: admin.firestore.FieldValue.serverTimestamp(),
  processed: false,
});
```

### 9.2 Error Alerting

```typescript
// Send alerts for critical failures
if (status === 'failed' && transactionData.totalAmount > 100) {
  // Send notification to admin
  await sendAdminAlert({
    type: 'transaction_failure',
    transactionId: transactionId,
    amount: transactionData.totalAmount,
  });
}
```

---

## Complete Implementation Checklist

- [ ] Set up Firebase Cloud Functions
- [ ] Create webhook endpoint
- [ ] Implement webhook signature verification
- [ ] Handle all transaction events
- [ ] Handle refund events
- [ ] Update Firestore on webhook receipt
- [ ] Set up Flutter listeners
- [ ] Implement refund functionality
- [ ] Handle edge cases (duplicates, partial failures)
- [ ] Set up monitoring and logging
- [ ] Configure webhook in Aeropay dashboard
- [ ] Test all webhook events
- [ ] Deploy to production

---

*This guide provides a complete implementation for Aeropay webhooks. Follow each step carefully and test thoroughly before deploying to production.*

