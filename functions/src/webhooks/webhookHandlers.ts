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
  const aeropayTransactionId = data.id; // Aeropay ID
  const merchantCustomId = data.merchant_custom_id; // Internal ID
  const status = data.status; // 'complete' or 'declined' usually

  if (!merchantCustomId) {
    logger.error('Merchant Custom ID (Internal ID) missing in webhook data');
    return;
  }

  // Find the transaction in Firestore using merchant_custom_id
  const transactionsRef = db.collection('Transactions');
  // We assume merchant_custom_id maps to our internal 'transactionId' field
  const snapshot = await transactionsRef
    .where('transactionId', '==', merchantCustomId)
    .limit(1)
    .get();

  if (snapshot.empty) {
    logger.warn(`Transaction not found for merchant_custom_id: ${merchantCustomId}`);
    // Fallback: Try searching by Aeropay ID if stored
    const fallbackSnapshot = await transactionsRef
      .where('paymentStatus.aeropayTransactionId', '==', aeropayTransactionId)
      .limit(1)
      .get();

    if (fallbackSnapshot.empty) {
      return;
    }
    await processTransactionUpdate(fallbackSnapshot.docs[0], aeropayTransactionId, status, data);
    return;
  }

  await processTransactionUpdate(snapshot.docs[0], aeropayTransactionId, status, data);
}

async function processTransactionUpdate(
  doc: admin.firestore.QueryDocumentSnapshot,
  aeropayId: string,
  status: string,
  data: any
) {
  const transactionId = doc.data().transactionId;

  let newStatus = 'pending';
  let failureReason = null;
  let billGeneratedAt = null;

  if (status === 'complete' || status === 'completed') {
    newStatus = 'completed';
    billGeneratedAt = new Date().toISOString();
  } else if (status === 'declined' || status === 'failed') {
    newStatus = 'failed';
    failureReason = data.reason || data.error?.message || 'Unknown failure';
  }

  const updateData: any = {
    'paymentStatus.paymentStatus': newStatus,
    'paymentStatus.type': newStatus === 'completed', // Add type boolean map
    'paymentStatus.aeropayTransactionId': aeropayId, // Store Aeropay ID
    'timestamps.updatedAt': admin.firestore.FieldValue.serverTimestamp(),
    lastWebhookEvent: `transaction.${status}`,
    lastWebhookTimestamp: admin.firestore.FieldValue.serverTimestamp(),
  };

  if (billGeneratedAt) {
    updateData['billGeneratedAt'] = billGeneratedAt;
  }
  if (failureReason) {
    updateData['failureReason'] = failureReason;
  }

  await doc.ref.update(updateData);

  // If transaction is completed, update order status
  if (newStatus === 'completed') {
    const orderId = doc.data().orderId;
    if (orderId) {
      await updateOrderStatus(orderId, 'paid');
    }
  }

  logger.info(`Transaction ${transactionId} updated to status: ${newStatus}`);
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

