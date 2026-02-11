import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:tree_blazz_01/features/shop/order/controller/order_controller.dart';
import 'package:tree_blazz_01/utils/constant/app_images.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../../../controllers/user_controller.dart';
import '../../../../utils/comman/my_text.dart';
import '../../controller/aeropay_controller.dart';
import '../widgets/payment_method_list.dart';

class BankConnectBottomSheet extends StatelessWidget {
  final orderController = OrderController.instance;
  final AeropayController controller = Get.put(AeropayController());

  final userController = UserController.instance;

  BankConnectBottomSheet({super.key});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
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
                    icon: Icon(Icons.close,
                        size: width * 0.08, color: Colors.black))),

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
              fontSize: width * 0.046,
              fontWeight: FontWeight.w700,
              color: Colors.black.withAlpha(160),
              textAlign: TextAlign.center,
              height: height * 0.0014,
            ),

            // Connect Description
            SizedBox(height: height * 0.02),
            MyTextPoppines(
              text:
                  'Link your bank account and make secure, direct payments with Aeropay.',
              fontSize: width * 0.041,
              fontWeight: FontWeight.w600,
              color: Colors.black.withAlpha(140),
              maxLines: 4,
            ),

            SizedBox(height: height * 0.04),

            PaymentMethodList(),

            SizedBox(height: height * 0.02),

            RichText(
              textAlign: TextAlign.center, // Centers the text if it wraps
              text: TextSpan(
                style: const TextStyle(
                  color: Colors.black54, // Default text color
                  fontSize: 13,
                  height: 1.5, // Adds a little spacing between lines
                ),
                children: [
                  const TextSpan(
                      text:
                          'By connecting your account, you agree to Aeropay\'s '),

                  // LINK 1: Terms of Service
                  TextSpan(
                    text: 'Terms of Service',
                    style: const TextStyle(
                      color: Colors.blue,
                      decoration: TextDecoration.underline,
                      fontWeight: FontWeight.bold,
                    ),
                    recognizer: TapGestureRecognizer()
                      ..onTap = () async {
                        final Uri url = Uri.parse(
                            'https://www.aeropay.com/legal/terms-of-service---end-user');
                        if (!await launchUrl(url)) {
                          throw Exception('Could not launch \$url');
                        }
                      },
                  ),

                  const TextSpan(text: ', '),

                  // LINK 2: Privacy Policy
                  TextSpan(
                    text: 'Privacy Policy',
                    style: const TextStyle(
                      color: Colors.blue,
                      decoration: TextDecoration.underline,
                      fontWeight: FontWeight.bold,
                    ),
                    recognizer: TapGestureRecognizer()
                      ..onTap = () async {
                        final Uri url = Uri.parse(
                            'https://www.aeropay.com/legal/privacy-policy');
                        if (!await launchUrl(url)) {
                          throw Exception('Could not launch \$url');
                        }
                      },
                  ),

                  const TextSpan(text: ', and '),

                  // LINK 3: Code of Conduct
                  TextSpan(
                    text: 'Code of Conduct',
                    style: const TextStyle(
                      color: Colors.blue,
                      decoration: TextDecoration.underline,
                      fontWeight: FontWeight.bold,
                    ),
                    recognizer: TapGestureRecognizer()
                      ..onTap = () async {
                        final Uri url = Uri.parse(
                            'https://www.aeropay.com/legal/code-of-conduct');
                        if (!await launchUrl(url)) {
                          throw Exception('Could not launch \$url');
                        }
                      },
                  ),

                  const TextSpan(text: '.'),
                ],
              ),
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
