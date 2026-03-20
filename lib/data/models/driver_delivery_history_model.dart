import '../../utils/constant/enum.dart';
import 'address_model.dart';

class DriverDeliveryHistory {
  final String orderId;
  final DateTime? pickupTime;
  final DateTime? deliveryTime;
  final OrderStatus deliveryStatus;
  final AddressModel deliveryAddress;
  final String recipientName;
  final String recipientPhoneNumber;

  DriverDeliveryHistory({
    required this.orderId,
    required this.pickupTime,
    required this.deliveryTime,
    required this.deliveryStatus,
    required this.deliveryAddress,
    required this.recipientName,
    required this.recipientPhoneNumber,
  });

  factory DriverDeliveryHistory.fromJson(Map<String, dynamic> json) {
    return DriverDeliveryHistory(
      orderId: json['orderId'] as String,
      pickupTime: json['pickupTime'] != null
          ? DateTime.parse(json['pickupTime'] as String)
          : null,
      deliveryTime: json['deliveryTime'] != null
          ? DateTime.parse(json['deliveryTime'] as String)
          : null,
      deliveryStatus: OrderStatus.values.firstWhere(
              (e) => e.toString() == 'OrderStatus.${json['deliveryStatus'] as String}'),
      deliveryAddress: AddressModel.fromJson(json['deliveryAddress'] as Map<String, dynamic>),
      recipientName: json['recipientName'] as String,
      recipientPhoneNumber: json['recipientPhoneNumber'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'orderId': orderId,
      'pickupTime': pickupTime?.toIso8601String(),
      'deliveryTime': deliveryTime?.toIso8601String(),
      'deliveryStatus': deliveryStatus.toString().split('.').last,
      'deliveryAddress': deliveryAddress.toJson(),
      'recipientName': recipientName,
      'recipientPhoneNumber': recipientPhoneNumber,
    };
  }
  static DriverDeliveryHistory empty() {
    return DriverDeliveryHistory(
      orderId: '',
      pickupTime: null,
      deliveryTime: null,
      deliveryStatus: OrderStatus.placed,
      deliveryAddress: AddressModel.empty(),
      recipientName: '',
      recipientPhoneNumber: '',
    );
  }
}
