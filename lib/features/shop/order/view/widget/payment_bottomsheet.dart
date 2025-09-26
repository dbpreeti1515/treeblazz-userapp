import 'dart:convert';

import 'package:aerosync_flutter_sdk/aerosync_flutter_SDK.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:tree_blazz_01/features/shop/order/controller/order_controller.dart';
import 'package:tree_blazz_01/utils/constant/app_images.dart';
import 'package:http/http.dart' as http;
import 'package:tree_blazz_01/utils/extensions/extensions.dart';
import 'package:uuid/uuid.dart';
import '../../../../../controllers/user_controller.dart';
import '../../../../../data/models/bank_account_details_model.dart';
import '../../../../../data/models/order_model.dart';
import '../../../../../data/models/transection_model.dart';
import '../../../../../data/models/user_model.dart';
import '../../../../../data/repositories/user_repository.dart';
import '../../../../../utils/comman/app_snackbar.dart';
import '../../../../../utils/comman/my_button.dart';
import '../../../../../utils/comman/my_text.dart';
import '../../../../../utils/constant/app_colors.dart';
import '../../../../../utils/helper/random_orderId_generator.dart';
import '../../../../../utils/popups/full_screen_loader.dart';
import '../../../cart/controller/cart_controller.dart';
import '../../../checkout/view/screens/order_placed_screen.dart';
import '../../../payment/controller/payment_controller.dart';
import '../../../product/repositories/product_repositories.dart';
import '../../repositories/order_repository.dart';

const String apiKey = "8e7291d8-d637-40c6-85fa-14883892e884";
const String apiSecret = "dc4d22e3-9f8a-43c6-b8a9-c515aea28850";
const String merchantId = "1584";
const String apiUrl = "https://api.sandbox-pay.aero.inc/token";
const String aggregatorUrl =
    'https://api.sandbox-pay.aero.inc/aggregatorCredentials?aggregator=aerosync';

class BankConnectBottomSheet extends StatelessWidget {
  final orderController = OrderController.instance;
  final AeropayController controller = Get.put(AeropayController());

  final userController = UserController.instance;

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    final accounts = ["Bank of America", "Chase", "Citi"];
    final size = MediaQuery.of(context).size;
    // if (controller.aerosyncToken.value.isEmpty) {
    //   WidgetsBinding.instance.addPostFrameCallback((_) {
    //     FullScreenLoader.openLoadingDialog(
    //       "Processing Order...",
    //       AppImages.loadingAnimation,
    //     );
    //   });
    //   // Return an empty container while loading
    //   return const SizedBox.shrink();
    // }
    return
        // controller.aerosyncToken.value.isEmpty?
        // Center(child: CircularProgressIndicator(color: Colors.grey,),):
        Obx(() {
      return Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Align(
                alignment: Alignment.topRight,
                child: IconButton(
                    onPressed: () {
                      Get.back();
                    },
                    icon: Icon(Icons.close, size: 30, color: Colors.black))),

            // AeroSync Logo (on the top left)
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SvgPicture.asset(
                  AppImages.aeropayLogo,
                  height: height * 0.025,
                ),
                MyTextPoppines(
                  text: "aerosync",
                  fontSize: width * 0.076,
                  fontWeight: FontWeight.bold,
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
            //  await controller.userRepository.fetchUserDetails();

            SizedBox(height: height * 0.02),

            PaymentMethodList(
              accounts: userController.user.value.accounts,
              width: size.width,
              height: size.height,
            ),

            SizedBox(height: height * 0.02),
            // controller.aerosyncToken.value.isEmpty?
            //     Center(child: CircularProgressIndicator(color: Colors.grey,),):
            // CustomButton(
            //   onTap:
            //   // (
            //   //     controller.aerosyncToken.value.isEmpty
            //   // )
            //   //     ? null
            //   //     :
            //       () {
            //
            //     Navigator.push(
            //       context,
            //       MaterialPageRoute(
            //         builder: (context) => AerosyncSDKPage(
            //           env: "sandbox",
            //           token: controller.aerosyncToken.value,
            //           style: {
            //             'width':' ${width * 0.85}',
            //             'height':'${height * 0.75}',
            //             'bgColor': '#FAFAFA',
            //           },
            //           theme: "light",
            //           deeplink: controller.deeplink.value,
            //           consumerId: controller.consumerId.value,
            //           handleMFA: false,
            //           jobId: "",
            //           userId: controller.userId.value,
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
            //               await controller.linkBankAccount(widgetUserId, widgetUserPassword);
            //
            //               Get.snackbar("Payment Ready", "Bank account linked! Tap to pay.",
            //                   snackPosition: SnackPosition.BOTTOM, backgroundColor: Colors.greenAccent);
            //
            //             }
            //           },
            //           onClose: (t, d) => print("Widget Closed: $d"),
            //           onLoad: (t, d) => print("Widget Loaded: $d"),
            //           onError: (t, d) => print("Widget Error: $d"),
            //         ),
            //       ),
            //     );
            //   },
            //   text: "Link Bank & Confirm Payment",
            // ),

            // Encryption Text
            SizedBox(height: height * 0.01),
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
            SizedBox(height: height * 0.02),
            // RichText(
            //   textAlign: TextAlign.center,
            //   text: TextSpan(
            //     style: TextStyle(color: Colors.black,fontSize: width * 0.041, fontWeight: FontWeight.w500,),
            //     children: [
            //
            //       TextSpan(
            //         text: 'Pay securely with Aero  ',
            //       ),
            //       // TextSpan(
            //       //   text: 'Aero Privacy Policy',
            //       //
            //       //   style: TextStyle(color: Colors.blue.shade700,decoration: TextDecoration.underline),
            //       //   recognizer: TapGestureRecognizer()
            //       //     ..onTap = () {
            //       //       // Open Privacy Policy
            //       //       _openPrivacyPolicy();
            //       //     },
            //       // ),
            //     ],
            //   ),
            // ),

            SizedBox(height: height * 0.05),
          ],
        ),
      );
    });
  }
}

