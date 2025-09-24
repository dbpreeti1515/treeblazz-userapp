import 'dart:convert';

import 'package:aerosync_flutter_sdk/aerosync_flutter_SDK.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:tree_blazz_01/features/shop/order/controller/order_controller.dart';
import 'package:tree_blazz_01/utils/constant/app_images.dart';
import 'package:http/http.dart'as http;
import '../../../../../utils/comman/my_button.dart';
import '../../../../../utils/comman/my_text.dart';
import '../../../../../utils/constant/app_colors.dart';
class BankConnectBottomSheet extends StatelessWidget {
  final  orderController = OrderController.instance;
  final AeropayController controller = Get.put(AeropayController());



  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    return Obx((){
      return Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Align(
                alignment: Alignment.topRight,
                child:IconButton(onPressed: (){
                  Get.back();
                }, icon:

                Icon(Icons.close, size: 30, color: Colors.black))
            ),

            // AeroSync Logo (on the top left)
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Positioned(
                    top: 20,
                    bottom: 20,
                    child: SvgPicture.asset(AppImages.aeropayLogo, height: height * 0.025,
                      alignment: Alignment(30,500),)),

                SizedBox(width: 8),
                MyTextPoppines(
                  text: "aerosync",
                  fontSize: width * 0.076,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                )

              ],
            ),
            SizedBox(height: height * 0.025),

            MyTextPoppines(text: 'Link you bank and pay with one click',
              fontSize: width * 0.041,
              fontWeight: FontWeight.w600,
              color: Colors.black.withOpacity(0.7),
              textAlign: TextAlign.center,
              height: height*0.0014,),

            // Connect Description
            SizedBox(height: height * 0.02),
            MyTextPoppines(
              text:
              'You will be directed to your bank to aerosync. Link your bank account to aerosync and make secure, direct payments with Aerosync.',
              fontSize: width * 0.036, fontWeight: FontWeight.w400,
              color: Colors.black.withOpacity(0.7),
              maxLines: 4,

            ),


            // // Bank selection
            // const BankCard(headingText: 'Select your bank',
            //   subHeadingText: "Find your bank in aerosync's network of thousands and simply log in.",
            // icon: Icons.food_bank_outlined,),
            //
            // SizedBox(height: height * 0.02),
            // const BankCard(
            //   icon: Icons.lock,
            //   headingText: 'Connect with confidence',
            //   subHeadingText: "We use bank-level encryption. Your login information is never saved or shared.",),


