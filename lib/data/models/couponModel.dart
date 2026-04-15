// class CouponModel {
//   final String code;
//   final String description;
//   final DateTime validFrom;
//   final DateTime validTo;
//   final double discountPercentage;
//   final double maxDiscountAmount;
//   final double minOrderAmount;
//   final List<String> applicableStoreIds;
//   final bool isActive;
//
//   CouponModel({
//     required this.code,
//     required this.description,
//     required this.validFrom,
//     required this.validTo,
//     required this.discountPercentage,
//     required this.maxDiscountAmount,
//     required this.minOrderAmount,
//     required this.applicableStoreIds,
//     required this.isActive,
//   });
//
//   bool isValid(DateTime now, double orderAmount) {
//     return isActive &&
//         now.isAfter(validFrom) &&
//         now.isBefore(validTo) &&
//         orderAmount >= minOrderAmount;
//   }
//
//   double calculateDiscount(double orderAmount) {
//     final discount = orderAmount * (discountPercentage / 100);
//     return discount > maxDiscountAmount ? maxDiscountAmount : discount;
//   }
//
//   Map<String, dynamic> toJson() => {
//     'code': code,
//     'description': description,
//     'validFrom': validFrom.toIso8601String(),
//     'validTo': validTo.toIso8601String(),
//     'discountPercentage': discountPercentage,
//     'maxDiscountAmount': maxDiscountAmount,
//     'minOrderAmount': minOrderAmount,
//     'applicableStoreIds': applicableStoreIds,
//     'isActive': isActive,
//   };
//
//   factory CouponModel.fromJson(Map<String, dynamic> json) => CouponModel(
//     code: json['code'],
//     description: json['description'],
//     validFrom: DateTime.parse(json['validFrom']),
//     validTo: DateTime.parse(json['validTo']),
//     discountPercentage: (json['discountPercentage'] as num).toDouble(),
//     maxDiscountAmount: (json['maxDiscountAmount'] as num).toDouble(),
//     minOrderAmount: (json['minOrderAmount'] as num).toDouble(),
//     applicableStoreIds:
//     List<String>.from(json['applicableStoreIds'] ?? []),
//     isActive: json['isActive'],
//   );
// }
class CouponModel {
  final String id;
  final String code;
  final String description;

  final DateTime validFrom;
  final DateTime validTo;

  final double discountPercentage;
  final double maxDiscountAmount;
  final double minOrderAmount;

  final List<String> applicableStoreIds;

  final bool isActive;

  final int usageLimit;
  final int usagePerUser;
  final int usedCount;
  final String createdBy; // admin / partner
  final String createdById;

  CouponModel({
    required this.id,
    required this.code,
    required this.description,
    required this.validFrom,
    required this.validTo,
    required this.discountPercentage,
    required this.maxDiscountAmount,
    required this.minOrderAmount,
    required this.applicableStoreIds,
    required this.isActive,
    required this.usageLimit,
    required this.usagePerUser,
    required this.usedCount,
    required this.createdBy,
    required this.createdById,
  });
}