class BankLogo extends StatelessWidget {
  const BankLogo({super.key, required this.url});
  final String url;
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 35,
      width: 35,
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(6),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Image.asset(url, fit: BoxFit.contain),
    );
  }
}

class PaymentMethodList extends StatelessWidget {
  final List<BankAccountModelDetails> accounts;
  final double width;
  final double height;

  PaymentMethodList({
    super.key,
    required this.accounts,
    required this.width,
    required this.height,
  });
  final AeropayController controller = Get.put(AeropayController());
  @override
  Widget build(BuildContext context) {
    final paymentController = Get.find<AeropayController>();

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Existing code...

        // Bank Account and "Link & Pay" List
        ListView.builder(
          shrinkWrap: true,

          itemCount: accounts.length + 1, // Add 1 for "Link and Pay"
          itemBuilder: (context, index) {
            if (index == accounts.length) {
              // This is the last item ("Link and Pay")
              return Obx(() {
                final isSelected = controller.selectedIndex.value == index;
                return InkWell(
                  highlightColor: Colors.blue,
                  splashColor: Colors.black.withOpacity(0.1),
                  hoverColor: Colors.red.withOpacity(0.8),
                  focusColor: Colors.yellow.withOpacity(0.8),
                  overlayColor: WidgetStateColor.resolveWith(
                      (states) => AppColor.containerGreyBg),
                  onTap: () {
                    // Handle "Link and Pay" selection
                    controller.selectedIndex.value = index;
                  },
                  child: Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      border: Border.all(
                          color: isSelected
                              ? Colors.blueAccent
                              : Colors.blueAccent.withOpacity(0.6),
                          width: 1.5),
                      borderRadius: BorderRadius.circular(12),
                      color: isSelected ? Colors.blue.shade50 : Colors.white,
                    ),
                    child: Row(
                      children: [
                        // Left side text for "Link and Pay"
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "Link New Bank & Confirm Payment",
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              SizedBox(height: 4),
                              Text(
                                "Link your new bank and pay securely",
                                style: TextStyle(
                                    fontSize: 12,
                                    color: Colors.black.withOpacity(0.6)),
                              ),
                            ],
                          ),
                        ),
                        // Right side (Icon for the action)
                        Icon(
                          isSelected
                              ? Icons.check_circle
                              : Icons.radio_button_unchecked,
                          color: isSelected ? Colors.blueAccent : Colors.grey,
                        ),
                      ],
                    ),
                  ),
                );
              });
            } else {
              // For normal bank account items
              final item = accounts[index];
              return Obx(() {
                final isSelected = controller.selectedIndex.value == index;
                return InkWell(
                  highlightColor: Colors.blue,
                  splashColor: Colors.black.withOpacity(0.1),
                  hoverColor: Colors.red.withOpacity(0.8),
                  focusColor: Colors.yellow.withOpacity(0.8),
                  overlayColor: WidgetStateColor.resolveWith(
                      (states) => AppColor.containerGreyBg),
                  onTap: () {
                    // Handle bank account selection
                    controller.selectedIndex.value = index;
                  },
                  child: Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: BankMethodTile(
                      index: index,
                      bankDetailsId: item.toString(),
                      onTap: () => paymentController.selectAccount(index),
                    ),
                  ),
                );
              });
            }
          },
        ),

        // Continue Button
        SizedBox(height: 20),
        // controller.aerosyncToken.value.isEmpty
        //     ? Center(
        //         child: CircularProgressIndicator(
        //           color: Colors.grey,
        //         ),
        //       )
        //     : CustomButton(
        //         onTap:
        //             // (
        //             //     controller.aerosyncToken.value.isEmpty
        //             // )
        //             //     ? null
        //             //     :
        //             () {
        //           Navigator.push(
        //             context,
        //             MaterialPageRoute(
        //               builder: (context) => AerosyncSDKPage(
        //                 env: "sandbox",
        //                 token: controller.aerosyncToken.value,
        //                 style: {
        //                   'width': ' ${width * 0.85}',
        //                   'height': '${height * 0.75}',
        //                   'bgColor': '#FAFAFA',
        //                 },
        //                 theme: "light",
        //                 deeplink: controller.deeplink.value,
        //                 consumerId: controller.consumerId.value,
        //                 handleMFA: false,
        //                 jobId: "",
        //                 userId: controller.userId.value,
        //                 onEvent: (eventType, data) =>
        //                     print("Aerosync Event: $eventType $data"),
        //                 onSuccess: (eventType, data) async {
        //                   final successData = (data is String)
        //                       ? jsonDecode(data)
        //                       : Map<String, dynamic>.from(data);
        //                   final payload = successData['payload'];
        //                   final widgetUserId = payload['user_id'];
        //                   final widgetUserPassword = payload['user_password'];
        //                   if (widgetUserId != null &&
        //                       widgetUserPassword != null) {
        //                     await controller.linkBankAccount(
        //                         widgetUserId, widgetUserPassword);
        //
        //                     Get.snackbar("Payment Ready",
        //                         "Bank account linked! Tap to pay.",
        //                         snackPosition: SnackPosition.BOTTOM,
        //                         backgroundColor: Colors.greenAccent);
        //                   }
        //                 },
        //                 onClose: (t, d) => print("Widget Closed: $d"),
        //                 onLoad: (t, d) => print("Widget Loaded: $d"),
        //                 onError: (t, d) => print("Widget Error: $d"),
        //               ),
        //             ),
        //           );
        //         },
        //         text: "Link Bank & Confirm Payment",
        //       ),
        Obx(() {
          // Enable the Continue button if an item is selected
          return
            //controller.aerosyncToken.value.isEmpty
            //   ? Center(
            //       child: CircularProgressIndicator(
            //         color: Colors.grey,
            //       ),
            //     )
            //   :
          CustomButton(
                  onTap: controller.selectedIndex.value == -1
                      ? () {}
                      : () {
                          print(
                              'selected index ${controller.selectedIndex.value}');
                          if (controller.selectedIndex.value == null) {
                            Get.snackbar("Error",
                                "Please select a bank or 'Link & Pay' option.",
                                snackPosition: SnackPosition.BOTTOM,
                                backgroundColor: Colors.redAccent);
                          } else {
                            // Handle continue action for selected item
                            _handleContinueAction(context);
                          }
                        },
                  text: "Continue",
                );
        }),

        // Existing footer and other widgets...
      ],
    );

    // ListView.builder(
    //   shrinkWrap: true,
    //   itemCount: accounts.length,
    //   itemBuilder: (context, index) {
    //     final item = accounts[index];
    //     return Padding(
    //       padding: const EdgeInsets.only(bottom: 12),
    //       child: BankMethodTile(
    //         index: index,
    //         bankDetailsId: item.toString(),
    //         onTap: () => paymentController.selectAccount(index),
    //       ),
    //     );
    //   },
    // );
  }

  void _handleContinueAction(BuildContext context) {
    final selectedIndex = controller.selectedIndex.value;

    if (selectedIndex == -1) {
      // If no item is selected, show an error or warning (optional)
      Get.snackbar("Error", "Please select a bank or 'Link & Pay' option.",
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.redAccent);
    } else if (selectedIndex == accounts.length) {
      print("Link and Pay selected");
      // The "Link and Pay" option is selected (last item)
      _handleLinkAndPay(context);
    } else {
      print("Bank account selected");
      // A bank account is selected
      final selectedAccount = accounts[selectedIndex!];
       _handleBankAccountSelection(selectedAccount);

    }
  }

  void _handleLinkAndPay(BuildContext context)async {

    await controller.initializeAeropay(null);
    if(controller.aerosyncToken.value.isEmpty){
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => AerosyncSDKPage(
          env: "sandbox",
          token: controller.aerosyncToken.value,
          style: {
            'width': '${MediaQuery.of(context).size.width * 0.85}',
            'height': '${MediaQuery.of(context).size.height * 0.75}',
            'bgColor': '#FAFAFA',
          },
          theme: "light",
          deeplink: controller.deeplink.value,
          consumerId: controller.consumerId.value,
          handleMFA: false,
          jobId: "",
          userId: controller.userId.value,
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
              await controller.linkBankAccount(
                  widgetUserId, widgetUserPassword);
              Get.snackbar("Payment Ready", "Bank account linked! Tap to pay.",
                  snackPosition: SnackPosition.BOTTOM,
                  backgroundColor: Colors.greenAccent);
            }
          },
          onClose: (t, d) => print("Widget Closed: $d"),
          onLoad: (t, d) => print("Widget Loaded: $d"),
          onError: (t, d) => print("Widget Error: $d"),
        ),
      ),
    );
    }
  }

  void _handleBankAccountSelection(BankAccountModelDetails selectedAccount) async{

    await controller.initializeAeropay(selectedAccount);


    // print(
    // 'Bank account successfully linked! ${data['userBankInfo']['bankAccountId']} ${data['userBankInfo']['userId']} ${userForMerchantToken.value}');


 //   String userUuid, String bankAccountId
    if(controller.aerosyncToken.value.isEmpty){
      await initiatePayment(
          selectedAccount?.consumerId??'',
          selectedAccount.bankDetailsId??'',
          controller.userForMerchantToken.value,
          controller.bankDetailsUuid.v4());
    }

        // Handle bank account selection (for example, proceed to payment)
        Get.snackbar("Bank Selected",
        "Proceeding with bank: ${selectedAccount.bankDetailsId}",
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.greenAccent);



  }
}

