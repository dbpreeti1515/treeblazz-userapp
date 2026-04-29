import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tree_blazz_01/features/shop/cart/controller/cart_controller.dart';
import 'package:tree_blazz_01/utils/comman/app_snackbar.dart';
import 'package:tree_blazz_01/utils/constant/app_colors.dart';
import 'package:tree_blazz_01/utils/utils.dart';

import '../../../../data/models/couponModel.dart';
import '../../../coupons/coupon_service.dart';

class CheckoutController extends GetxController {
  static CheckoutController get instance => Get.find<CheckoutController>();
  final cartController = CartController.instance;
  Rxn<CouponModel> appliedCoupon = Rxn<CouponModel>();
  RxDouble discountAmount = 0.0.obs;
  RxString couponMessage = ''.obs;
  RxBool isApplyingCoupon = false.obs;

  @override
  void onInit() {
    cartController.calculateOrderAmount();
    super.onInit();
  }

  var isScheduleVisible = false.obs;
  var isDeliveryNow = true.obs;
  late Future<DateTime?> selectedDate;
  RxString date = "".obs;
  late Future<TimeOfDay?> selectedTime;
  RxString time = "".obs;

  void changeIsScheduleVisible(bool value) {
    isDeliveryNow.value = value;
    isScheduleVisible.value = true;
    cartController.orderShipping.value = 0.0;
    cartController.calculateOrderAmount();
  }

  void changeIsDeliveryNow(bool value)async {
   await cartController.fetchStores();
    isDeliveryNow.value = value;
    isScheduleVisible.value = false;

  }

  // show date picker dialog
  void showDatePickerDialog(BuildContext context) {
    selectedDate = showDatePicker(
      context: context,
      // helpText: 'Your Date of Birth',
      initialDate: DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 3)),
      builder: (BuildContext context, Widget? child) {
        return Theme(
          data: ThemeData.light().copyWith(
            colorScheme: const ColorScheme.light(
              primary: AppColor.redColor,
              secondary: AppColor.redColor,
              onPrimary: Colors.white,
              surface: Colors.white,
              onSurface: Colors.black,
            ),
          ),
          child: child!,
        );
      },
    );
    selectedDate.then((value) {
      if (value == null) return;
      if (value.day < DateTime.now().day) {
        MySnackBar.showWarning(
            title: "Invalid Date", message: "Please select a valid date");
        return;
      }
      date.value = Utils.getFormattedDateSimple(value.millisecondsSinceEpoch);
    }, onError: (error) {
      if (kDebugMode) {
        print(error);
      }
    });
  }

  // show time picker dialog
  void showDialogTimePicker(BuildContext context) {
    final controller = CheckoutController.instance;
    controller.selectedTime = showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
      builder: (BuildContext context, Widget? child) {
        return Theme(
          data: ThemeData.light().copyWith(
            colorScheme: const ColorScheme.light(
              primary: AppColor.redColor,
              secondary: AppColor.redColor,
              onPrimary: Colors.white,
              surface: Colors.white,
              onSurface: Colors.black,
            ),
          ),
          child: child!,
        );
      },
    );
    controller.selectedTime.then((value) {
      if (value == null) return;
      DateTime now = DateTime.now();
      DateTime selectedDateTime = DateTime(
        now.year,
        now.month,
        now.day,
        value.hour,
        value.minute,
      );
      if (selectedDateTime.isBefore(now)) {
        MySnackBar.showWarning(
          title: "Invalid Time",
          message: "Please select a valid time",
        );
        return;
      }
      time.value = value.format(context);
    }, onError: (error) {
      if (kDebugMode) {
        print(error);
      }
    });
  }

   Future<void> applyCoupon({
    required String code,
    required double cartAmount,
    required String storeId,
    required List<String> productIds,
  }) async {
    try {
      print('\n🎯 === COUPON APPLICATION STARTED ===');
      print('Code: $code');
      print('Cart Amount: $cartAmount');
      print('Store ID: $storeId');
      print('Product IDs: $productIds');
      isApplyingCoupon.value = true;
      final service = CouponService();

      // Step 1: Fetch coupon from Firestore
      print('\n📦 STEP 1: Fetching coupon from Firestore...');
      final coupon = await service.getCouponByCode(code);

      if (coupon == null) {
        couponMessage.value = "❌ Coupon code not found in our system";
        print('❌ Coupon lookup failed: $code not found\n');
        return;
      }

      print('✅ Coupon found successfully\n');

      final now = DateTime.now();

      // Step 2: Validate coupon
      print('🔍 STEP 2: Validating coupon...');
      if (!coupon.isValid(now, cartAmount)) {
        couponMessage.value = "❌ Coupon has expired or is invalid";
        print('❌ Coupon validation failed\n');
        return;
      }
      print('✅ Coupon validation passed\n');

      // Step 3: Check applicability
      print('📍 STEP 3: Checking store/product applicability...');
      if (!coupon.isApplicable(
        storeId: storeId,
        cartProductIds: productIds,
      )) {
        couponMessage.value = "❌ This coupon is not applicable for your cart";
        print('❌ Coupon not applicable for store: $storeId\n');
        return;
      }
      print('✅ Coupon is applicable\n');

      // Step 4: Calculate discount
      print('💰 STEP 4: Calculating discount...');
      final discount = coupon.calculateDiscount(cartAmount);
      print('Discount Type: ${coupon.discountType}');
      print('Discount Value: ${coupon.discountValue}');
      print('Calculated Discount: $discount');
      print('Max Discount: ${coupon.maxDiscountAmount}');
      print('Final Discount: $discount\n');

      // Step 5: Update UI state
      print('✨ STEP 5: Updating UI state...');
      appliedCoupon.value = coupon;
      discountAmount.value = discount;
      couponMessage.value = "✅ Coupon applied successfully! Save ₹${discount.toStringAsFixed(2)}";
      print('Message: ${couponMessage.value}\n');

      // Step 6: Update cart totals
      print('🛒 STEP 6: Updating cart totals...');
      cartController.orderDiscount.value = discount;
      cartController.isPromoCodeApplied.value = true;
      cartController.calculateOrderAmount();
      print('✅ Cart updated with discount\n');

      print('🎉 === COUPON APPLICATION COMPLETE ===\n');

    } catch (e) {
      couponMessage.value = "❌ Something went wrong: $e";
      print('🚨 Exception in applyCoupon: $e\n');
    } finally {
      isApplyingCoupon.value = false;
    }
  }
  void removeCoupon() {
    appliedCoupon.value = null;
    discountAmount.value = 0.0;
    cartController.orderDiscount.value = 0.0;
    cartController.calculateOrderAmount();
  }
}
