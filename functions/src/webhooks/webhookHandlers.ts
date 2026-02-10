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

