// import 'package:get/get_rx/src/rx_types/rx_types.dart';
// import 'package:get/get_state_manager/src/simple/get_controllers.dart';
//
// import '../../../data/models/couponModel.dart';
// import 'coupon_service.dart';
//
// class CouponController extends GetxController {
//   final CouponService _service = CouponService();
//
//   RxList<CouponModel> coupons = <CouponModel>[].obs;
//   Rxn<CouponModel> appliedCoupon = Rxn<CouponModel>();
//
//   RxDouble discountAmount = 0.0.obs;
//
//   Future<void> loadCoupons() async {
//     coupons.value = await _service.getActiveCoupons();
//   }
//
//   Future<String> applyCoupon({
//     required String code,
//     required double cartAmount,
//     required String storeId,
//     required String userId,
//   }) async {
//     final coupon = await _service.getCouponByCode(code);
//
//     if (coupon == null) return "Invalid coupon";
//
//     final now = DateTime.now();
//
//     /// Step 1: Basic validation
//     if (!coupon.isValid(now, cartAmount)) {
//       return "Coupon expired or not valid";
//     }
//
//     /// Step 2: Store validation
//     if (coupon.applicableStoreIds.isNotEmpty &&
//         !coupon.applicableStoreIds.contains(storeId)) {
//       return "Coupon not applicable for this store";
//     }
//
//     /// Step 3: Usage limit (IMPORTANT)
//     if (coupon.usedCount >= coupon.usageLimit) {
//       return "Coupon usage limit reached";
//     }
//
//     /// Step 4: Calculate discount
//     final discount = coupon.calculateDiscount(cartAmount);
//
//     appliedCoupon.value = coupon;
//     discountAmount.value = discount;
//
//     return "Coupon applied successfully";
//   }
// }