class BankMethodTile extends StatelessWidget {
  BankMethodTile({
    super.key,
    required this.index,
    required this.bankDetailsId,
    required this.onTap,
  });

  final int index;
  final String bankDetailsId;
  final VoidCallback onTap;

  //final AeropayController controller = Get.put(AeropayController());

  final userController = UserController.instance;

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<AeropayController>();
    final width = MediaQuery.sizeOf(context).width;
    final height = MediaQuery.sizeOf(context).height;

    return Stack(
      clipBehavior: Clip.none,
      children: [
        // Positioned(
        //   top: -11,
        //   left: 20,
        //   child: Container(
        //     padding: const EdgeInsets.only(top: 0, bottom: 12, left: 10, right: 10),
        //     decoration: BoxDecoration(
        //       color: Colors.blueAccent,
        //       borderRadius: BorderRadius.circular(20),
        //     ),
        //     child: const Text(
        //       "Recommended",
        //       style: TextStyle(
        //         fontSize: 12,
        //         color: Colors.white,
        //         fontWeight: FontWeight.w500,
        //       ),
        //       textAlign: TextAlign.center,
        //     ),
        //   ),
        // ),

        Obx(() {
          final isSelected = controller.selectedIndex.value == index;
          final borderColor = isSelected
              ? Colors.blueAccent
              : Colors.blueAccent.withOpacity(0.6);

          return Material(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            child: InkWell(
                borderRadius: BorderRadius.circular(12),
                splashColor: Colors.blueAccent.withOpacity(0.08),
                highlightColor: Colors.blueAccent.withOpacity(0.06),
                onTap: onTap,
                child: Stack(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        border:
                            Border.all(color: Colors.blueAccent, width: 1.5),
                        borderRadius: BorderRadius.circular(12),
                        color: isSelected ? Colors.blue.shade50 : Colors.white,
                      ),
                      child: Row(
                        children: [
                          // Left side text
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text(
                                  "Pay by Bank",
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Row(
                                  children: [
                                    const Text(
                                      "via ",
                                      style: TextStyle(fontSize: 12),
                                    ),
                                    SvgPicture.asset(
                                      AppImages.aeropayLogo,
                                      height: height * 0.025,
                                    ),
                                    const Text(
                                      "aeropay",
                                      style: TextStyle(
                                        fontSize: 12,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                  ],
                                ),
                                SizedBox(
                                  width: width * 0.4,
                                  child: Text(
                                    "${userController.user.value.accounts[index].bankAccountId}".substring(0, 3)+'...',
                                    style: TextStyle(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w500,
                                    ),
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                )
                              ],
                            ),
                          ),

                          // Right side bank logos
                          Row(
                            children: [
                              BankLogo(url: AppImages.bankOfAmericaLogo),
                              const SizedBox(width: 8),
                              BankLogo(url: AppImages.chaseLogo),
                              const SizedBox(width: 8),
                              BankLogo(url: AppImages.citiLogo),
                              const SizedBox(width: 8),
                              Container(
                                height: 35,
                                width: 35,
                                padding: const EdgeInsets.all(4),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(6),
                                  border:
                                      Border.all(color: Colors.grey.shade300),
                                ),
                                child: Text(
                                  "•••",
                                  style: TextStyle(
                                    fontSize: 16,
                                    color: Colors.grey,
                                  ),
                                  textAlign: TextAlign.center,
                                ),
                              )
                            ],
                          ),
                          SizedBox(
                            width: width * 0.02,
                          ),
                          Icon(
                            isSelected
                                ? Icons.check_circle
                                : Icons.radio_button_unchecked,
                            color: isSelected ? Colors.blueAccent : Colors.grey,
                          ),
                        ],
                      ),
                    ),
                    Positioned(
                      top: -10,
                      left: 20,
                      child: Container(
                        // padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                        padding: const EdgeInsets.only(
                          top: 10,
                          bottom: 2,
                          left: 10,
                          right: 10,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.blueAccent,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: const Text(
                          "Recommended",
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.white,
                            fontWeight: FontWeight.w500,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ),
                    )
                  ],
                )
                // Container(
                //   padding: const EdgeInsets.all(16),
                //   decoration: BoxDecoration(
                //     border: Border.all(color: borderColor, width: 1.5),
                //     borderRadius: BorderRadius.circular(12),
                //     color: isSelected ? Colors.blue.shade50 : Colors.white,
                //   ),
                //   child: Row(
                //     children: [
                //       // Left side text
                //       Expanded(
                //         child: Column(
                //           crossAxisAlignment: CrossAxisAlignment.start,
                //           children: [
                //             const Text(
                //               "Pay by Bank",
                //               style: TextStyle(
                //                 fontSize: 16,
                //                 fontWeight: FontWeight.w600,
                //               ),
                //             ),
                //             const SizedBox(height: 4),
                //             Row(
                //               mainAxisSize: MainAxisSize.min,
                //               children: [
                //                 const Text("via ", style: TextStyle(fontSize: 12)),
                //                 // Replace with your Svg asset if needed:
                //                 // SvgPicture.asset(AppImages.aeropayLogo, height: height * 0.025),
                //                 Container(
                //                   height: height * 0.025,
                //                   width: height * 0.025,
                //                   decoration: BoxDecoration(
                //                     color: Colors.teal.shade400,
                //                     borderRadius: BorderRadius.circular(3),
                //                   ),
                //                 ),
                //                 const SizedBox(width: 4),
                //                 const Text(
                //                   "aeropay",
                //                   style: TextStyle(
                //                     fontSize: 12,
                //                     fontWeight: FontWeight.w500,
                //                   ),
                //                 ),
                //               ],
                //             ),
                //             const SizedBox(height: 6),
                //             SizedBox(
                //               width: width * 0.6,
                //               child: Text(
                //                 bankDetailsId,
                //                 style: const TextStyle(
                //                   fontSize: 14,
                //                   fontWeight: FontWeight.w500,
                //                   color: Colors.black87,
                //                 ),
                //                 maxLines: 1,
                //                 overflow: TextOverflow.ellipsis,
                //               ),
                //             ),
                //           ],
                //         ),
                //       ),
                //
                //       // Right side bank logos + selection icon
                //       Row(
                //         children: [
                //           _bankLogoBox(child: const Text("BofA", style: TextStyle(fontSize: 11))),
                //           const SizedBox(width: 8),
                //           _bankLogoBox(child: const Text("Chase", style: TextStyle(fontSize: 11))),
                //           const SizedBox(width: 8),
                //           _bankLogoBox(child: const Text("Citi", style: TextStyle(fontSize: 11))),
                //           const SizedBox(width: 8),
                //           Icon(
                //             isSelected ? Icons.check_circle : Icons.radio_button_unchecked,
                //             color: isSelected ? Colors.blueAccent : Colors.grey,
                //           ),
                //         ],
                //       ),
                //     ],
                //   ),
                // ),
                ),
          );
        }),
      ],
    );
  }
}

