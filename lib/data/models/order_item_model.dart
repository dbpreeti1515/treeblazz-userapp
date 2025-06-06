import 'package:tree_blazz_01/data/models/shipment_model.dart';

import '../../utils/constant/enum.dart';
import 'cart_item_model.dart';
import 'order_status_history_model.dart';

class OrderItemModel {
  final CartItemProduct product;
  final int quantity;
  List<OrderStatusHistory> statusHistory;
  ShipmentModel? shipment;
  double rating;  // Mutable rating value

  OrderItemModel({
    required this.product,
    required this.quantity,
    required this.statusHistory,
    this.shipment,
    this.rating = 0.0,  // Initialize rating to 0.0
  });
  OrderItemModel copyWith({
    CartItemProduct? product,
    int? quantity,
    List<OrderStatusHistory>? statusHistory,
    ShipmentModel? shipment,
    double? rating,
  }) {
    return OrderItemModel(
      product: product ?? this.product,
      quantity: quantity ?? this.quantity,
      statusHistory: statusHistory ?? this.statusHistory,
      shipment: shipment ?? this.shipment,
      rating: rating ?? this.rating,
    );
  }

  bool get isCancelled {
    return statusHistory.any((s) =>
    s.status == NewOrderStatus.cancelledByUser ||
        s.status == NewOrderStatus.cancelledBySeller);
  }

  Map<String, dynamic> toJson() {
    return {
      'product': product.toJson(),
      'quantity': quantity,
      'statusHistory': statusHistory.map((e) => e.toJson()).toList(),
      'shipment': shipment?.toJson(),
      'rating': rating,
    };
  }

  factory OrderItemModel.fromJson(Map<String, dynamic> data) {
    return OrderItemModel(
      product: CartItemProduct.fromJson(data['product']),
      quantity: data['quantity'] ?? 0,
      statusHistory: (data['statusHistory'] as List? ?? [])
          .map((e) => OrderStatusHistory.fromJson(e))
          .toList(),
      shipment: data['shipment'] != null
          ? ShipmentModel.fromJson(data['shipment'])
          : null,
      rating: (data['rating'] as num?)?.toDouble() ?? 0.0,
    );
  }
}

