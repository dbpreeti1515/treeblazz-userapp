import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:tree_blazz_01/data/models/address_model.dart';
import 'package:tree_blazz_01/data/models/cart_model.dart';
import 'package:tree_blazz_01/data/models/delivery_options_model.dart';
import 'package:tree_blazz_01/data/models/rating_review_model.dart';

import 'order_status_history_model.dart';

class OrderModel {
  final String id;
  final CartModel cart;
  final DeliveryOptionModel deliveryOption;
  final String paymentId;
  final AddressModel deliveryAddress;
  final AddressModel pickupAddress;
  // final bool isProductRated;
  // final bool isDriverRated;
  final RatingReviewModel? productReview;
  final RatingReviewModel? driverReview;

  final DateTime placedAt;
  final List<OrderStatusHistory> statusHistory;

  OrderModel({
    required this.id,
    required this.cart,
    required this.deliveryOption,
    required this.paymentId,
    required this.deliveryAddress,
    required this.pickupAddress,
    this.productReview,
    this.driverReview,
    required this.placedAt,
    required this.statusHistory,
  });

  // Empty Order Model
  static OrderModel empty() => OrderModel(
        id: '',
        cart: CartModel.empty(),
        deliveryOption: DeliveryOptionModel.empty(),
        paymentId: '',
        deliveryAddress: AddressModel.empty(),
        pickupAddress: AddressModel.empty(),
        productReview: RatingReviewModel.empty(),
        driverReview: RatingReviewModel.empty(),
        placedAt: DateTime.now(),
        statusHistory: [],
      );

  // toJson
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'cart': cart.toJson(),
      'deliveryOption': deliveryOption.toJson(),
      'paymentId': paymentId,
      'deliveryAddress': deliveryAddress.toJson(),
      'pickupAddress': pickupAddress.toJson(),
      'productReview': productReview?.toJson(),
      'driverReview': driverReview?.toJson(),
      'placedAt': placedAt,
      'statusHistory': statusHistory.map((e) => e.toJson()).toList(),
    };
  }

  // Map Json oriented document snapshot from Firesbase to OrderModel
  factory OrderModel.fromSnapshot(DocumentSnapshot<Map<String, dynamic>> json) {
    if (json.data() == null) return OrderModel.empty();

    final data = json.data()!;
    return OrderModel(
      id: json.id,
      cart: CartModel.fromJson(json['cart']),
      deliveryOption: DeliveryOptionModel.fromJson(json['deliveryOption']),
      paymentId: data['paymentId'] ?? '',
      deliveryAddress: AddressModel.fromJson(json['deliveryAddress']),
      pickupAddress: AddressModel.fromJson(json['pickupAddress']),
      productReview: RatingReviewModel.fromJson(json['productReview'] ?? {}),
      driverReview: RatingReviewModel.fromJson(json['driverReview'] ?? {}),
      placedAt: data['placedAt'].toDate(),
      statusHistory: (data['statusHistory'] as List)
          .map((item) => OrderStatusHistory.fromJson(item))
          .toList(),
    );
  }

  // toString Method
  @override
  String toString() {
    return 'OrderModel{id: $id, cart: $cart, deliveryOption: $deliveryOption, paymentId: $paymentId, deliveryAddress: $deliveryAddress, pickupAddress: $pickupAddress, productReview: $productReview, driverReview: $driverReview, placedAt: $placedAt, statusHistory: $statusHistory}';
  }
}