class AeropayController extends GetxController {
  var merchantToken = ''.obs;
  var userId = ''.obs;
  var userForMerchantToken = ''.obs;
  var aerosyncToken = ''.obs;
  var deeplink = ''.obs;
  var consumerId = ''.obs;
  var isLoading = false.obs;
  var status = ''.obs;
  final userController = UserController.instance;
  final userRepository = UserRepository.instance;
  final selectedIndex = RxnInt();

  void selectAccount(int index) => selectedIndex.value = index;
  @override
  void onInit() {
    super.onInit();
  //  initializeAeropay();
  }

  // Step 1: Get Merchant Token
  Future<void> initializeAeropay(BankAccountModelDetails? selectedAccount) async {
    try {
      isLoading.value = true;
      status.value = "Initializing...";
      if(selectedAccount!=null){
        userForMerchantToken.value = await _getUserForMerchantToken(selectedAccount.consumerId??'');
        await _getAerosyncWidgetCredentials(userForMerchantToken.value);
      }else{
        merchantToken.value = await _getMerchantToken();
        userId.value = await _createOrFetchUser(merchantToken.value);
        userForMerchantToken.value = await _getUserForMerchantToken(userId.value);
        await _getAerosyncWidgetCredentials(userForMerchantToken.value);

      }




      status.value = "Ready to connect bank account!";
    } catch (e) {
      status.value = "Init failed: $e";
    } finally {
      isLoading.value = false;
    }
  }

