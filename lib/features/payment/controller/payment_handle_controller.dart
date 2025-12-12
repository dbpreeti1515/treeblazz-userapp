import 'dart:convert';
import 'dart:ffi';

import 'package:aerosync_flutter_sdk/aerosync_flutter_SDK.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tree_blazz_01/utils/constant/enum.dart';

import '../../../data/models/bank_account_details_model.dart';
import '../../shop/cart/controller/cart_controller.dart';
import 'aeropay_controller.dart';

// removed duplicate imports

class PaymentHandleController extends GetxController {
  static PaymentHandleController get instance =>
      Get.find<PaymentHandleController>();
  final AeropayController aeroPayController = AeropayController.instance;
  final double orderTotalDollars = CartController.instance.orderTotal.value;
  void handleContinueAction(
    BuildContext context,
    List<BankAccountModelDetails> accounts,
  ) {
    final selectedIndex = aeroPayController.selectedIndex.value;

    if (selectedIndex == null) {
      Get.snackbar("Error", "Please select a payment method.",
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.redAccent);
      return;
    }

    // 1️⃣ Chase Bank (Network User Split Payment)
    // if (selectedIndex == -1) {
    //   _handleChaseBankSplit(context);
    //   return;
    // }

    // 2️⃣ Link New Bank & Confirm Payment
    if (selectedIndex == -2) {
     // handleLinkAndSplitPay(context,false);
           _handleChaseBankSplit(context);
      return;
    }

    // 3️⃣ Dynamic linked bank from list
    final accountIndex = selectedIndex;
    if (selectedIndex < accounts.length) {
      final selectedAccount = accounts[accountIndex];
      _handleSplitBankAccountSelection(context,selectedAccount);
      return;
    }

    // Fallback
    Get.snackbar("Error", "Invalid selection. Please try again.",
        snackPosition: SnackPosition.BOTTOM, backgroundColor: Colors.redAccent);
  }

  /// For linking a new bank and then triggering split payment

  void handleLinkAndSplitPay(BuildContext context, bool userCreated) async {
    if (!userCreated) {
      await aeroPayController
          .initiateSplitPayment(context,null, PaymentFlowType.newUser)
          .then((_) {
        openAeroSyncWidget(context);
      });
    } else {
      openAeroSyncWidget(context);
    }
  }

