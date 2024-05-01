import 'package:tree_blazz_01/utils/constant/enum.dart';

class OrderStatusHistory {
  final NewOrderStatus status;
  final DateTime startDate;
  final DateTime? endDate;
  final String? reason;

  OrderStatusHistory({
    required this.status,
    required this.startDate,
    this.endDate,
    this.reason,
  });

  // to json
  Map<String, dynamic> toJson() {
    return {
      'status': status.toString().split('.').last,
      'startDate': startDate,
      'endDate': endDate,
      'reason': reason,
    };
  }

  // fromJson
  factory OrderStatusHistory.fromJson(Map<String, dynamic> data) {
    return OrderStatusHistory(
      status: NewOrderStatus.values.firstWhere(
          (e) => e.toString() == 'NewOrderStatus.${data['status']}'),
      startDate: data['startDate'].toDate(),
      endDate: data['endDate']?.toDate(),
      reason: data['reason'],
    );
  }

  // toString
  @override
  String toString() {
    return 'OrderStatusHistory(status: $status, startDate: $startDate, endDate: $endDate, reason: $reason)';
  }
}
