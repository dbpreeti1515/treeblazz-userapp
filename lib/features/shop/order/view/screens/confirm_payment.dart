 import 'dart:convert';
//
// import 'package:aerosync_flutter_sdk/aerosync_flutter_sdk.dart';
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
//
 import 'package:http/http.dart' as http;
// class OrderSummaryScreen extends StatelessWidget {
//   final AeropayController controller = Get.put(AeropayController());
//
//   final double subtotal = 231.00;
//   final double tax = 85.47;
//   final double service = 26.85;
//   final double shipping = 37993.24;
//   final double discount = 0.0;
//
//   double get total => subtotal + tax + service + shipping - discount;
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: Text('Order Summary')),
//       body: Obx(() {
//         if (controller.isLoading.value) {
//           return Center(child: CircularProgressIndicator());
//         }
//         return Padding(
//           padding: EdgeInsets.all(16),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Text("Subtotal: \$${subtotal.toStringAsFixed(2)}"),
//               Text("Tax: \$${tax.toStringAsFixed(2)}"),
//               Text("Service Fee: \$${service.toStringAsFixed(2)}"),
//               Text("Shipping: \$${shipping.toStringAsFixed(2)}"),
//               Text("Discount: \$${discount.toStringAsFixed(2)}"),
//               Divider(),
//               Text("Total: \$${total.toStringAsFixed(2)}",
//                   style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
//               Spacer(),
//               ElevatedButton(
//                 onPressed: () async {
//                   await controller.initializeAeropay();
//                   if (controller.aggregatorToken.isNotEmpty) {
//                     Navigator.push(
//                       context,
//                       MaterialPageRoute(
//                         builder: (context) => AerosyncWidgetScreen(),
//                       ),
//                     );
//                   }
//                 },
//                 child: Text("Place Order"),
//                 style: ElevatedButton.styleFrom(
//                     backgroundColor: Colors.red, minimumSize: Size.fromHeight(50)),
//               ),
//             ],
//           ),
//         );
//       }),
//     );
//   }
// }
//
//
//
// class AeropayController extends GetxController {
//   final String apiKey = "YOUR_API_KEY";
//   final String apiSecret = "YOUR_API_SECRET";
//   final String merchantId = "YOUR_MERCHANT_ID";
//
//   final String baseUrl = "https://api.sandbox-pay.aero.inc";
//
//   var isLoading = false.obs;
//
//   String merchantToken = "";
//   String userId = "";
//   String userForMerchantToken = "";
//   String aggregatorToken = "";
//   String deeplink = "yourapp://aerosync-auth";
//
//   Future<void> initializeAeropay() async {
//     isLoading(true);
//     try {
//       merchantToken = await _getMerchantToken();
//       userId = await _createUser(merchantToken);
//       userForMerchantToken = await _getUserForMerchantToken(userId);
//       aggregatorToken = await _fetchAggregatorToken(userForMerchantToken);
//     } catch (e) {
//       print("Error during Aeropay setup: $e");
//     } finally {
//       isLoading(false);
//     }
//   }
//
//   Future<String> _getMerchantToken() async {
//     final response = await http.post(
//       Uri.parse("$baseUrl/token"),
//       headers: {'Content-Type': 'application/json'},
//       body: json.encode({
//         'api_key': apiKey,
//         'api_secret': apiSecret,
//         'scope': 'merchant',
//         'id': merchantId,
//       }),
//     );
//
//     if (response.statusCode == 200) {
//       return json.decode(response.body)['token'];
//     } else {
//       throw Exception("Merchant token error: ${response.body}");
//     }
//   }
//
//   Future<String> _createUser(String token) async {
//     final response = await http.post(
//       Uri.parse('$baseUrl/user'),
//       headers: {
//         'authorizationToken': 'Bearer $token',
//         'Content-Type': 'application/json',
//       },
//       body: json.encode({
//         'first_name': 'Test',
//         'last_name': 'User',
//         'phone_number': '+15555551234',
//         'email': 'testuser@example.com',
//       }),
//     );
//
//     if (response.statusCode == 200) {
//       return json.decode(response.body)['user']['userId'];
//     } else {
//       throw Exception("User creation error: ${response.body}");
//     }
//   }
//
//   Future<String> _getUserForMerchantToken(String userId) async {
//     final response = await http.post(
//       Uri.parse("$baseUrl/token"),
//       headers: {'Content-Type': 'application/json'},
//       body: json.encode({
//         'api_key': apiKey,
//         'api_secret': apiSecret,
//         'scope': 'userForMerchant',
//         'id': merchantId,
//         'userId': userId,
//       }),
//     );
//
//     if (response.statusCode == 200) {
//       return json.decode(response.body)['token'];
//     } else {
//       throw Exception("userForMerchant token error: ${response.body}");
//     }
//   }
//
//   Future<String> _fetchAggregatorToken(String userToken) async {
//     final response = await http.get(
//       Uri.parse('$baseUrl/aggregatorCredentials?aggregator=aerosync'),
//       headers: {
//         'Content-Type': 'application/json',
//         'authorizationToken': 'Bearer $userToken',
//       },
//     );
//
//     if (response.statusCode == 200) {
//       final data = json.decode(response.body);
//       deeplink = data['fastlinkURL'] ?? deeplink;
//       return data['token'];
//     } else {
//       throw Exception("Aggregator token error: ${response.body}");
//     }
//   }
// }
// class AerosyncWidgetScreen extends StatelessWidget {
//   final AeropayController controller = Get.find();
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: Text("Link Bank")),
//       body: AeroSyncWidget(
//         token: controller.aggregatorToken,
//         environment: 'sandbox',
//         deeplink: controller.deeplink,
//         aeroPassUserUuid: controller.userId,
//         style: {
//           'width': '350',
//           'height': '688',
//           'bgColor': '#FFFFFF',
//         },
//         theme: 'light',
//         onSuccess: (data) {
//           print("Success: $data");
//           Get.snackbar("Success", "Bank linked!");
//           Navigator.pop(context);
//         },
//         onError: (type, data) {
//           print("Error: $type $data");
//           Get.snackbar("Error", "$data");
//           Navigator.pop(context);
//         },
//         onClose: (data) {
//           print("Widget closed: $data");
//           Navigator.pop(context);
//         },
//         onEvent: (type, data) => print("Event: $type $data"),
//         onLoad: (type, data) => print("Loaded: $type $data"),
//       ),
//     );
//   }
// }
//

 ///----
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:aerosync_flutter_sdk/aerosync_flutter_sdk.dart';
//
// import '../widget/payment_bottomsheet.dart';
//
//
// class AeropayPaymentScreen extends StatelessWidget {
//   final AeropayController controller = Get.put(AeropayController());
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: Text("Aeropay Payment")),
//       body: Obx(() {
//         if (controller.isLoading.value) {
//           return Center(child: CircularProgressIndicator());
//         }
//         return Padding(
//           padding: const EdgeInsets.all(24),
//           child: Column(
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: [
//               if (controller.status.isNotEmpty)
//                 Padding(
//                   padding: const EdgeInsets.only(bottom: 16),
//                   child: Text(
//                     controller.status.value,
//                     style: TextStyle(color: Colors.blueGrey, fontSize: 16),
//                     textAlign: TextAlign.center,
//                   ),
//                 ),
//               ElevatedButton(
//                 onPressed: (
//                     controller.aerosyncToken.value.isEmpty
//                 )
//                     ? null
//                     : () {
//                   Navigator.push(
//                     context,
//                     MaterialPageRoute(
//                       builder: (context) => AerosyncSDKPage(
//                         env: "sandbox",
//                         token: controller.aerosyncToken.value,
//                         style: {
//                           'width': '360',
//                           'height': '600',
//                           'bgColor': '#FAFAFA',
//                         },
//                         theme: "light",
//                         deeplink: controller.deeplink.value,
//                         consumerId: controller.consumerId.value,
//                         handleMFA: false,
//                         jobId: "",
//                         userId: controller.userId.value,
//                         onEvent: (eventType, data) =>
//                             print("Aerosync Event: $eventType $data"),
//                         onSuccess: (eventType, data) async {
//                           final successData = (data is String)
//                               ? jsonDecode(data)
//                               : Map<String, dynamic>.from(data);
//                           final payload = successData['payload'];
//                           final widgetUserId = payload['user_id'];
//                           final widgetUserPassword = payload['user_password'];
//                           if (widgetUserId != null && widgetUserPassword != null) {
//                             await controller.linkBankAccount(widgetUserId, widgetUserPassword);
//
//                             Get.snackbar("Payment Ready", "Bank account linked! Tap to pay.",
//                                 snackPosition: SnackPosition.BOTTOM, backgroundColor: Colors.greenAccent);
//
//                           }
//                         },
//                         onClose: (t, d) => print("Widget Closed: $d"),
//                         onLoad: (t, d) => print("Widget Loaded: $d"),
//                         onError: (t, d) => print("Widget Error: $d"),
//                       ),
//                     ),
//                   );
//                 },
//                 child: Text("Link Bank & Confirm Payment"),
//               ),
//             ],
//           ),
//         );
//       }),
//     );
//   }
// }




