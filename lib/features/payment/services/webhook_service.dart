import 'dart:async';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:get/get.dart';
import '../../../data/models/transection_model.dart';
import '../../../data/models/order_model.dart';

/// Service to listen to webhook-triggered Firestore updates
class WebhookService extends GetxService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  StreamSubscription<QuerySnapshot>? _transactionSubscription;
  StreamSubscription<QuerySnapshot>? _orderSubscription;
  StreamSubscription<QuerySnapshot>? _refundSubscription;

  /// Listen to transaction updates from webhooks
  void listenToTransaction(
    String transactionId, {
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
          data['id'] = snapshot.docs.first.id;
          try {
            final transaction = TransactionModel.fromJson(data);
            onUpdate(transaction);
          } catch (e) {
            onError('Error parsing transaction: $e');
          }
        }
      },
      onError: (error) => onError(error.toString()),
    );
  }

  /// Listen to order updates from webhooks
  void listenToOrder(
    String orderId, {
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
          try {
            final order = OrderModel.fromSnapshot(snapshot.docs.first);
            onUpdate(order);
          } catch (e) {
            onError('Error parsing order: $e');
          }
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

  /// Listen to all refunds for a transaction
  Stream<QuerySnapshot> listenToRefunds(String transactionId) {
    return _firestore
        .collection('Refunds')
        .where('transactionId', isEqualTo: transactionId)
        .orderBy('createdAt', descending: true)
        .snapshots();
  }

  /// Listen to transaction by split transaction ID
  void listenToTransactionBySplitId(
    String splitTransactionId, {
    required Function(TransactionModel) onUpdate,
    required Function(String) onError,
  }) {
    _transactionSubscription?.cancel();

    _transactionSubscription = _firestore
        .collection('Transactions')
        .where('splitTransactionId', isEqualTo: splitTransactionId)
        .limit(1)
        .snapshots()
        .listen(
      (snapshot) {
        if (snapshot.docs.isNotEmpty) {
          final data = snapshot.docs.first.data();
          data['id'] = snapshot.docs.first.id;
          try {
            final transaction = TransactionModel.fromJson(data);
            onUpdate(transaction);
          } catch (e) {
            onError('Error parsing transaction: $e');
          }
        }
      },
      onError: (error) => onError(error.toString()),
    );
  }

  @override
  void onClose() {
    _transactionSubscription?.cancel();
    _orderSubscription?.cancel();
    _refundSubscription?.cancel();
    super.onClose();
  }
}
