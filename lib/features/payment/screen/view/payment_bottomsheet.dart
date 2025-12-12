import 'dart:convert';
import 'package:aerosync_flutter_sdk/aerosync_flutter_SDK.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:tree_blazz_01/features/shop/order/controller/order_controller.dart';
import 'package:tree_blazz_01/utils/constant/app_images.dart';
import '../../../../controllers/user_controller.dart';
import '../../../../data/models/bank_account_details_model.dart';
import '../../../../utils/comman/my_button.dart';
import '../../../../utils/comman/my_text.dart';
import '../../../../utils/constant/app_colors.dart';
import '../../controller/aeropay_controller.dart';
import '../widgets/bank_logo.dart';
import '../widgets/payment_method_list.dart';
import '../widgets/payment_option.dart';

class BankConnectBottomSheet extends StatelessWidget {
  final orderController = OrderController.instance;
  final AeropayController controller = Get.put(AeropayController());

  final userController = UserController.instance;

   BankConnectBottomSheet({super.key});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    final accounts = ["Bank of America", "Chase", "Citi"];
    final size = MediaQuery.of(context).size;

    return Obx(() {
      return Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Align(
                  alignment: Alignment.topRight,
                  child: IconButton(
                      onPressed: () {
                        Navigator.maybePop(context);
                        controller.isLoading.value = false;
                      },
                      icon: Icon(Icons.close, size: width * 0.08, color: Colors.black))),


              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset(
                    AppImages.aeropayLogo,
                    height: height * 0.050,
                  ),
                  MyTextPoppines(
                    text: "aeropay",
                    fontSize: width * 0.081,
                    fontWeight: FontWeight.w600,
                    color: Colors.black,
                  )
                ],
              ),
              SizedBox(height: height * 0.025),


              MyTextPoppines(
                text: 'Link you bank and pay with one click',
                fontSize: width * 0.041,
                fontWeight: FontWeight.w600,
                color: Colors.black.withOpacity(0.7),
                textAlign: TextAlign.center,
                height: height * 0.0014,
              ),

              // Connect Description
              SizedBox(height: height * 0.02),
              MyTextPoppines(
                text:
                'You will be directed to your bank to aerosync. Link your bank account to aerosync and make secure, direct payments with Aerosync.',
                fontSize: width * 0.036,
                fontWeight: FontWeight.w400,
                color: Colors.black.withOpacity(0.7),
                maxLines: 4,
              ),

              SizedBox(height: height * 0.02),

              PaymentMethodList(
                accounts: userController.user.value.accounts,
              ),

              SizedBox(height: height * 0.02),

              Align(
                alignment: Alignment.center,
                child: MyTextSansPro(
                  text: 'Pay securely with Aeropay',
                  fontSize: width * 0.041,
                  fontWeight: FontWeight.w600,
                  color: Colors.black.withOpacity(0.7),
                  textAlign: TextAlign.center,
                  height: height * 0.0014,
                ),
              ),
              SizedBox(height: height * 0.025),
            ],
          ),
        ),
      );
    });
  }
}

//
// Future<void> initiateSplitPayment(
//     BankAccountModelDetails? selectedAccount,
//     PaymentFlowType paymentFlowType,
//     ) async {
//   try {
//     print("Initializing Aeropay");
//     bankAccounts.clear();
//     isLoading.value = true;
//     status.value = "Initializing...";
//     switch (paymentFlowType) {
//       case PaymentFlowType.newUser:
//         tokenTreeBlazz.value = await _getMerchantToken(merchantIdTreeBlazz);
//         // userTreeblazz.value = await _createUserForMerchant(
//         //     tokenTreeBlazz.value, merchantIdTreeBlazz,
//         //     withHeader: false);
//         //
//         // await unverifyUserForMfaTesting(
//         //     merchantId: merchantIdTreeBlazz,
//         //     userId: userTreeblazz.value,
//         //     merchantToken: tokenTreeBlazz.value);
//
//         userTreeblazz.value = await _createUserForMerchant(
//             tokenTreeBlazz.value, merchantIdTreeBlazz,
//             withHeader: true);
//
//         tokenTreeblazzForMerchantToken.value = await _getUserForMerchantToken(
//             userTreeblazz.value, merchantIdTreeBlazz);

//         await _getAerosyncWidgetCredentials(
//             tokenTreeblazzForMerchantToken.value);
//
//         tokenDispensaryPartner.value =
//         await _getMerchantToken(merchantIdDispensaryPartner);

//         userDispensaryPartner.value = await _createUserForMerchant(
//             tokenDispensaryPartner.value, merchantIdDispensaryPartner);

//         tokenDispensaryPartnerForMerchantToken.value =
//         await _getUserForMerchantToken(
//             userDispensaryPartner.value, merchantIdDispensaryPartner);

