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
      final service = CouponService();

      final coupon = await service.getCouponByCode(code);

      if (coupon == null) {
        couponMessage.value = "Invalid coupon";
        return;
      }

      final now = DateTime.now();

      /// 1. Validate
      if (!coupon.isValid(now, cartAmount)) {
        couponMessage.value = "Coupon expired or invalid";
        return;
      }

      /// 2. Applicability
      if (!coupon.isApplicable(
        storeId: storeId,
        cartProductIds: productIds,
      )) {
        couponMessage.value = "Not applicable for this cart";
        return;
      }

      /// 3. Calculate discount
      final discount = coupon.calculateDiscount(cartAmount);

      appliedCoupon.value = coupon;
      discountAmount.value = discount;
      couponMessage.value = "Coupon applied successfully";

      /// 4. Update cart totals
      cartController.orderDiscount.value = discount;
      cartController.calculateOrderAmount();

    } catch (e) {
      couponMessage.value = "Something went wrong";
    }
  }
  void removeCoupon() {
    appliedCoupon.value = null;
    discountAmount.value = 0.0;
    cartController.orderDiscount.value = 0.0;
    cartController.calculateOrderAmount();
  }
}
