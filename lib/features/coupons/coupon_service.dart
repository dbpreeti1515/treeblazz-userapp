import 'package:cloud_firestore/cloud_firestore.dart';

import '../../data/models/couponModel.dart';

class CouponService {
  final _db = FirebaseFirestore.instance;

  Future<List<CouponModel>> getActiveCoupons() async {
    final now = DateTime.now();

    final res = await _db
        .collection('coupons')
        .where('isActive', isEqualTo: true)
        .get();

    return res.docs
        .map((doc) => CouponModel.fromFirestore(doc))
        .where((c) => c.endDate.isAfter(now))
        .toList();
  }

  Future<CouponModel?> getCouponByCode(String code) async {
    final res = await _db
        .collection('Coupons')
        .where('code', isEqualTo: code)
        .limit(1)
        .get();

    if (res.docs.isEmpty) return null;

    return CouponModel.fromFirestore(res.docs.first);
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