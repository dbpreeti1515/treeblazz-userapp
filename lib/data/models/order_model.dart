import 'package:flutter/foundation.dart';
import 'package:tree_blazz_01/data/models/cart_model.dart';
import 'package:tree_blazz_01/data/models/rating_review_model.dart';
import 'package:tree_blazz_01/data/models/user_model.dart';

import '../../utils/constant/enum.dart';
import 'cart_item_model.dart';
import 'order_status_history_model.dart';
import 'products.dart';

// class OrderModel {
//   final String id;
//   final String date;
//   final String time;
//   final PaymentMode paymentMode;
//   List<Product> products;
//   NewOrderStatus status;
//   final String storeName;
//   final double subTotal;
//   final double tax;
//   final double deliveryCharges;
//   final double discount;
//   final double total;
//   final String deliveryAddress;
//   final String pickupAddress;
//   // add user details also

//   OrderModel({
//     required this.id,
//     required this.date,
//     required this.time,
//     required this.paymentMode,
//     required this.products,
//     required this.status,
//     required this.storeName,
//     required this.subTotal,
//     required this.tax,
//     required this.deliveryCharges,
//     required this.discount,
//     required this.total,
//     required this.deliveryAddress,
//     required this.pickupAddress,
//   });

//   //
//   static OrderModel empty() => OrderModel(
//         id: "",
//         date: "",
//         time: "",
//         paymentMode: PaymentMode.paySwifter,
//         products: [],
//         status: NewOrderStatus.readyForPickup,
//         storeName: "",
//         subTotal: 0,
//         tax: 0,
//         deliveryCharges: 0,
//         discount: 0,
//         total: 0,
//         deliveryAddress: '',
//         pickupAddress: '',
//       );
// }

class OrderModel {
  final String id;
  final String userId;
  final String storeId;
  final DateTime placedAt;
  final CartModel cart;
  final String paymentId;
  final String cupon;
  final String deliveryAddress;
  final RatingReviewModel review;
  final List<OrderStatusHistory> statusHistory;

  OrderModel({
    required this.id,
    required this.userId,
    required this.storeId,
    required this.placedAt,
    required this.cart,
    required this.paymentId,
    required this.cupon,
    required this.deliveryAddress,
    required this.review,
    required this.statusHistory,
  });

  static OrderModel empty() => OrderModel(
        id: "",
        userId: "",
        storeId: "",
        placedAt: DateTime.now(),
        cart: CartModel.empty(),
        paymentId: "",
        cupon: "",
        deliveryAddress: "",
        review: RatingReviewModel.empty(),
        statusHistory: [],
      );

  // toJson
  Map<String, dynamic> toJson() {
    return {
      'userId': userId,
      'storeId': storeId,
      'placedAt': placedAt,
      'cart': cart.toJson(),
      'paymentId': paymentId,
      'cupon': cupon,
      'deliveryAddress': deliveryAddress,
      'review': review.toJson(),
      'statusHistory': statusHistory.map((item) => item.toJson()).toList(),
    };
  }
}