  Future<String> _getMerchantToken() async {
    final response = await http.post(
      Uri.parse(apiUrl),
      headers: {'Content-Type': 'application/json'},
      body: json.encode({
        'api_key': apiKey,
        'api_secret': apiSecret,
        'scope': 'merchant',
        'id': merchantId,
      }),
    );
    final data = json.decode(response.body);
    print('Merchant Token: $data');
    return data['token'] ?? '';
  }

  Future<String> _createOrFetchUser(String token) async {
    final response = await http.post(
      Uri.parse('https://api.sandbox-pay.aero.inc/user'),
      headers: {
        'authorizationToken': 'Bearer $token',
        'Content-Type': 'application/json',
      },
      body: json.encode({
        'first_name': 'John hj',
        'last_name': 'thedjhjon',
        'phone_number': '+2565942029420',
        'email': 'johnjkjthedon@example.com',
      }),
    );
    final data = json.decode(response.body);
    print('User Created: $data');
    return data['user']['userId'] ?? '';
  }

  Future<String> _getUserForMerchantToken(String userId) async {
    final response = await http.post(
      Uri.parse(apiUrl),
      headers: {'Content-Type': 'application/json'},
      body: json.encode({
        'api_key': apiKey,
        'api_secret': apiSecret,
        'scope': 'userForMerchant',
        'id': merchantId,
        'userId': userId,
      }),
    );
    final data = json.decode(response.body);
    print('User For Merchant Token: $data');
    return data['token'] ?? '';
  }

