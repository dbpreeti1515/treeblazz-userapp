class OrderStatusHistory {
  final String status;
  final DateTime startDate;
  final DateTime endDate;
  final String? reason;

  OrderStatusHistory({
    required this.status,
    required this.startDate,
    required this.endDate,
    this.reason,
  });

  // to json
  Map<String, dynamic> toJson() {
    return {
      'status': status,
      'startDate': startDate,
      'endDate': endDate,
      'reason': reason,
    };
  }
}
