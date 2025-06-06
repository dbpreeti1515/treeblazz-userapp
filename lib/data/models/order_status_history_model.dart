import 'package:cloud_firestore/cloud_firestore.dart';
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
      'startDate': startDate.toIso8601String(),
      'endDate': endDate?.toIso8601String(),
      'reason': reason,
    };
  }

  factory OrderStatusHistory.fromJson(Map<String, dynamic> data) {
    DateTime parseDate(dynamic date) {
      if (date == null) return DateTime.now();
      if (date is Timestamp) {
        return date.toDate();
      } else if (date is DateTime) {
        return date;
      } else if (date is String) {
        return DateTime.parse(date);
      }
      throw Exception('Invalid date format');
    }

    return OrderStatusHistory(
      status: NewOrderStatus.values.firstWhere(
            (e) => e.toString() == 'NewOrderStatus.${data['status']}',
        orElse: () => NewOrderStatus.placed,
      ),
      startDate: parseDate(data['startDate']),
      endDate: data['endDate'] != null ? parseDate(data['endDate']) : null,
      reason: data['reason'],
    );
  }

  // fromJson

  // toString
  @override
  String toString() {
    return 'OrderStatusHistory(status: $status, startDate: $startDate, endDate: $endDate, reason: $reason)';
  }
}
