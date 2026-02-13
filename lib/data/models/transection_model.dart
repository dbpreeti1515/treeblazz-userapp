// class TransactionModel {
//   String? userId;
//   String? transactionId;
//   String? orderId;
//   String? itemPrice;
//   String? totalAmount; // Changed from 'amount' to 'totalAmount'
//   String? cardId;
//   TransactionCurrency? currency;
//   TransactionPaymentStatus? paymentStatus;
//   TransactionTimestamps? timestamps;
//   String? taxFee;
//   String? serviceFee;
//   String? shippingFee;
//   String? discount;
//
//   TransactionModel({
//     this.userId,
//     this.transactionId,
//     this.orderId,
//     this.totalAmount,
//     this.itemPrice,
//     this.cardId,
//     this.currency,
//     this.paymentStatus,
//     this.timestamps,
//     this.taxFee,
//     this.serviceFee,
//     this.shippingFee,
//     this.discount,
//   });
//
//   factory TransactionModel.fromJson(Map<String, dynamic> json) {
//     return TransactionModel(
//       userId: json['userId'],
//       transactionId: json['transactionId'],
//       orderId: json['orderId'],
//       totalAmount: json['totalAmount'], // Changed from 'amount' to 'totalAmount'
//       itemPrice: json['itemPrice'],
//       cardId: json['cardId'],
//       currency: json['currency'] != null
//           ? TransactionCurrency.fromJson(json['currency'])
//           : null,
//       paymentStatus: json['paymentStatus'] != null
//           ? TransactionPaymentStatus.fromJson(json['paymentStatus'])
//           : null,
//       timestamps: json['timestamps'] != null
//           ? TransactionTimestamps.fromJson(json['timestamps'])
//           : null,
//       taxFee: json['taxFee'], // Added taxFee
//       serviceFee: json['serviceFee'], // Added serviceFee
//       shippingFee: json['shippingFee'], // Added shippingFee
//       discount: json['discount'], // Added discount
//     );
//   }
//
//   Map<String, dynamic> toJson() {
//     return {
//       'userId': userId,
//       'transactionId': transactionId,
//       'orderId': orderId,
//       'totalAmount': totalAmount, // Changed from 'amount' to 'totalAmount'
//       'itemPrice': itemPrice,
//       'cardId': cardId,
//       'currency': currency?.toJson(),
//       'paymentStatus': paymentStatus?.toJson(),
//       'timestamps': timestamps?.toJson(),
//       'taxFee': taxFee, // Added taxFee
//       'serviceFee': serviceFee, // Added serviceFee
//       'shippingFee': shippingFee, // Added shippingFee
//       'discount': discount, // Added discount
//     };
//   }
// }
//
class TransactionCurrency {
  String? type;
  String? defaultValue;

  TransactionCurrency({this.type, this.defaultValue});

  factory TransactionCurrency.fromJson(Map<String, dynamic> json) {
    return TransactionCurrency(
      type: json['type'],
      defaultValue: json['default'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'type': type,
      'default': defaultValue,
    };
  }
}

class TransactionPaymentStatus {
  bool? type;
  String? paymentStatus;

  TransactionPaymentStatus({this.type, this.paymentStatus});

  factory TransactionPaymentStatus.fromJson(Map<String, dynamic> json) {
    return TransactionPaymentStatus(
      type: json['type'],
      paymentStatus: json['paymentStatus'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'type': type,
      'paymentStatus': paymentStatus,
    };
  }
}

class TransactionTimestamps {
  String? createdAt;
  String? updatedAt;

  TransactionTimestamps({this.createdAt, this.updatedAt});

  factory TransactionTimestamps.fromJson(Map<String, dynamic> json) {
    return TransactionTimestamps(
      createdAt: json['createdAt'],
      updatedAt: json['updatedAt'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'createdAt': createdAt,
      'updatedAt': updatedAt,
    };
  }
}

class TransactionModel {
  String? userId;
  String? transactionId;
  String? orderId;
  String? itemPrice;
  String? totalAmount;
  String? cardId;
  String? splitTransactionId; // ✅ New field for master split transaction ID
  TransactionCurrency? currency;
  TransactionPaymentStatus? paymentStatus;
  TransactionTimestamps? timestamps;
  String? taxFee;
  String? serviceFee;
  String? shippingFee;
  String? discount;

