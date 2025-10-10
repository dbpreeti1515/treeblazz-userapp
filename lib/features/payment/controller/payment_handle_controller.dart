import 'dart:convert';

import 'package:aerosync_flutter_sdk/aerosync_flutter_SDK.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/snackbar/snackbar.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';
import 'package:tree_blazz_01/utils/constant/enum.dart';

import '../../../data/models/bank_account_details_model.dart';
import 'aeropay_controller.dart';

class PaymentHandleController extends GetxController {

  final AeropayController AeroPayController = Get.find<AeropayController>();
  void handleContinueAction(
      BuildContext context,
      List<BankAccountModelDetails> accounts,
      ) {
    final selectedIndex = AeroPayController.selectedIndex.value;

    if (selectedIndex == null) {
      Get.snackbar("Error", "Please select a payment method.",
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.redAccent);
      return;
    }

    // 1️⃣ Chase Bank
    if (selectedIndex == -1) {
      _handleChaseBank(context);
      return;
    }

    // 2️⃣ Link New Bank & Confirm Payment
    if (selectedIndex == 3) {
      _handleLinkAndPay(context);
      return;
    }

    // 3️⃣ Dynamic linked bank from API/list
    final accountIndex = selectedIndex ;
    if (selectedIndex <  accounts.length) {
      final selectedAccount = accounts[accountIndex];
      _handleBankAccountSelection(selectedAccount);
      return;
    }

    // Fallback
    Get.snackbar("Error", "Invalid selection. Please try again.",
        snackPosition: SnackPosition.BOTTOM, backgroundColor: Colors.redAccent);
  }


  // void handleContinueAction(BuildContext context,List<BankAccountModelDetails> accounts) {
  //
  //   final selectedIndex = AeroPayController.selectedIndex.value;
  //
  //   if (selectedIndex == -1) {
  //     // If no item is selected, show an error or warning (optional)
  //     Get.snackbar("Error", "Please select a bank or 'Link & Pay' option.",
  //         snackPosition: SnackPosition.BOTTOM,
  //         backgroundColor: Colors.redAccent);
  //   } else if (selectedIndex == accounts.length) {
  //     _handleLinkAndPay(context);
  //   } else {
  //
  //     final selectedAccount = accounts[selectedIndex!];
  //     _handleBankAccountSelection(selectedAccount);
  //
  //   }
  // }

  void _handleLinkAndPay(BuildContext context)async {
// initialize aeropay, link bank account then initiate payment
    await AeroPayController.initializeAeropay(null,PaymentFlowType.newUser).then(
            (value){Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => AerosyncSDKPage(
              env: "sandbox",
              token: AeroPayController.aerosyncToken.value,
              style: {
                'width': '${MediaQuery.of(context).size.width * 0.85}',
                'height': '${MediaQuery.of(context).size.height * 0.75}',
                'bgColor': '#FAFAFA',
              },
              theme: "light",
              deeplink: AeroPayController.deeplink.value,
              consumerId: AeroPayController.consumerId.value,
              handleMFA: false,
              jobId: "",
              userId: AeroPayController.userId.value,
              onEvent: (eventType, data) =>
                  print("Aerosync Event: $eventType $data"),
              onSuccess: (eventType, data) async {
                final successData = (data is String)
                    ? jsonDecode(data)
                    : Map<String, dynamic>.from(data);
                final payload = successData['payload'];
                final widgetUserId = payload['user_id'];
                final widgetUserPassword = payload['user_password'];
                if (widgetUserId != null && widgetUserPassword != null) {
                  await AeroPayController.linkBankAccount(
                      widgetUserId, widgetUserPassword);
                  Get.snackbar("Congratulations", "Bank account linked successfully. Please wait payment is processing...",
                      snackPosition: SnackPosition.BOTTOM,
                      backgroundColor: Colors.greenAccent);
                }
              },
              onClose: (t, d) {
                print("Widget Closed: $d");
                AeroPayController.isLoading.value = false;
              },

              onLoad: (t, d) => print("Widget Loaded: $d"),
              onError: (t, d)  {print("Widget Error: $d");
              AeroPayController.isLoading.value = false;
                },
            ),
          ),
        );});

  }

  void _handleBankAccountSelection(BankAccountModelDetails selectedAccount) async{
// initialize aeropay then initiate payment
    await AeroPayController.initializeAeropay(selectedAccount,PaymentFlowType.returningUser).then(
            (value) =>
            AeroPayController.initiatePayment(
                selectedAccount?.consumerId??'',
                selectedAccount.bankDetailsId??'',
                AeroPayController.userForMerchantToken.value,
                AeroPayController.bankDetailsUuid.v4()
            ));

    Get.snackbar("Transaction Successful",
        "Payment completed! Thank you",
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.greenAccent);



  }

  void _handleChaseBank(BuildContext context)async{
    // await AeroPayController.initializeAeropay(null,PaymentFlowType.networkUser).
    // then(
    //
    //
    // );
  }
}