  Future<void> _getAerosyncWidgetCredentials(
      String userForMerchantToken) async {
    final response = await http.get(
      Uri.parse(aggregatorUrl),
      headers: {
        'Content-Type': 'application/json',
        'accept': 'application/json',
        'authorizationToken': 'Bearer $userForMerchantToken',
      },
    );
    final data = json.decode(response.body);
    aerosyncToken.value = data['token'] ?? '';
    deeplink.value = data['fastlinkURL'] ?? '';
    consumerId.value = data['username'] ?? '';
    print('Aerosync Widget Credentials: $data');
  }

  // After widget success: link account
  var bankDetailsUuid = const Uuid();
  Future<void> linkBankAccount(
      String widgetUserId, String widgetUserPassword) async {
    status.value = "Linking bank account...";
    final response = await http.post(
      Uri.parse('https://api.sandbox-pay.aero.inc/linkAccountFromAggregator'),
      headers: {
        'Content-Type': 'application/json',
        'accept': 'application/json',
        'authorizationToken': 'Bearer ${userForMerchantToken.value}',
      },
      body: json.encode({
        'user_id': widgetUserId,
        'user_password': widgetUserPassword,
        'aggregator': 'aerosync',
      }),
    );

    print(
        'response: of LinkBankAccount ${response.body} ${response.statusCode}');
    if (response.statusCode == 200) {
      final data = json.decode(response.body);

      status.value = data['success'].toString();
      if (status.value == 'true') {
        List<BankAccountModelDetails> accounts = [];
        final accountList = userController.user.value.accounts;
        accounts.add(BankAccountModelDetails(
          appUserId: widgetUserId,
          bankDetailsId: bankDetailsUuid.v4(),
          consumerId: data['userBankInfo']['userId'],
          userForMerchantToken: userForMerchantToken.value,
          bankAccountId: data['userBankInfo']['bankAccountId'],
          linked: true,
          lastTransactionId: data['userBankInfo']['accountLast4'],
        ));
        // Parsing the addresses to json
        // List<Map<String, dynamic>> updatedBankDetails =
        // accountList.map((address) => address.toJson()).toList();
        // updatedBankDetails.insert(0, newAddress.toJson());
        List<Map<String, dynamic>> accountsJson =
            accounts.map((a) => a.toJson()).toList();

        final userData = {
          'accounts': accountsJson,
        };

        await userRepository.updateSingleField(userData);

        // final userModel = UserModel.fromJson(json.decode(response.body)['userBankInfo']);
        // userModel.accounts = data['userBankInfo']['cardDetails'];
        //  UserModelController.updateUserModel(userModel);

        print(
            'Bank account successfully linked! ${data['userBankInfo']['bankAccountId']} ${data['userBankInfo']['userId']} ${userForMerchantToken.value}');

        initiatePayment(
            data['userBankInfo']['userId'],
            data['userBankInfo']['bankAccountId'],
            userForMerchantToken.value,
            bankDetailsUuid.v4());
      }
    } else {
      status.value = "Failed to link account: ${response.body}";
    }
  }
}