  // New fields for Bill/Receipt details
  String? billGeneratedAt; // Timestamp when the bill was generated (completed)
  String? tipAmount; // Tip amount included in the transaction
  String? fees; // Processing or other fees
  String? consumerName; // Name of the consumer (payer)
  String? merchantCustomId; // Internal ID used to map webhook events
  String? failureReason; // Reason if transaction failed/declined
  List<SplitTransaction>?
      splitTransactions; // ✅ New list for all sub-transactions

  TransactionModel({
    this.userId,
    this.transactionId,
    this.orderId,
    this.itemPrice,
    this.totalAmount,
    this.cardId,
    this.splitTransactionId,
    this.currency,
    this.paymentStatus,
    this.timestamps,
    this.taxFee,
    this.serviceFee,
    this.shippingFee,
    this.discount,
    this.billGeneratedAt,
    this.tipAmount,
    this.fees,
    this.consumerName,
    this.merchantCustomId,
    this.failureReason,
    this.splitTransactions,
  });

  factory TransactionModel.fromJson(Map<String, dynamic> json) {
    return TransactionModel(
      userId: json['userId'],
      transactionId: json['transactionId'],
      orderId: json['orderId'],
      itemPrice: json['itemPrice'],
      totalAmount: json['totalAmount'],
      cardId: json['cardId'],
      splitTransactionId: json['splitTransactionId'],
      currency: json['currency'] != null
          ? TransactionCurrency.fromJson(json['currency'])
          : null,
      paymentStatus: json['paymentStatus'] != null
          ? TransactionPaymentStatus.fromJson(json['paymentStatus'])
          : null,
      timestamps: json['timestamps'] != null
          ? TransactionTimestamps.fromJson(json['timestamps'])
          : null,
      taxFee: json['taxFee'],
      serviceFee: json['serviceFee'],
      shippingFee: json['shippingFee'],
      discount: json['discount'],
      billGeneratedAt:
          json['billGeneratedAt'], // Timestamp when bill was generated
      tipAmount: json['tipAmount'], // Tip amount from Aeropay
      fees: json['fees'], // Fees from Aeropay
      consumerName: json['consumerName'], // Consumer name from Aeropay
      merchantCustomId:
          json['merchantCustomId'], // Internal transaction ID used for mapping
      failureReason: json['failureReason'], // Reason for transaction failure
      splitTransactions: json['splitTransactions'] != null
          ? (json['splitTransactions'] as List)
              .map((e) => SplitTransaction.fromJson(e))
              .toList()
          : [],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'userId': userId,
      'transactionId': transactionId,
      'orderId': orderId,
      'itemPrice': itemPrice,
      'totalAmount': totalAmount,
      'cardId': cardId,
      'splitTransactionId': splitTransactionId,
      'currency': currency?.toJson(),
      'paymentStatus': paymentStatus?.toJson(),
      'timestamps': timestamps?.toJson(),
      'taxFee': taxFee,
      'serviceFee': serviceFee,
      'shippingFee': shippingFee,
      'discount': discount,
      'billGeneratedAt': billGeneratedAt,
      'tipAmount': tipAmount,
      'fees': fees,
      'consumerName': consumerName,
      'merchantCustomId': merchantCustomId,
      'failureReason': failureReason,
      'splitTransactions':
          splitTransactions?.map((t) => t.toJson()).toList() ?? [],
    };
  }
}

class SplitTransaction {
  String? merchantName;
  String? merchantId;
  String? transactionId;
  String? uuid;
  String? amount;
  String? timestamp;
  bool? success;
  String? errorCode;
  String? errorMessage;

  SplitTransaction({
    this.merchantName,
    this.merchantId,
    this.transactionId,
    this.uuid,
    this.amount,
    this.timestamp,
    this.success,
    this.errorCode,
    this.errorMessage,
  });

  factory SplitTransaction.fromJson(Map<String, dynamic> json) {
    return SplitTransaction(
      merchantName: json['merchantName'],
      merchantId: json['merchantId'],
      transactionId: json['transactionId'],
      uuid: json['uuid'],
      amount: json['amount'],
      timestamp: json['timestamp'],
      success: json['success'],
      errorCode: json['errorCode'],
      errorMessage: json['errorMessage'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'merchantName': merchantName,
      'merchantId': merchantId,
      'transactionId': transactionId,
      'uuid': uuid,
      'amount': amount,
      'timestamp': timestamp,
      'success': success,
      'errorCode': errorCode,
      'errorMessage': errorMessage,
    };
  }
}
