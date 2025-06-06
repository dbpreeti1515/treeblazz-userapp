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
  final String paymentId;
  final List<OrderStatusHistory> statusHistory;
  final ShipmentModel? shipment;
  final String? assignedDriverId;

  SubOrderModel({
    required this.id,
    required this.storeId,
    required this.items,
    required this.deliveryOption,
    required this.deliveryAddress,
    required this.paymentId,
    required this.statusHistory,
    this.shipment,
    this.assignedDriverId,
  });
  SubOrderModel copyWith({
    String? id,
    String? paymentId,
    List<OrderStatusHistory>? statusHistory,
    String? assignedDriverId,
    ShipmentModel? shipment,
    String? storeId,
    AddressModel? deliveryAddress,
    DeliveryOptionModel? deliveryOption,
    List<OrderItemModel>? items,
  }) {
    return SubOrderModel(
      id: id ?? this.id,
      paymentId: paymentId ?? this.paymentId,
      statusHistory: statusHistory ?? this.statusHistory,
      assignedDriverId: assignedDriverId ?? this.assignedDriverId,
      shipment: shipment ?? this.shipment,
      storeId: storeId ?? this.storeId,
      deliveryAddress: deliveryAddress ?? this.deliveryAddress,
      deliveryOption: deliveryOption ?? this.deliveryOption,
      items: items ?? this.items,
    );
  }


  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'storeId': storeId,
      'items': items.map((e) => e.toJson()).toList(),
      'deliveryOption': deliveryOption.toJson(),
      'deliveryAddress': deliveryAddress.toJson(),
      'paymentId': paymentId,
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
      deliveryOption:
      DeliveryOptionModel.fromJson(json['deliveryOption'] ?? {}),
      deliveryAddress: AddressModel.fromJson(json['deliveryAddress'] ?? {}),
      paymentId: json['paymentId'] ?? '',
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