import 'dart:convert';

class StateTaxInfo {
  final double taxRate;
  final String type;
  final String licenseType;
  final String deliveryType;
  final String customerId;
  final String dispensaryId;
  final String deliveryPartnerId;
  final String infoForDriver;

  StateTaxInfo({
    required this.taxRate,
    required this.type,
    required this.licenseType,
    required this.deliveryType,
    required this.customerId,
    required this.dispensaryId,
    required this.deliveryPartnerId,
    required this.infoForDriver,
  });

  // Convert JSON to Dart object
  factory StateTaxInfo.fromJson(Map<String, dynamic> json) {
    return StateTaxInfo(
      taxRate: json['taxRate']?.toDouble() ?? 0.0,
      type: json['type'] ?? '',
      licenseType: json['licenseType'] ?? '',
      deliveryType: json['deliveryType'] ?? '',
      customerId: json['customerId'] ?? '',
      dispensaryId: json['dispensaryId'] ?? '',
      deliveryPartnerId: json['deliveryPartnerId'] ?? '',
      infoForDriver: json['infoForDriver'] ?? '',
    );
  }

  // Convert Dart object to JSON
  Map<String, dynamic> toJson() {
    return {
      'taxRate': taxRate,
      'type': type,
      'licenseType': licenseType,
      'deliveryType': deliveryType,
      'customerId': customerId,
      'dispensaryId': dispensaryId,
      'deliveryPartnerId': deliveryPartnerId,
      'infoForDriver': infoForDriver,
    };
  }

  @override
  String toString() {
    return jsonEncode(this.toJson());
  }
}