//         await _getAerosyncWidgetCredentials(
//             tokenDispensaryPartnerForMerchantToken.value);
//
//         tokenDeliveryPartner.value =
//         await _getMerchantToken(merchantIdDeliveryPartner);
//         userDeliveryPartner.value = await _createUserForMerchant(
//             tokenDeliveryPartner.value, merchantIdDeliveryPartner);
//         tokenDeliveryPartnerzForMerchantToken.value =
//         await _getUserForMerchantToken(
//             userDeliveryPartner.value, merchantIdDeliveryPartner);
//         await _getAerosyncWidgetCredentials(
//             tokenDeliveryPartnerzForMerchantToken.value);
//
//         break;
//       case PaymentFlowType.networkUser:
//         tokenTreeBlazz.value = await _getMerchantToken(merchantIdTreeBlazz);
//         ///
//         //          userTreeblazz.value = await _createUserForMerchant(
//         //              tokenTreeBlazz.value, merchantIdTreeBlazz,
//         //              withHeader: false);
//         //
//         //          await unverifyUserForMfaTesting(
//         //              merchantId: merchantIdTreeBlazz,
//         //              userId: userTreeblazz.value,
//         //              merchantToken: tokenTreeBlazz.value);
//         // await userRepository.updateSingleField({"accounts": jsonEncode(List<BankAccountModelDetails>.empty(growable: true))});
//         ///
//         userTreeblazz.value = await _createUserForMerchant(
//             tokenTreeBlazz.value, merchantIdTreeBlazz,
//             withHeader: true);
//         //
//         //      .then((value)async{
//         //        await getUser(userTreeblazz.value);
//         //    // await getUserDetails(userTreeblazz.value, merchantIdTreeBlazz);
//         //    log("log value ${value}");
//         //        return value;
//         //
//         //  await getUserDetails(tokenTreeblazzForMerchantToken.value, selectedBankAccount.value.userId.toString());
//         //
//         // });
//         ///
// //           tokenDispensaryPartner.value =
// //               await _getMerchantToken(merchantIdDispensaryPartner);
// //
// //           userDispensaryPartner.value = await _createUserForMerchant(
// //               tokenDispensaryPartner.value, merchantIdDispensaryPartner);
// //
// //           tokenDeliveryPartner.value =
// //               await _getMerchantToken(merchantIdDeliveryPartner);
// //
// //           userDeliveryPartner.value = await _createUserForMerchant(
// //               tokenDeliveryPartner.value, merchantIdDeliveryPartner);
//
//         /// final selectedBankId = await BankAccountSelectionDialog.show(
//         //   Get.context!,
//         //   bankAccounts,
//         // );
//
//         // if (selectedBankId != null) {
//         /// bankId.value = selectedBankId;
//
//         //  tokenTreeblazzForMerchantToken.value =
//         // await _getUserForMerchantToken(
//         //     userTreeblazz.value, merchantIdTreeBlazz);
//         // await _getAerosyncWidgetCredentials(
//         //     tokenTreeblazzForMerchantToken.value);
//         //   tokenDispensaryPartnerForMerchantToken.value =
//         //       await _getUserForMerchantToken(
//         //           userDispensaryPartner.value, merchantIdDispensaryPartner);
//         //   await _getAerosyncWidgetCredentials(
//         //       tokenDispensaryPartnerForMerchantToken.value);
//         //
//         //   tokenDeliveryPartnerzForMerchantToken.value =
//         //       await _getUserForMerchantToken(
//         //           userDeliveryPartner.value, merchantIdDeliveryPartner);
//         //   await _getAerosyncWidgetCredentials(
//         //       tokenDeliveryPartnerzForMerchantToken.value);
//
//
//         // Use a post-frame callback to open the next dialog safely after the first closes
//         // }
//         Future.microtask(() async {
//           await BankAccountSelectionDialog.showConfirmUserWithMFADialog(
//             Get.context!,
//             userTreeblazz.value.toString(),
//             "+${userController.user.value.phone.toString()}",
//             "+${userController.user.value.email.toString()}",
//           ).then((value)async{
//             //   await getUserDetails(tokenTreeblazzForMerchantToken.value, userTreeblazz.value.toString());
//             await getUserDetails(tokenTreeblazzForMerchantToken.value, selectedBankAccount.value.userId.toString());
//
//           });
//
//           if (isUserConfirmed.value) {
//             print("✅ MFA user is confirmed");
//
//           } else {
//             print("❌ MFA not confirmed");
//           }
//         });
//
//
//         break;
//       case PaymentFlowType.returningUser:
//         print("🧩 Flow: Returning User");
//         // Returning user already has a linked bank
//         if (selectedAccount == null) {
//           throw Exception("Returning user flow requires a selected account.");
//         }
//         tokenTreeblazzForMerchantToken.value = await _getUserForMerchantToken(
//             selectedAccount.userId ?? '', merchantIdTreeBlazz);
//         await _getAerosyncWidgetCredentials(
//             tokenTreeblazzForMerchantToken.value);
//
//         tokenDispensaryPartnerForMerchantToken.value =
//         await _getUserForMerchantToken(selectedAccount.userId ?? '',
//             merchantIdDispensaryPartner);
//         await _getAerosyncWidgetCredentials(
//             tokenDispensaryPartnerForMerchantToken.value);
//
//         tokenDeliveryPartnerzForMerchantToken.value =
//         await _getUserForMerchantToken(
//             selectedAccount.userId ?? '', merchantIdDeliveryPartner);
//         await _getAerosyncWidgetCredentials(
//             tokenDeliveryPartnerzForMerchantToken.value);
//
//         break;
//     }
//
//     status.value = "Ready to connect bank account!";
//   } catch (e, stackTrack) {
//     print("Error initializing Aeropay: $e and stackTrack $stackTrack");
//     status.value = "Init failed: $e";
//   } finally {
//     isLoading.value = false;
//   }
// }


