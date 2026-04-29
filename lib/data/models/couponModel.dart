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
import 'package:cloud_firestore/cloud_firestore.dart';


class CouponModel {
  final String id;

  final String code;
  final String title;
  final String description;

  final String discountType; // percentage / fixed
  final double discountValue;

  final double minOrderAmount;
  final double maxDiscountAmount;

  final DateTime startDate;
  final DateTime endDate;

  final int usageLimit;
  final int usagePerUser;
  final int usedCount;

  final String applicableType; // global / vendor / product
  final String? vendorId;
  final List<String> productIds;

  final bool isActive;

  final String createdBy;
  final String createdById;

  final DateTime createdAt;

  CouponModel({
    required this.id,
    required this.code,
    required this.title,
    required this.description,
    required this.discountType,
    required this.discountValue,
    required this.minOrderAmount,
    required this.maxDiscountAmount,
    required this.startDate,
    required this.endDate,
    required this.usageLimit,
    required this.usagePerUser,
    required this.usedCount,
    required this.applicableType,
    this.vendorId,
    required this.productIds,
    required this.isActive,
    required this.createdBy,
    required this.createdById,
    required this.createdAt,
  });

  factory CouponModel.fromFirestore(
      DocumentSnapshot<Map<String, dynamic>> doc) {
    final json = doc.data()!;

    return CouponModel(
      id: doc.id,
      code: json['code'] ?? '',
      title: json['title'] ?? '',
      description: json['description'] ?? '',

      discountType: json['discountType'] ?? 'percentage',
      discountValue: (json['discountValue'] ?? 0).toDouble(),

      minOrderAmount: (json['minOrderAmount'] ?? 0).toDouble(),
      maxDiscountAmount: (json['maxDiscountAmount'] ?? 0).toDouble(),

      startDate: (json['startDate'] as Timestamp).toDate(),
      endDate: (json['endDate'] as Timestamp).toDate(),

      usageLimit: json['usageLimit'] ?? 0,
      usagePerUser: json['usagePerUser'] ?? 1,
      usedCount: json['usedCount'] ?? 0,

      applicableType: json['applicableType'] ?? 'global',
      vendorId: json['vendorId'],
      productIds: List<String>.from(json['productIds'] ?? []),

      isActive: json['isActive'] ?? false,

      createdBy: json['createdBy'] ?? '',
      createdById: json['createdById'] ?? '',

      createdAt: (json['createdAt'] as Timestamp).toDate(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'code': code,
      'title': title,
      'description': description,
      'discountType': discountType,
      'discountValue': discountValue,
      'minOrderAmount': minOrderAmount,
      'maxDiscountAmount': maxDiscountAmount,
      'startDate': Timestamp.fromDate(startDate),
      'endDate': Timestamp.fromDate(endDate),
      'usageLimit': usageLimit,
      'usagePerUser': usagePerUser,
      'usedCount': usedCount,
      'applicableType': applicableType,
      'vendorId': vendorId,
      'productIds': productIds,
      'isActive': isActive,
      'createdBy': createdBy,
      'createdById': createdById,
      'createdAt': Timestamp.fromDate(createdAt),
    };
  }

  /// Validation with detailed logging
  bool isValid(DateTime now, double orderAmount) {
    print('\n📋 === COUPON VALIDATION DETAILS ===');
    print('   Code: $code');
    print('   Current Time: $now');
    print('   Is Active: $isActive');
    
    // Check if active
    if (!isActive) {
      print('   ❌ FAILED: Coupon is inactive');
      return false;
    }
    
    // Check start date
    final afterStart = now.isAfter(startDate);
    print('   Start Date: $startDate (is after current time: $afterStart)');
    if (!afterStart) {
      print('   ❌ FAILED: Coupon has not started yet');
      return false;
    }
    
    // Check end date
    final beforeEnd = now.isBefore(endDate);
    print('   End Date: $endDate (is before current time: $beforeEnd)');
    if (!beforeEnd) {
      print('   ❌ FAILED: Coupon has expired');
      return false;
    }
    
    // Check minimum order amount
    print('   Order Amount: $orderAmount (minimum: $minOrderAmount)');
    if (orderAmount < minOrderAmount) {
      print('   ❌ FAILED: Order amount is less than minimum');
      return false;
    }
    
    // Check usage limit
    print('   Usage: $usedCount / $usageLimit');
    if (usedCount >= usageLimit) {
      print('   ❌ FAILED: Usage limit exceeded');
      return false;
    }
    
    print('   ✅ VALIDATION PASSED');
    print('=================================\n');
    return true;
  }

  /// Discount calculation
  double calculateDiscount(double orderAmount) {
    if (discountType == "percentage") {
      final discount = orderAmount * (discountValue / 100);
      return discount > maxDiscountAmount
          ? maxDiscountAmount
          : discount;
    } else {
      return discountValue;
    }
  }
  bool isApplicable({
    required String storeId,
    required List<String> cartProductIds,
  }) {
    if (applicableType == "global") return true;

    if (applicableType == "vendor") {
      return vendorId == storeId;
    }

    if (applicableType == "product") {
      return cartProductIds.any((id) => productIds.contains(id));
    }

    return false;
  }
}