Future<void> initiatePayment(String userUuid, String bankAccountId,
    String userForMerchantToken, String cardId) async {
  final cartController = CartController.instance;
  final response = await http.post(
    Uri.parse('https://api.sandbox-pay.aero.inc/transaction'),
    headers: {
      'Content-Type': 'application/json',
      'authorizationToken': 'Bearer $userForMerchantToken',
      'X-AP-Version': '2023-07-24',
    },

    body: json.encode({
      "amount": "${cartController.orderTotal.value}", // Replace with your test amount
      "merchantId": merchantId,
      "uuid": DateTime.now().millisecondsSinceEpoch.toString(),
      "userUuid": userUuid,
      "bankAccountId": bankAccountId,
    }),
  );
  print('Payment successful: ${response.body}');
  if (response.statusCode == 200) {
    // Show confirmation! Payment success
    final data = json.decode(response.body);
    var transactionUuid = const Uuid();


   final orderId =  await orderUpdateFirebase();

    // Store the transaction in the database
    final transactionModel = TransactionModel(
      itemPrice: cartController.totalCartAmount.toStringAsFixed(2),
      taxFee: cartController.orderTax.toStringAsFixed(2),
      serviceFee: cartController.serviceFee.toStringAsFixed(2),
      shippingFee: cartController.orderShipping.toStringAsFixed(2),
      discount: cartController.orderDiscount.toStringAsFixed(2),
      totalAmount: '54',
      userId: FirebaseAuth.instance.currentUser!.uid,
      currency: TransactionCurrency(type: "USD", defaultValue: "USD"),
      cardId: cardId,
      orderId: orderId,
      transactionId: transactionUuid.v4(),
      timestamps: TransactionTimestamps(
          createdAt: DateTime.now().toString(),
          updatedAt: DateTime.now().toString()),
      paymentStatus: TransactionPaymentStatus(
          type: data['success'] as bool,
          paymentStatus: data['success'] == 'true' ? 'completed' : 'failed'),

    );
    // await DatabaseService(uid: FirebaseAuth.instance.currentUser!.uid).updateData('Transactions', transactionModel.toMap());

    Navigator.pop(Get.context!);
    // Get.snackbar("Paid", "Payment successful", backgroundColor: Colors.green);


    await FirebaseFirestore.instance
        .collection("Transactions")
        .doc()
        .set(transactionModel.toJson());

    Get.to(() => const OrderPlacedScreen());

  } else {
    // Handle error
    Get.snackbar("Payment Failed", response.body, backgroundColor: Colors.red);
  }
}