  void openAeroSyncWidget(BuildContext context) {
    aeroPayController.isLoading.value = true;

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => AerosyncSDKPage(
          env: "sandbox",
          token: aeroPayController.aerosyncToken.value,
          style: {
            'width': '${MediaQuery.of(context).size.width * 0.85}',
            'height': '${MediaQuery.of(context).size.height * 0.75}',
            'bgColor': '#FAFAFA',
          },
          theme: "light",
          deeplink: aeroPayController.deeplink.value,
          consumerId: aeroPayController.consumerId.value,
          handleMFA: false,
          jobId: "",
          userId: aeroPayController.userTreeblazz.value,

          onEvent: (eventType, data) {
            print("Aerosync Event: $eventType $data");
          },

          onSuccess: (eventType, data) async {
            final successData = (data is String)
                ? jsonDecode(data)
                : Map<String, dynamic>.from(data);

            final payload = successData['payload'];
            final widgetUserId = payload['user_id'];
            final widgetUserPassword = payload['user_password'];

            if (widgetUserId != null && widgetUserPassword != null) {
              await aeroPayController.linkBankAccount(
                widgetUserId,
                widgetUserPassword,
              );
            }

            aeroPayController.isLoading.value = true;

          },

          onClose: (type, data) {
            print("Widget Closed: $data");
            aeroPayController.isLoading.value = false;
          },

          onLoad: (type, data) {
            print("Widget Loaded: $data");
          },

          onError: (type, data) {
            print("Widget Error: $data");
            aeroPayController.isLoading.value = false;
          },
        ),
      ),
    );
  }

  // void handleLinkAndSplitPay(BuildContext context,bool UserCreated) async {
  //   if (UserCreated == false) {
  //     await aeroPayController
  //         .initiateSplitPayment(null, PaymentFlowType.newUser)
  //         .then((value) {
  //       aeroPayController.isLoading.value = true;
  //       Navigator.push(
  //         context,
  //         MaterialPageRoute(
  //           builder: (context) => AerosyncSDKPage(
  //             env: "sandbox",
  //             token: aeroPayController.aerosyncToken.value,
  //             style: {
  //               'width': '${MediaQuery.of(context).size.width * 0.85}',
  //               'height': '${MediaQuery.of(context).size.height * 0.75}',
  //               'bgColor': '#FAFAFA',
  //             },
  //             theme: "light",
  //             deeplink: aeroPayController.deeplink.value,
  //             consumerId: aeroPayController.consumerId.value,
  //             handleMFA: false,
  //             jobId: "",
  //             userId: aeroPayController.userTreeblazz.value,
  //             onEvent: (eventType, data) =>
  //                 print("Aerosync Event: $eventType $data"),
  //             onSuccess: (eventType, data) async {
  //               final successData = (data is String)
  //                   ? jsonDecode(data)
  //                   : Map<String, dynamic>.from(data);
  //               final payload = successData['payload'];
  //               final widgetUserId = payload['user_id'];
  //               final widgetUserPassword = payload['user_password'];
  //               if (widgetUserId != null && widgetUserPassword != null) {
  //                 await aeroPayController.linkBankAccount(
  //                     widgetUserId, widgetUserPassword);
  //
  //
  //                 // 🔁 Trigger split payment after bank link
  //                 //  await aeroPayController.initiateSplitPayment(50.00);
  //               }
  //               aeroPayController.isLoading.value = true;
  //             },
  //             onClose: (t, d) {
  //               print("Widget Closed: $d");
  //               aeroPayController.isLoading.value = false;
  //             },
  //             onLoad: (t, d) => print("Widget Loaded: $d"),
  //             onError: (t, d) {
  //               print("Widget Error: $d");
  //               aeroPayController.isLoading.value = false;
  //             },
  //           ),
  //         ),
  //       );
  //     });
  //   }else{
  //     aeroPayController.isLoading.value = true;
  //     Navigator.push(
  //       context,
  //       MaterialPageRoute(
  //         builder: (context) => AerosyncSDKPage(
  //           env: "sandbox",
  //           token: aeroPayController.aerosyncToken.value,
  //           style: {
  //             'width': '${MediaQuery.of(context).size.width * 0.85}',
  //             'height': '${MediaQuery.of(context).size.height * 0.75}',
  //             'bgColor': '#FAFAFA',
  //           },
  //           theme: "light",
  //           deeplink: aeroPayController.deeplink.value,
  //           consumerId: aeroPayController.consumerId.value,
  //           handleMFA: false,
  //           jobId: "",
  //           userId: aeroPayController.userTreeblazz.value,
  //           onEvent: (eventType, data) =>
  //               print("Aerosync Event: $eventType $data"),
  //           onSuccess: (eventType, data) async {
  //             final successData = (data is String)
  //                 ? jsonDecode(data)
  //                 : Map<String, dynamic>.from(data);
  //             final payload = successData['payload'];
  //             final widgetUserId = payload['user_id'];
  //             final widgetUserPassword = payload['user_password'];
  //             if (widgetUserId != null && widgetUserPassword != null) {
  //               await aeroPayController.linkBankAccount(
  //                   widgetUserId, widgetUserPassword);
  //
  //
  //               // 🔁 Trigger split payment after bank link
  //               //  await aeroPayController.initiateSplitPayment(50.00);
  //             }
  //             aeroPayController.isLoading.value = true;
  //           },
  //           onClose: (t, d) {
  //             print("Widget Closed: $d");
  //             aeroPayController.isLoading.value = false;
  //           },
  //           onLoad: (t, d) => print("Widget Loaded: $d"),
  //           onError: (t, d) {
  //             print("Widget Error: $d");
  //             aeroPayController.isLoading.value = false;
  //           },
  //         ),
  //       ),
  //     );
  //
  //   }
  //
  // }

  /// For already linked banks
  void _handleSplitBankAccountSelection(
      BuildContext contaxt,
      BankAccountModelDetails selectedAccount) async {
    await aeroPayController
        .initiateSplitPayment(contaxt,selectedAccount, PaymentFlowType.returningUser)
        .then((value) async {
              aeroPayController.isLoading.value = true;
      final double orderTotalDollars = CartController.instance.orderTotal.value;

      await aeroPayController.createSplitTransactions(
        //bankAccountId: selectedAccount.bankAccountId ?? '',
        userUuidA: selectedAccount.userId ?? '',
        userUuidB: selectedAccount.userId ?? '',
        userUuidC: selectedAccount.userId ?? '',
        tokenA: aeroPayController.tokenTreeblazzForMerchantToken.value,
        tokenB: aeroPayController.tokenDispensaryPartnerForMerchantToken.value,
        tokenC: aeroPayController.tokenDeliveryPartnerzForMerchantToken.value,
        totalAmount: orderTotalDollars,
      );
    });
  }

  /// For Chase Bank (Network user)
  void _handleChaseBankSplit(BuildContext context) async {
    print('🔁 Split payment network integration called');

    // var email = aeroPayController.userController.user.value.email;
    // var phone = aeroPayController.userController.user.value.phone;
    // var user = aeroPayController.userController.user.value.userName;

    // print('handleLinkAndSplitPay -> user: $user, email: $email, phone: $phone');
    // print('User: $user');
    // print('Email: $email');
    // print('Phone: $phone');
    await aeroPayController.initiateSplitPayment(context,
        null, PaymentFlowType.networkUser);

    // Wait until user confirms inside the SDK flow, then proceed

 //  await aeroPayController.isUserConfirmed.stream.firstWhere((v) => v == true);
   await aeroPayController.isUserActive.stream.firstWhere((v) => v == true);

    await aeroPayController.createSplitTransactions(
     // bankAccountId: aeroPayController.bankId.value.toString(),
      userUuidA: aeroPayController.userId.value.toString(),
      userUuidB: aeroPayController.userId.value.toString(),
      userUuidC: aeroPayController.userId.value.toString(),
      tokenA: aeroPayController.tokenTreeblazzForMerchantToken.value,
      tokenB: aeroPayController.tokenDispensaryPartnerForMerchantToken.value,
      tokenC: aeroPayController.tokenDeliveryPartnerzForMerchantToken.value,
      totalAmount: orderTotalDollars,
    );
  }
}
