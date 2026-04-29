import 'package:cloud_firestore/cloud_firestore.dart';

import '../../data/models/couponModel.dart';

class CouponService {
  final _db = FirebaseFirestore.instance;

  /// Fetch all active coupons that are valid (not expired)
  Future<List<CouponModel>> getActiveCoupons() async {
    final now = DateTime.now();

    final res = await _db
        .collection('coupons') // Lowercase to match database
        .where('isActive', isEqualTo: true)
        .get();

    return res.docs
        .map((doc) => CouponModel.fromFirestore(doc))
        .where((c) => c.startDate.isBefore(now) && c.endDate.isAfter(now))
        .toList();
  }

  /// Get a specific coupon by code with detailed logging
  Future<CouponModel?> getCouponByCode(String code) async {
    try {
      print('🔎 Searching for coupon code: $code');
      
      final res = await _db
          .collection('coupons') // ✅ Lowercase to match database
          .where('code', isEqualTo: code)
          .limit(1)
          .get();

      if (res.docs.isEmpty) {
        print('❌ Coupon not found in database: $code');
        return null;
      }

      final coupon = CouponModel.fromFirestore(res.docs.first);
      
      // Log coupon details for debugging
      print('✅ Coupon found: $code');
      print('   Active: ${coupon.isActive}');
      print('   Start Date: ${coupon.startDate}');
      print('   End Date: ${coupon.endDate}');
      print('   Min Order: ${coupon.minOrderAmount}');
      print('   Discount: ${coupon.discountValue}${coupon.discountType == 'percentage' ? '%' : '₹'}');
      print('   Used: ${coupon.usedCount}/${coupon.usageLimit}');

      return coupon;
    } catch (e) {
      print('🚨 Error fetching coupon: $e');
      return null;
    }
  }
}


// Future<void> seedCoupons() async {
//   final db = FirebaseFirestore.instance;
//
//   final batch = db.batch();
//
//   final coupons = [
//     {
//       "id": "coupon_1",
//       "code": "SAVE20",
//       "title": "20% OFF",
//       "description": "Get 20% off",
//       "discountType": "percentage",
//       "discountValue": 20,
//       "minOrderAmount": 500,
//       "maxDiscountAmount": 200,
//       "startDate": Timestamp.now(),
//       "endDate": Timestamp.fromDate(
//           DateTime.now().add(const Duration(days: 7))),
//       "usageLimit": 100,
//       "usagePerUser": 1,
//       "applicableType": "global",
//       "vendorId": null,
//       "productIds": [],
//       "isActive": true,
//       "createdBy": "admin",
//       "createdById": "admin_1",
//       "usedCount": 0,
//       "createdAt": Timestamp.now(),
//     },
//     {
//       "id": "coupon_2",
//       "code": "FLAT100",
//       "title": "Flat ₹100 OFF",
//       "description": "Flat discount",
//       "discountType": "fixed",
//       "discountValue": 100,
//       "minOrderAmount": 800,
//       "maxDiscountAmount": 100,
//       "startDate": Timestamp.now(),
//       "endDate": Timestamp.fromDate(
//           DateTime.now().add(const Duration(days: 10))),
//       "usageLimit": 50,
//       "usagePerUser": 1,
//       "applicableType": "vendor",
//       "vendorId": "store_123",
//       "productIds": [],
//       "isActive": true,
//       "createdBy": "partner",
//       "createdById": "store_123",
//       "usedCount": 0,
//       "createdAt": Timestamp.now(),
//     },
//     {
//       "id": "coupon_3",
//       "code": "NEW50",
//       "title": "₹50 OFF",
//       "description": "New user offer",
//       "discountType": "fixed",
//       "discountValue": 50,
//       "minOrderAmount": 300,
//       "maxDiscountAmount": 50,
//       "startDate": Timestamp.now(),
//       "endDate": Timestamp.fromDate(
//           DateTime.now().add(const Duration(days: 5))),
//       "usageLimit": 200,
//       "usagePerUser": 1,
//       "applicableType": "global",
//       "vendorId": null,
//       "productIds": [],
//       "isActive": true,
//       "createdBy": "admin",
//       "createdById": "admin_1",
//       "usedCount": 0,
//       "createdAt": Timestamp.now(),
//     }
//   ];
//
//   for (var coupon in coupons) {
//     final docRef = db.collection('coupons').doc(coupon['id'] as String);
//     batch.set(docRef, coupon);
//   }
//
//   await batch.commit();
// }