            SizedBox(height: height * 0.07),
            controller.aerosyncToken.value.isEmpty?
                Center(child: CircularProgressIndicator(color: Colors.grey,),):
            CustomButton(
              onTap:
              // (
              //     controller.aerosyncToken.value.isEmpty
              // )
              //     ? null
              //     :
                  () {

                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => AerosyncSDKPage(
                      env: "sandbox",
                      token: controller.aerosyncToken.value,
                      style: {
                        'width':' ${width * 0.85}',
                        'height':'${height * 0.75}',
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
                          await controller.linkBankAccount(widgetUserId, widgetUserPassword);

                          Get.snackbar("Payment Ready", "Bank account linked! Tap to pay.",
                              snackPosition: SnackPosition.BOTTOM, backgroundColor: Colors.greenAccent);

                        }
                      },
                      onClose: (t, d) => print("Widget Closed: $d"),
                      onLoad: (t, d) => print("Widget Loaded: $d"),
                      onError: (t, d) => print("Widget Error: $d"),
                    ),
                  ),
                );
              },
              text: "Link Bank & Confirm Payment",
            ),


            // Encryption Text
            SizedBox(height: height * 0.01),
            Align(
              alignment: Alignment.center,
              child: MyTextSansPro(text: 'Pay securely with Aeropay',
                fontSize: width * 0.041,
                fontWeight: FontWeight.w600,
                color: Colors.black.withOpacity(0.7),
                textAlign: TextAlign.center,
                height: height*0.0014,),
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
// class BankCard extends StatelessWidget {
//   const BankCard({super.key, required this.headingText, required this.subHeadingText, this.icon});
//   final String headingText;
//   final String subHeadingText;
//   final IconData? icon;
//
//   @override
//   Widget build(BuildContext context) {
//     final height = MediaQuery.sizeOf(context).height;
//     final width = MediaQuery.sizeOf(context).width;
//     return Row(
//       children: [
//         Container(
//             padding: EdgeInsets.all(4),
//             decoration: BoxDecoration(
//               shape: BoxShape.circle,
//               color: Colors.black.withOpacity(0.1),
//
//             ),
//             child: Icon(icon, size: 32, color: Colors.black.withOpacity(0.8))),
//         SizedBox(width: width * 0.02),
//         Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             MyTextPoppines(
//               text:
//               headingText,
//               fontSize: width * 0.046, fontWeight: FontWeight.w600,
//             ),
//             SizedBox(height: height * 0.002),
//             SizedBox(
//               width: width * 0.8,
//               child: MyTextPoppines(
//                 text:
//                 subHeadingText,
//                 fontSize: width * 0.041, fontWeight: FontWeight.w500,
//                 color: Colors.black.withOpacity(0.7),
//                 maxLines: 2,
//                 height: height*0.0014,
//               ),
//             ),
//           ],
//         ),
//       ],
//     );
//   }
// }


const String apiKey = "8e7291d8-d637-40c6-85fa-14883892e884";
const String apiSecret = "dc4d22e3-9f8a-43c6-b8a9-c515aea28850";
const String merchantId = "1584";
const String apiUrl = "https://api.sandbox-pay.aero.inc/token";
const String aggregatorUrl = 'https://api.sandbox-pay.aero.inc/aggregatorCredentials?aggregator=aerosync';

class AeropayController extends GetxController {
  var merchantToken = ''.obs;
  var userId = ''.obs;
  var userForMerchantToken = ''.obs;
  var aerosyncToken = ''.obs;
  var deeplink = ''.obs;
  var consumerId = ''.obs;
  var isLoading = false.obs;
  var status = ''.obs;

  @override
  void onInit() {
    super.onInit();
    initializeAeropay();
  }

  // Step 1: Get Merchant Token
  Future<void> initializeAeropay() async {
    try {
      isLoading.value = true;
      status.value = "Initializing...";

      merchantToken.value = await _getMerchantToken();
      userId.value = await _createOrFetchUser(merchantToken.value);
      userForMerchantToken.value = await _getUserForMerchantToken(userId.value);
      await _getAerosyncWidgetCredentials(userForMerchantToken.value);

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
        'first_name': 'John hfddfgsio',
        'last_name': 'Doeophj',
        'phone_number': '+155565510002',
        'email': 'john.doe12334@example.com',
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

  Future<void> _getAerosyncWidgetCredentials(String userForMerchantToken) async {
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
  Future<void> linkBankAccount(String widgetUserId, String widgetUserPassword) async {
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
    print('response: of LinkBankAccount ${response.body} ${response.statusCode}');
    if (response.statusCode == 200) {
      final data = json.decode(response.body);

      status.value = data['success'].toString();
      if(status.value=='true'){

        print('Bank account successfully linked! ${data['userBankInfo']['bankAccountId']} ${data['userBankInfo']['userId']} ${userForMerchantToken.value}');


        initiatePayment(data['userBankInfo']['userId'],data['userBankInfo']['bankAccountId'],userForMerchantToken.value);
      }

    } else {
      status.value = "Failed to link account: ${response.body}";
    }
  }
}

Future<void> initiatePayment(String userUuid, String bankAccountId, String userForMerchantToken) async {
  final response = await http.post(
    Uri.parse('https://api.sandbox-pay.aero.inc/transaction'),
    headers: {
      'Content-Type': 'application/json',
      'authorizationToken': 'Bearer $userForMerchantToken',
      'X-AP-Version': '2023-07-24',
    },
    body: json.encode({
      "amount": "10.00",          // Replace with your test amount
      "merchantId": merchantId,
      "uuid": DateTime.now().millisecondsSinceEpoch.toString(),
      "userUuid": userUuid,
      "bankAccountId": bankAccountId,
    }),
  );
  if (response.statusCode == 200) {
    // Show confirmation! Payment success
    print('Payment successful: ${response.body}');
    Get.snackbar("Paid", "Payment successful", backgroundColor: Colors.green);
  } else {
    // Handle error
    Get.snackbar("Payment Failed", response.body, backgroundColor: Colors.red);
  }
}