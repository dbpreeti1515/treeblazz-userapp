import '../../utils/constant/enum.dart';
import 'order_status_history_model.dart';

class ShipmentModel {
  final String shipmentId;
  final String trackingNumber;
  final String driverId;
  final String vehicleInfo;
  final NewOrderStatus currentStatus;
  final DateTime estimatedDeliveryTime;
  final List<OrderStatusHistory> statusHistory;

  ShipmentModel({
    required this.shipmentId,
    required this.trackingNumber,
    required this.driverId,
    required this.vehicleInfo,
    required this.currentStatus,
    required this.estimatedDeliveryTime,
    required this.statusHistory,
  });

  Map<String, dynamic> toJson() {
    return {
      'shipmentId': shipmentId,
      'trackingNumber': trackingNumber,
      'driverId': driverId,
      'vehicleInfo': vehicleInfo,
      'currentStatus': currentStatus.toString().split('.').last,
      'estimatedDeliveryTime': estimatedDeliveryTime.toIso8601String(),
      'statusHistory': statusHistory.map((e) => e.toJson()).toList(),
    };
  }

  factory ShipmentModel.fromJson(Map<String, dynamic> json) {
    return ShipmentModel(
      shipmentId: json['shipmentId'] ?? '',
      trackingNumber: json['trackingNumber'] ?? '',
      driverId: json['driverId'] ?? '',
      vehicleInfo: json['vehicleInfo'] ?? '',
      currentStatus: NewOrderStatus.values.firstWhere(
              (e) => e.toString() == 'NewOrderStatus.${json['currentStatus']}'),
      estimatedDeliveryTime: DateTime.parse(json['estimatedDeliveryTime']),
      statusHistory: (json['statusHistory'] as List? ?? [])
          .map((e) => OrderStatusHistory.fromJson(e))
          .toList(),
    );
  }
}
