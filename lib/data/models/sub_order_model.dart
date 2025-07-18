import 'package:tree_blazz_01/data/models/shipment_model.dart';

import 'address_model.dart';
import 'delivery_options_model.dart';
import 'order_item_model.dart';
import 'order_status_history_model.dart';
class SubOrderModel {
  final String id;
  final String storeId;
  final List<OrderItemModel> items;
  final DeliveryOptionModel deliveryOption;
  final AddressModel deliveryAddress;
  final AddressModel pickUpAddress;
  final String paymentId;
  final String userId;
  final List<OrderStatusHistory> statusHistory;
  final ShipmentModel? shipment;
  final String? assignedDriverId;

  SubOrderModel({
    required this.id,
    required this.storeId,
    required this.items,
    required this.deliveryOption,
    required this.deliveryAddress,
    required this.pickUpAddress,
    required this.paymentId,
    required this.userId,
    required this.statusHistory,
    this.shipment,
    this.assignedDriverId,
  });

  SubOrderModel copyWith({
    String? id,
    String? storeId,
    List<OrderItemModel>? items,
    DeliveryOptionModel? deliveryOption,
    AddressModel? deliveryAddress,
    AddressModel? pickUpAddress,
    String? paymentId,
    String? userId,
    List<OrderStatusHistory>? statusHistory,
    ShipmentModel? shipment,
    String? assignedDriverId,
  }) {
    return SubOrderModel(
      id: id ?? this.id,
      storeId: storeId ?? this.storeId,
      items: items ?? this.items,
      deliveryOption: deliveryOption ?? this.deliveryOption,
      deliveryAddress: deliveryAddress ?? this.deliveryAddress,
      pickUpAddress: pickUpAddress ?? this.pickUpAddress,
      paymentId: paymentId ?? this.paymentId,
      userId: userId ?? this.userId,
      statusHistory: statusHistory ?? this.statusHistory,
      shipment: shipment ?? this.shipment,
      assignedDriverId: assignedDriverId ?? this.assignedDriverId,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'storeId': storeId,
      'items': items.map((e) => e.toJson()).toList(),
      'deliveryOption': deliveryOption.toJson(),
      'deliveryAddress': deliveryAddress.toJson(),
      'pickUpAddress': pickUpAddress.toJson(),
      'paymentId': paymentId,
      'userId': userId,
      'statusHistory': statusHistory.map((e) => e.toJson()).toList(),
      'shipment': shipment?.toJson(),
      'assignedDriverId': assignedDriverId,
    };
  }

  factory SubOrderModel.fromJson(Map<String, dynamic> json) {
    return SubOrderModel(
      id: json['id'] ?? '',
      storeId: json['storeId'] ?? '',
      items: (json['items'] as List? ?? [])
          .map((e) => OrderItemModel.fromJson(e))
          .toList(),
      deliveryOption: DeliveryOptionModel.fromJson(json['deliveryOption'] ?? {}),
      deliveryAddress: AddressModel.fromJson(json['deliveryAddress'] ?? {}),
      pickUpAddress: AddressModel.fromJson(json['pickUpAddress'] ?? {}),
      paymentId: json['paymentId'] ?? '',
      userId: json['userId'] ?? '',
      statusHistory: (json['statusHistory'] as List? ?? [])
          .map((e) => OrderStatusHistory.fromJson(e))
          .toList(),
      shipment: json['shipment'] != null
          ? ShipmentModel.fromJson(json['shipment'])
          : null,
      assignedDriverId: json['assignedDriverId'],
    );
  }
}