Future<String> orderUpdateFirebase() async {

   final orderController = Get.put(OrderController());
  final cartController = Get.put(CartController());
  final userController = UserController.instance;
  final orderRepo = Get.put(OrderRepository());
  RxList<OrderModel> orders = <OrderModel>[].obs;


    // Generate unique order ID
  final orderId = generateOrderID(
    userController.user.value.id,
    cartController.cartItems.first.product.storeId,
    cartController.cartItems.first.product.id,
  );

  // Build suborders
  final subOrders = await orderController.buildSubOrdersFromCart();
  print('Suborders:--- $subOrders');

  // Create order model with new subOrders list and other info
  final orderModel = OrderModel(
    id: orderId,
    userId: userController.user.value.id,
    subOrders: subOrders,
    placedAt: DateTime.now(),
    statusHistory: orderController.buildStatusHistory(),
  );


  // Place order on Firestore DB
  await orderRepo.placeOrder(orderModel).onError(
        (error, stackTrace) => throw stackTrace!,
  );

  // Update stock for all products in cart
  await ProductRepositories.instance.updateProductStock(cartController.cartItems);

  orderModel.toJson().log("Order Details : Order Controller");


  // Clear cart after order placed
  cartController.clearCart();

  FullScreenLoader.stopLoading();

  // MySnackBar.showSuccess(
  //   title: 'Congratulations',
  //   message: 'Your order has been placed successfully.',
  // );

  // Add new order at the start of orders list
  orders.insert(0, orderModel);
  orders.refresh();

  return orderId ?? "null" ;
}
