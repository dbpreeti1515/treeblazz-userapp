import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:tree_blazz_01/data/models/address_model.dart';
import 'package:tree_blazz_01/data/models/cart_model.dart';
import 'package:tree_blazz_01/data/models/delivery_options_model.dart';
import 'package:tree_blazz_01/data/models/rating_review_model.dart';
import 'package:tree_blazz_01/data/models/sub_order_model.dart';

import 'order_status_history_model.dart';

import 'package:cloud_firestore/cloud_firestore.dart';

class OrderModel {
  final String id;
  final String userId;
  final List<SubOrderModel> subOrders;
  final DateTime placedAt;
  final List<OrderStatusHistory> statusHistory;

  OrderModel({
    required this.id,
    required this.userId,
    required this.subOrders,
    required this.placedAt,
    required this.statusHistory,
  });

  static OrderModel empty() => OrderModel(
    id: '',
    userId: '',
    subOrders: [],
    placedAt: DateTime.now(),
    statusHistory: [],
  );

  // fromSnapshot factory method
  OrderModel copyWith({
    String? id,
    String? userId,
    List<SubOrderModel>? subOrders,
    DateTime? placedAt,
    List<OrderStatusHistory>? statusHistory,
    RatingReviewModel? driverReview,
  }) {
    return OrderModel(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      subOrders: subOrders ?? this.subOrders,
      placedAt: placedAt ?? this.placedAt,
      statusHistory: statusHistory ?? this.statusHistory,

    );
  }
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'userId': userId,
      'subOrders': subOrders.map((e) => e.toJson()).toList(),
      'placedAt': placedAt.toIso8601String(),
      'statusHistory': statusHistory.map((e) => e.toJson()).toList(),
    };
  }
  factory OrderModel.fromSnapshot(DocumentSnapshot<Map<String, dynamic>> snapshot) {
    final data = snapshot.data();
    if (data == null) return OrderModel.empty();

    DateTime parsePlacedAt;
    final placedAtData = data['placedAt'];

    if (placedAtData is Timestamp) {
      parsePlacedAt = placedAtData.toDate();
    } else if (placedAtData is String) {
      parsePlacedAt = DateTime.tryParse(placedAtData) ?? DateTime.now();
    } else {
      parsePlacedAt = DateTime.now();
    }

    return OrderModel(
      id: snapshot.id,
      userId: data['userId'] ?? '',
      subOrders: (data['subOrders'] as List<dynamic>? ?? [])
          .map((e) => SubOrderModel.fromJson(Map<String, dynamic>.from(e)))
          .toList(),
      placedAt: parsePlacedAt,
      statusHistory: (data['statusHistory'] as List<dynamic>? ?? [])
          .map((e) => OrderStatusHistory.fromJson(Map<String, dynamic>.from(e)))
          .toList(),
    );
  }

}



// class OrderModel {
//   final String id;
//   final CartModel cart;
//   final DeliveryOptionModel deliveryOption;
//   final String paymentId;
//   final AddressModel deliveryAddress;
//   final AddressModel pickupAddress;
//   final RatingReviewModel? productReview; // Remove
//   final RatingReviewModel? driverReview;
//   final DateTime placedAt;
//   List<OrderStatusHistory> statusHistory;
//
//   OrderModel({
//     required this.id,
//     required this.cart,
//     required this.deliveryOption,
//     required this.paymentId,
//     required this.deliveryAddress,
//     required this.pickupAddress,
//     this.productReview,
//     this.driverReview,
//     required this.placedAt,
//     required this.statusHistory,
//   });
//
//   // Empty Order Model
//   static OrderModel empty() => OrderModel(
//         id: '',
//         cart: CartModel.empty(),
//         deliveryOption: DeliveryOptionModel.empty(),
//         paymentId: '',
//         deliveryAddress: AddressModel.empty(),
//         pickupAddress: AddressModel.empty(),
//         productReview: RatingReviewModel.empty(),
//         driverReview: RatingReviewModel.empty(),
//         placedAt: DateTime.now(),
//         statusHistory: [],
//       );
//
//   // toJson
//   Map<String, dynamic> toJson() {
//     return {
//       'id': id,
//       'cart': cart.toJson(),
//       'deliveryOption': deliveryOption.toJson(),
//       'paymentId': paymentId,
//       'deliveryAddress': deliveryAddress.toJson(),
//       'pickupAddress': pickupAddress.toJson(),
//       'productReview': productReview?.toJson(),
//       'driverReview': driverReview?.toJson(),
//       'placedAt': placedAt,
//       'statusHistory': statusHistory.map((e) => e.toJson()).toList(),
//     };
//   }
//
//   // Map Json oriented document snapshot from Firesbase to OrderModel
//   factory OrderModel.fromSnapshot(DocumentSnapshot<Map<String, dynamic>> json) {
//     if (json.data() == null) return OrderModel.empty();
//
//     final data = json.data()!;
//
//     return OrderModel(
//       id: json.id,
//       cart: CartModel.fromJson(data['cart'] ?? {}),
//       deliveryOption: data['deliveryOption'] != null
//           ? DeliveryOptionModel.fromJson(data['deliveryOption'])
//           : DeliveryOptionModel.empty(),
//
//       paymentId: data['paymentId'] ?? '',
//       deliveryAddress: AddressModel.fromJson(data['deliveryAddress'] ?? {}),
//       pickupAddress: AddressModel.fromJson(data['pickupAddress'] ?? {}),
//       productReview: data['productReview'] != null
//           ? RatingReviewModel.fromJson(data['productReview'])
//           : null,
//       driverReview: data['driverReview'] != null
//           ? RatingReviewModel.fromJson(data['driverReview'])
//           : null,
//       placedAt: (data['placedAt'] as Timestamp).toDate(),
//       statusHistory: (data['statusHistory'] as List? ?? [])
//           .map((item) => OrderStatusHistory.fromJson(item))
//           .toList(),
//     );
//   }
//
//
//   // copy with
//   OrderModel copyWith({
//     String? id,
//     CartModel? cart,
//     DeliveryOptionModel? deliveryOption,
//     String? paymentId,
//     AddressModel? deliveryAddress,
//     AddressModel? pickupAddress,
//     RatingReviewModel? productReview,
//     RatingReviewModel? driverReview,
//     DateTime? placedAt,
//     List<OrderStatusHistory>? statusHistory,
//   }) {
//     return OrderModel(
//       id: id ?? this.id,
//       cart: cart ?? this.cart,
//       deliveryOption: deliveryOption ?? this.deliveryOption,
//       paymentId: paymentId ?? this.paymentId,
//       deliveryAddress: deliveryAddress ?? this.deliveryAddress,
//       pickupAddress: pickupAddress ?? this.pickupAddress,
//       productReview: productReview ?? this.productReview,
//       driverReview: driverReview ?? this.driverReview,
//       placedAt: placedAt ?? this.placedAt,
//       statusHistory: statusHistory ?? this.statusHistory,
//     );
//   }
//
//   // toString Method
//   @override
//   String toString() {
//     return 'OrderModel{id: $id, cart: $cart, deliveryOption: $deliveryOption, paymentId: $paymentId, deliveryAddress: $deliveryAddress, pickupAddress: $pickupAddress, productReview: $productReview, driverReview: $driverReview, placedAt: $placedAt, statusHistory: $statusHistory}';
//   }
// }
