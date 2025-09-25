class TransactionModel {
  String? userId;
  String? transactionId;
  String? orderId;
  String? itemPrice;
  String? totalAmount; // Changed from 'amount' to 'totalAmount'
  String? cardId;
  TransactionCurrency? currency;
  TransactionPaymentStatus? paymentStatus;
  TransactionTimestamps? timestamps;
  String? taxFee;
  String? serviceFee;
  String? shippingFee;
  String? discount;

  TransactionModel({
    this.userId,
    this.transactionId,
    this.orderId,
    this.totalAmount,
    this.itemPrice,
    this.cardId,
    this.currency,
    this.paymentStatus,
    this.timestamps,
    this.taxFee,
    this.serviceFee,
    this.shippingFee,
    this.discount,
  });

  factory TransactionModel.fromJson(Map<String, dynamic> json) {
    return TransactionModel(
      userId: json['userId'],
      transactionId: json['transactionId'],
      orderId: json['orderId'],
      totalAmount: json['totalAmount'], // Changed from 'amount' to 'totalAmount'
      itemPrice: json['itemPrice'],
      cardId: json['cardId'],
      currency: json['currency'] != null
          ? TransactionCurrency.fromJson(json['currency'])
          : null,
      paymentStatus: json['paymentStatus'] != null
          ? TransactionPaymentStatus.fromJson(json['paymentStatus'])
          : null,
      timestamps: json['timestamps'] != null
          ? TransactionTimestamps.fromJson(json['timestamps'])
          : null,
      taxFee: json['taxFee'], // Added taxFee
      serviceFee: json['serviceFee'], // Added serviceFee
      shippingFee: json['shippingFee'], // Added shippingFee
      discount: json['discount'], // Added discount
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'userId': userId,
      'transactionId': transactionId,
      'orderId': orderId,
      'totalAmount': totalAmount, // Changed from 'amount' to 'totalAmount'
      'itemPrice': itemPrice,
      'cardId': cardId,
      'currency': currency?.toJson(),
      'paymentStatus': paymentStatus?.toJson(),
      'timestamps': timestamps?.toJson(),
      'taxFee': taxFee, // Added taxFee
      'serviceFee': serviceFee, // Added serviceFee
      'shippingFee': shippingFee, // Added shippingFee
      'discount': discount, // Added discount
    };
  }
}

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
