import 'dart:convert';
import 'dart:developer';

import 'package:aerosync_flutter_sdk/aerosync_flutter_SDK.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tree_blazz_01/features/payment/controller/payment_controller.dart';
import 'package:tree_blazz_01/utils/constant/enum.dart';

import '../../../controllers/user_controller.dart';
import '../../../data/models/bank_account_details_model.dart';
import '../../shop/cart/controller/cart_controller.dart';
import '../../shop/payment/controller/payment_controller.dart';
import 'aeropay_controller.dart';

// removed duplicate imports

class PaymentHandleController extends GetxController {
  static PaymentHandleController get instance =>
      Get.find<PaymentHandleController>();
  final AeropayController aeroPayController = AeropayController.instance;
  final AeropayPaymentController paymentController =
      Get.put(AeropayPaymentController());
  final userController = UserController.instance;

  final double orderTotalDollars = CartController.instance.orderTotal.value;
  void handleContinueAction(
    BuildContext context,

  ) async {
    aeroPayController.isLoading.value = true;

    log('here aeropay value ${userController.user.value.aeropayUserId!=''}'
        ' and ${userController.user.value.aeropayUserId.isNotEmpty} and ${userController.user.value.aeropayUserId}');

    if(userController.user.value.aeropayUserId!='' &&  userController.user.value.aeropayUserId.isNotEmpty){

      aeroPayController.userTreeblazz.value   = userController.user.value.aeropayUserId;
      log('here aeropay value ${userController.user.value.aeropayUserId} and ${aeroPayController.userTreeblazz.value}');
     // _handleSplitBankAccountSelection(context,userController.user.value.aeropayUserId);
      handleLinkAndSplitPay(context, PaymentFlowType.returningUser,);
    }else{
      log('here aeropay value ${userController.user.value.aeropayUserId}');
       handleLinkAndSplitPay(context,PaymentFlowType.networkUser);
     }

  }

  /// For linking a new bank and then triggering split payment

  void handleLinkAndSplitPay(
    BuildContext context,
      PaymentFlowType paymentFlowType,
  ) async {
    try {
      // Loading is already set to true in handleContinueActio
      await aeroPayController.initiateSplitPayment(
         paymentFlowType,
          context: context);
      // await paymentController.returnUser(userId,context);
    } catch (e) {
      aeroPayController.isLoading.value = false;
      Get.snackbar("Error", "Failed to initialize payment: ${e.toString()}",
          backgroundColor: Colors.redAccent);
      return;
    }

    try {
      // If API reported an existing Aeropay user, we already handled MFA/selection
      if ( aeroPayController.bankId.value.isNotEmpty) {
        if (!aeroPayController.isUserConfirmed.value) {
          aeroPayController.isLoading.value = false;
          Get.snackbar("Action Required",
              "Please complete Aeropay verification to continue.",
              backgroundColor: Colors.orangeAccent);
          return;
        }

        final double orderTotalDollars =
            CartController.instance.orderTotal.value;
        // Loading will be managed by createSplitTransactions
        await aeroPayController.createSplitTransactions(
          bankAccountId: aeroPayController.bankId.value,
          userId: aeroPayController.userTreeblazz.value,
          tokenA: aeroPayController.tokenTreeblazzForMerchantToken.value,
          tokenB:
              aeroPayController.tokenDispensaryPartnerForMerchantToken.value,
          tokenC: aeroPayController.tokenDeliveryPartnerzForMerchantToken.value,
          totalAmount: orderTotalDollars,
        );
        return;
      }

      // For new user, open Aerosync widget
      // Navigator.push(
      //   context,
      //   MaterialPageRoute(
      //     builder: (context) => AerosyncSDKPage(
      //       env: "sandbox",
      //       token: aeroPayController.aerosyncToken.value,
      //       style: {
      //         'width': '${MediaQuery.of(context).size.width * 0.85}',
      //         'height': '${MediaQuery.of(context).size.height * 0.75}',
      //         'bgColor': '#FAFAFA',
      //       },
      //       theme: "light",
      //       deeplink: aeroPayController.deeplink.value,
      //       consumerId: aeroPayController.consumerId.value,
      //       handleMFA: false,
      //       jobId: "",
      //       userId: aeroPayController.userTreeblazz.value,
      //       onEvent: (eventType, data) =>
      //           print("Aerosync Event: $eventType $data"),
      //       onSuccess: (eventType, data) async {
      //         final successData = (data is String)
      //             ? jsonDecode(data)
      //             : Map<String, dynamic>.from(data);
      //         final payload = successData['payload'];
      //         final widgetUserId = payload['user_id'];
      //         final widgetUserPassword = payload['user_password'];
      //         if (widgetUserId != null && widgetUserPassword != null) {
      //           // Loading state maintained by linkBankAccount
      //           await aeroPayController.linkBankAccount(
      //               widgetUserId, widgetUserPassword);
      //         }
      //       },
      //       onClose: (t, d) {
      //         print("Widget Closed: $d");
      //         // Only set loading to false if user closes without completing
      //         if (!aeroPayController.isLoading.value) {
      //           aeroPayController.isLoading.value = false;
      //         }
      //       },
      //       onLoad: (t, d) => print("Widget Loaded: $d"),
      //       onError: (t, d) {
      //         print("Widget Error: $d");
      //         aeroPayController.isLoading.value = false;
      //       },
      //     ),
      //   ),
      // );
    } catch (e) {
      aeroPayController.isLoading.value = false;
      Get.snackbar("Error", "Failed to initialize payment: ${e.toString()}",
          backgroundColor: Colors.redAccent);
    }
  }

  /// For already linked banks
  void _handleSplitBankAccountSelection(
      BuildContext context, String userId) async {
    try {

      // Loading is already set to true in handleContinueAction
      // Run returnUser method first and wait for it to complete
     // await paymentController.returnUser(userId, context);
      aeroPayController.handleNetworkUserVerificationAndSelection(context);
    } catch (e) {
      aeroPayController.isLoading.value = false;
      Get.snackbar("Error", "Failed to initialize payment: ${e.toString()}",
          backgroundColor: Colors.redAccent);
      return;
    }

    try {
      final double orderTotalDollars = CartController.instance.orderTotal.value;

      // Loading will be managed by createSplitTransactions
      // Run createSplitTransactions after returnUser completes
      await aeroPayController.createSplitTransactions(
        bankAccountId: paymentController.bankId.value,
        userId: userId,
        tokenA: paymentController.tokenTreeblazzForMerchantToken.value,
        tokenB: paymentController.tokenDispensaryPartnerForMerchantToken.value,
        tokenC: paymentController.tokenDeliveryPartnerzForMerchantToken.value,
        totalAmount: orderTotalDollars,
      );
    } catch (e) {
      aeroPayController.isLoading.value = false;
      Get.snackbar("Error", "Failed to process payment: ${e.toString()}",
          backgroundColor: Colors.redAccent);
    }
  }
}
