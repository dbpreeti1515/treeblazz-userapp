import 'dart:developer';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tree_blazz_01/features/shop/checkout/controller/checkout_controller.dart';

import '../../../controllers/user_controller.dart';
import '../../../utils/constant/enum.dart';
import '../../shop/cart/controller/cart_controller.dart';
import 'aeropay_controller.dart';

/// Controller for handling payment flow orchestration
///
/// This controller coordinates between the UI and AeropayController,
/// managing the overall payment flow logic.
class PaymentHandleController extends GetxController {
  // ============================================================================
  // Singleton Instance
  // ============================================================================

  static PaymentHandleController get instance =>
      Get.find<PaymentHandleController>();

  // ============================================================================
  // Dependencies
  // ============================================================================

  final AeropayController aeroPayController = AeropayController.instance;
  final UserController userController = UserController.instance;
  final CheckoutController checkoutController =Get.find<CheckoutController>();

  // ============================================================================
  // Public Methods
  // ============================================================================

  /// Handles the continue action when user clicks continue button
  ///
  /// Determines the payment flow type based on whether user has an existing
  /// Aeropay account and routes to appropriate flow.
  Future<void> handleContinueAction(BuildContext context) async {
    aeroPayController.isLoading.value = true;

    final hasAeropayUserId = userController.user.value.aeropayUserId.isNotEmpty;

    log('🔍 Checking Aeropay user status: hasAeropayUserId=$hasAeropayUserId');

    if (hasAeropayUserId) {
      // Returning user - has existing Aeropay account
      log('👤 Returning user flow');
      aeroPayController.userTreeblazz.value =
          userController.user.value.aeropayUserId;
      await handleLinkAndSplitPay(context, PaymentFlowType.returningUser);
    } else {
      // New/Network user - needs to create or verify account
      log('🆕 New/Network user flow');
      await handleLinkAndSplitPay(context, PaymentFlowType.networkUser);
    }
  }

  /// Handles linking bank account and initiating split payment
  ///
  /// [context] - Build context for showing dialogs
  /// [paymentFlowType] - Type of payment flow to execute
  Future<void> handleLinkAndSplitPay(
    BuildContext context,
    PaymentFlowType paymentFlowType,
  ) async {
    try {
      // Initialize payment flow
      await aeroPayController.initiateSplitPayment(
        paymentFlowType,
        context: context,
      );
    } catch (e) {
      aeroPayController.isLoading.value = false;
      _showErrorSnackbar(
        'Error',
        'Failed to initialize payment: ${e.toString()}',
      );
      return;
    }

    try {
      // Check if bank account is selected and user is confirmed
      if (aeroPayController.bankId.value.isNotEmpty) {
        if (!aeroPayController.isUserConfirmed.value) {
          aeroPayController.isLoading.value = false;
          _showErrorSnackbar(
            'Action Required',
            'Please complete Aeropay verification to continue.',
            backgroundColor: Colors.orangeAccent,
          );
          return;
        }

        // Proceed with split transactions
        final orderTotalDollars = CartController.instance.orderTotal.value;
        await aeroPayController.createSplitTransactions(
          bankAccountId: aeroPayController.bankId.value,
          userId: aeroPayController.userTreeblazz.value,
          tokenA: aeroPayController.tokenTreeblazzForMerchantToken.value,
          tokenB:
              aeroPayController.tokenDispensaryPartnerForMerchantToken.value,
          tokenC: aeroPayController.tokenDeliveryPartnerzForMerchantToken.value,
          totalAmount: orderTotalDollars,
        );
        final coupon = checkoutController.appliedCoupon.value;

        if (coupon != null) {
          await FirebaseFirestore.instance
              .collection('coupons')
              .doc(coupon.id)
              .update({
            "usedCount": FieldValue.increment(1),
          });
        }
        // await FirebaseFirestore.instance
        //     .collection('coupons')
        //     .doc(checkoutController.appliedCoupon.value!.id)
        //     .update({
        //   "usedCount": FieldValue.increment(1),
        // });
      }
      // If no bank account selected, the flow will continue in AeropayController
      // (either showing account selection dialog or opening Aerosync widget)
    } catch (e) {
      aeroPayController.isLoading.value = false;
      _showErrorSnackbar(
        'Error',
        'Failed to process payment: ${e.toString()}',
      );
    }
  }

  // ============================================================================
  // Private Methods
  // ============================================================================

  /// Shows error snackbar with consistent styling
  void _showErrorSnackbar(
    String title,
    String message, {
    Color? backgroundColor,
  }) {
    Get.snackbar(
      title,
      message,
      backgroundColor: backgroundColor ?? Colors.redAccent,
      colorText: Colors.white,
      snackPosition: SnackPosition.BOTTOM,
    );
  }
}
