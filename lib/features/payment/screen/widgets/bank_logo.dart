
import 'package:flutter/material.dart';

class BankLogo extends StatelessWidget {
  const BankLogo({super.key, required this.url});
  final String url;
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 30,
      width: 30,
      padding: const EdgeInsets.all(1),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(6),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Image.asset(url, fit: BoxFit.cover),
    );
  }
}


// 'import 'dart:convert';
// import 'dart:developer';
// import 'package:aerosync_flutter_sdk/aerosync_flutter_SDK.dart';
// import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:firebase_auth/firebase_auth.dart';
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:http/http.dart' as http;
// import 'package:tree_blazz_01/features/payment/controller/payment_handle_controller.dart';
// import 'package:tree_blazz_01/features/shop/payment/controller/payment_controller.dart';
// import 'package:tree_blazz_01/utils/comman/app_snackbar.dart';
// import 'package:tree_blazz_01/utils/comman/app_toastbar.dart';
// import 'package:uuid/uuid.dart';

// import '../../../controllers/user_controller.dart';
// import '../../../data/models/bank_account_details_model.dart';
// import '../../../data/models/order_model.dart';
// import '../../../data/models/transection_model.dart';
// import '../../../data/repositories/user_repository.dart';
// import '../../../utils/constant/enum.dart';
// import '../../../utils/helper/random_orderId_generator.dart';
// import '../../shop/cart/controller/cart_controller.dart';
// import '../../shop/checkout/view/screens/order_placed_screen.dart';
// import '../../shop/order/controller/order_controller.dart';
// import '../../shop/order/repositories/order_repository.dart';
// import '../../shop/product/repositories/product_repositories.dart';
// import '../screen/view/payment_bottomsheet.dart';
// import '../screen/widgets/payment_dialogs.dart';

// class AeropayController extends GetxController {
//   static AeropayController get instance => Get.find<AeropayController>();

//   final cartController = CartController.instance;
//   static const String baseUrl = "https://sandbox-api.aeropay.com/v2";
//   static const String apiUrl = "https://api.sandbox-pay.aero.inc/token";
//   final userController = UserController.instance;
//   final userRepository = UserRepository.instance;
//   static const String aggregatorUrl =
//       'https://api.sandbox-pay.aero.inc/aggregatorCredentials?aggregator=aerosync';
//   // AeroPay sandbox credentials
//   static const String apiKey = "8e7291d8-d637-40c6-85fa-14883892e884";
//   static const String apiSecret = "dc4d22e3-9f8a-43c6-b8a9-c515aea28850";
//   RxList<BankAccountModelDetails> bankAccounts =
//       <BankAccountModelDetails>[].obs;
//   Rx<BankAccountModelDetails> selectedBankAccount =
//       BankAccountModelDetails().obs;
//   // RxString bankId = ''.obs;
//   RxBool isUserConfirmed = false.obs;
//   final selectedIndex = RxnInt();
//   void selectAccount(int index) => selectedIndex.value = index;
//   var status = ''.obs;
//   static const String _baseUrl = 'https://api.sandbox-pay.aero.inc';

//   // Merchant IDs for split
//   final String merchantIdTreeBlazz = '1584';
//   final String merchantIdDispensaryPartner = '2004';
//   final String merchantIdDeliveryPartner = '2005';
//   var isLoading = false.obs;

//   var aerosyncToken = ''.obs;
//   var deeplink = ''.obs;
//   var consumerId = ''.obs;

//   RxString merchantToken = ''.obs;
//   RxInt userId = 0.obs;
//   RxInt selectedBankAccountId = 0.obs;

//   RxString userTreeblazz = ''.obs;
//   RxString userDispensaryPartner = ''.obs;
//   RxString userDeliveryPartner = ''.obs;
//   RxString tokenTreeblazzForMerchantToken = ''.obs;
//   RxString tokenDispensaryPartnerForMerchantToken = ''.obs;
//   RxString tokenDeliveryPartnerzForMerchantToken = ''.obs;
//   RxString tokenTreeBlazz = ''.obs;
//   RxString tokenDispensaryPartner = ''.obs;
//   RxString tokenDeliveryPartner = ''.obs;
//   RxString existUserDisplayMessage = ''.obs;
//   RxBool isUserActive = false.obs;
//   RxString userIdOnce = ''.obs;

//   /// Step 1: Generate merchant token
//   Future<String> _getMerchantToken(String merchantId) async {
//     final url = Uri.parse(apiUrl);
//     final response = await http.post(
//       url,
//       headers: {"Content-Type": "application/json"},
//       body: jsonEncode({
//         'api_key': apiKey,
//         'api_secret': apiSecret,
//         'scope': 'merchant',
//         'id': merchantId,
//       }),
//     );

//     if (response.statusCode == 200) {
//       final data = jsonDecode(response.body);
//       log("✅ Merchant Token Generated: $data and merchantId: $merchantId");
//       return data["token"];
//     } else {
//       print("❌ Failed to generate token: ${response.body}");
//       throw Exception("Failed to generate merchant token");
//     }
//   }

//   Future<String> _createUserForMerchant(
//       BuildContext context, String token, String merchantId,
//       {bool withHeader = false}) async {
//     var user = userController.user.value.userName;
//     String email = userController.user.value.email;
//     var phone = userController.user.value.phone;

//     String userFirstName = user.split(" ")[0];
//     String userLastName = user.split(" ").length > 1 ? user.split(" ")[1] : "";

//     debugPrint(
//         "✅ one time User Created: $userFirstName and merchantId: $userLastName");

//     final headers = {
//       'authorizationToken': 'Bearer $token',
//       'Content-Type': 'application/json',
//     };

//     if (withHeader) headers['X-API-Version'] = '1.1';

//     final response = await http.post(
//       Uri.parse('https://api.sandbox-pay.aero.inc/user'),
//       headers: headers,
//       body: json.encode({
//         'first_name': "${userFirstName}",
//         'last_name': "{$userLastName}",
//         'phone_number': "+$phone",
//         'email': email,
//       }),
//     );

//     final data = json.decode(response.body);
//     log('User Created at Merchant $userFirstName $userLastName $email $phone $merchantId:  $data');

//     // Consolidated Error Handling: Checks non-200 status codes
//     if (response.statusCode != 200) {
//       final errorMsg = data['error']?['message'] ??
//           data['error']?.toString() ??
//           'Unknown error';
//       final errorCode = data['error']?['code'] ?? '';
//       log('❌ Failed to create user. Status: ${response.statusCode}, Error: $errorMsg (Code: $errorCode)');
//       throw Exception(
//           'Failed to create user for merchant $merchantId: $errorMsg');
//     }

//     // Success Handling: Checks for success=true (Status Code 200)
//     if (data['success'] == true) {
//       dynamic bankAccountData;
//       existUserDisplayMessage.value = "";

//       // Case 1: Standard User object found (User created, found, or accounts returned)
//       if (data['user'] != null && data['user']['userId'] != null) {
//         userIdOnce.value = data['user']['userId'].toString();
//         bankAccountData = data['user']['bankAccounts']; // Accounts are here
//         log('✅ User created/found successfully with userId: $userId');

//         // _newUserProcess().then((_){
//         //
//         //   Navigator.push(
//         //     context,
//         //     MaterialPageRoute(
//         //       builder: (context) => AerosyncSDKPage(
//         //         env: "sandbox",
//         //         token: aerosyncToken.value,
//         //         style: {
//         //           'width': '${MediaQuery.of(context).size.width * 0.85}',
//         //           'height': '${MediaQuery.of(context).size.height * 0.75}',
//         //           'bgColor': '#FAFAFA',
//         //         },
//         //         theme: "light",
//         //         deeplink: deeplink.value,
//         //         consumerId: consumerId.value,
//         //         handleMFA: false,
//         //         jobId: "",
//         //         userId: userTreeblazz.value,
//         //
//         //         onEvent: (eventType, data) {
//         //           print("Aerosync Event: $eventType $data");
//         //         },
//         //
//         //         onSuccess: (eventType, data) async {
//         //           final successData = (data is String)
//         //               ? jsonDecode(data)
//         //               : Map<String, dynamic>.from(data);
//         //
//         //           final payload = successData['payload'];
//         //           final widgetUserId = payload['user_id'];
//         //           final widgetUserPassword = payload['user_password'];
//         //
//         //           if (widgetUserId != null && widgetUserPassword != null) {
//         //             await linkBankAccount(
//         //               widgetUserId,
//         //               widgetUserPassword,
//         //             );
//         //           }
//         //
//         //           isLoading.value = true;
//         //
//         //         },
//         //
//         //         onClose: (type, data) {
//         //           print("Widget Closed: $data");
//         //           isLoading.value = false;
//         //         },
//         //
//         //         onLoad: (type, data) {
//         //           print("Widget Loaded: $data");
//         //         },
//         //
//         //         onError: (type, data) {
//         //           print("Widget Error: $data");
//         //           isLoading.value = false;
//         //         },
//         //       ),
//         //     ),
//         //   );

//         //  });
//       }
//       // Case 2: Network User / existingUser object found (MFA Trigger)
//       else if (data['existingUser'] != null &&
//           data['existingUser']['userId'] != null) {
//         userIdOnce.value = data['existingUser']['userId'].toString();
//         //  bankId.value = data['existingUser']['userId'].toString();
//         // bankAccountData remains null/empty for MFA trigger
//         existUserDisplayMessage.value = data['displayMessage'];
//         log('⚠️ Network User found. MFA required for userId: $userId. Display: ${data['displayMessage']}');

//         Future.microtask(() async {
//           await BankAccountSelectionDialog.showConfirmUserWithMFADialog(
//             Get.context!,
//             userTreeblazz.value.toString(),
//             "+${userController.user.value.phone.toString()}",
//             "+${userController.user.value.email.toString()}",
//           );
//           await isUserConfirmed.stream.firstWhere((v) => v == true);

//           _networkUserProcess().then((_) {
//             getUser(tokenTreeblazzForMerchantToken.value);
//           });

//           // then((value)async{
//           //   tokenTreeblazzForMerchantToken.value = await _getUserForMerchantToken(
//           //   userTreeblazz.value, merchantIdTreeBlazz);
//           //   await tokenTreeblazzForMerchantToken.stream.firstWhere((v) => v != '').
//           //   then((_)async{
//           //     await getUser(tokenTreeblazzForMerchantToken.value);
//           //     return _;
//           //   });
//           //
//           //   //   await getUserDetails(tokenTreeblazzForMerchantToken.value, userTreeblazz.value.toString());
//           //  // await getUserDetails(tokenTreeblazzForMerchantToken.value, selectedBankAccount.value.userId.toString());
//           //
//           // });

//           if (isUserConfirmed.value) {
//             print("✅ MFA user is confirmed");
//           } else {
//             print("❌ MFA not confirmed");
//           }
//         });
//       }

//       // If we got a userId, process the accounts (if available) and return the ID.
//       if (userIdOnce.value != null) {
//         // Only process bank accounts if they are present in the response
//         if (bankAccountData != null) {
//           for (var bankAccount in bankAccountData) {
//             bankAccounts.add(BankAccountModelDetails(
//               bankDetailsId: bankAccount['bankAccountId'],
//               userId: bankAccount['userId'],
//               accountType: bankAccount['accountType'],
//               accountLast4: bankAccount['accountLast4']?.toString(),
//               bankName: bankAccount['bankName'],
//               name: bankAccount['name'],
//               externalBankAccountId: bankAccount['externalBankAccountId'],
//               isSelected: _parseBool(bankAccount['isSelected']),
//               linked: _parseBool(bankAccount['linked']),
//               lastTransactionId: bankAccount['lastTransactionId'],
//               status: bankAccount['status'],
//               createdDate: _parseInt(bankAccount['createdDate']),
//             ));
//           }
//         }
//         isUserActive.value = true;

//         return userIdOnce.value;
//       }
//     }

//     // If success=true but no 'user' or 'existingUser' was found, throw an error
//     final errorMsg = data['error']?['message'] ??
//         data['error']?.toString() ??
//         'Unknown error';
//     final errorCode = data['error']?['code'] ?? '';
//     log('❌ Failed to create user: $errorMsg (Code: $errorCode)');
//     throw Exception(
//         'Failed to create user for merchant $merchantId: $errorMsg');
//   }

//   Future<String> createAeropayUser({
//     required String authToken, // Your JWT Bearer token
//     //String type = 'consumer', // Defaults to 'consumer'
//     // String? businessName, // Required only if type is 'business'
//     // Toggle for sandbox/production URL
//   }) async {
//     var user = userController.user.value.userName;
//     String email = userController.user.value.email;
//     var phone = userController.user.value.phone;

//     String userFirstName = user.split(" ")[0];
//     String userLastName = user.split(" ").length > 1 ? user.split(" ")[1] : "";
//     debugPrint("✅ User Created: $userFirstName and merchantId: $userLastName");

//     // 1. Define the Endpoint URL (Sandbox URL from your screenshot)
//     // final String baseUrl = isSandbox
//     //     ? 'https://api.sandbox-pay.aero.inc/user'
//     //     : 'https://api.pay.aero.inc/user'; // Verify prod URL in your docs

//     final Uri url = Uri.parse('https://api.sandbox-pay.aero.inc/user');

//     // 2. Prepare the Headers
//     // Note: Your screenshot shows 'authorizationToken' instead of the standard 'Authorization'
//     final Map<String, String> headers = {
//       'Content-Type': 'application/json',
//       'accept': 'application/json',
//       'authorizationToken': 'Bearer $authToken',
//     };

//     // 3. Prepare the Body
//     final Map<String, dynamic> bodyData = {
//       'first_name': "${userFirstName}",
//       'last_name': "{$userLastName}",
//       'phone_number': "+$phone",
//       'email': email,

//       /// "type": type,
//     };

//     // if (type == 'business' && businessName != null) {
//     //   bodyData['business_name'] = businessName;
//     // }

//     try {
//       // 4. Send the POST request
//       final http.Response response = await http.post(
//         url,
//         headers: headers,
//         body: jsonEncode(bodyData),
//       );
//       String userId;

//       // 5. Handle the Response
//       final responseBody = jsonDecode(response.body);

//       if (response.statusCode == 200 || response.statusCode == 201) {
//         print("✅ User Created Successfully: $responseBody");
//         userId = responseBody['user']['userId'].toString();
//         return userId;
//         ;
//       } else {
//         print("❌ Error Creating User: ${response.statusCode}");
//         print("Response: $responseBody");
//         throw Exception(
//             'Failed to create user: ${responseBody['message'] ?? 'Unknown error'}');
//       }
//     } catch (e) {
//       print("❌ Exception: $e");
//       rethrow;
//     }
//   }

//   Future<void> initiateSplitPayment(
//     BuildContext context,
//     BankAccountModelDetails? selectedAccount,
//     PaymentFlowType paymentFlowType,
//   ) async {
//     try {
//       print("Initializing Aeropay");
//       bankAccounts.clear();
//       isLoading.value = true;
//       status.value = "Initializing...";
//       switch (paymentFlowType) {
        
//         case PaymentFlowType.networkUser:
//           tokenTreeBlazz.value = await _getMerchantToken(merchantIdTreeBlazz);

// await DeleteUserMerchantVerification(context);

//           userTreeblazz.value = await _createUserForMerchant(
//               context, tokenTreeBlazz.value, merchantIdTreeBlazz,
//               withHeader: true);

//           ///
//           //
//           //      .then((value)async{
//           //        await getUser(userTreeblazz.value);
//           //    // await getUserDetails(userTreeblazz.value, merchantIdTreeBlazz);
//           //    log("log value ${value}");
//           //        return value;
//           //
//           //  await getUserDetails(tokenTreeblazzForMerchantToken.value, selectedBankAccount.value.userId.toString());
//           //
//           // });
//           ///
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

//           /// final selectedBankId = await BankAccountSelectionDialog.show(
//           //   Get.context!,
//           //   bankAccounts,
//           // );

//           // if (selectedBankId != null) {
//           /// bankId.value = selectedBankId;

//           //  tokenTreeblazzForMerchantToken.value =
//           // await _getUserForMerchantToken(
//           //     userTreeblazz.value, merchantIdTreeBlazz);
//           // await _getAerosyncWidgetCredentials(
//           //     tokenTreeblazzForMerchantToken.value);
//           //   tokenDispensaryPartnerForMerchantToken.value =
//           //       await _getUserForMerchantToken(
//           //           userDispensaryPartner.value, merchantIdDispensaryPartner);
//           //   await _getAerosyncWidgetCredentials(
//           //       tokenDispensaryPartnerForMerchantToken.value);
//           //
//           //   tokenDeliveryPartnerzForMerchantToken.value =
//           //       await _getUserForMerchantToken(
//           //           userDeliveryPartner.value, merchantIdDeliveryPartner);
//           //   await _getAerosyncWidgetCredentials(
//           //       tokenDeliveryPartnerzForMerchantToken.value);

//           // Use a post-frame callback to open the next dialog safely after the first closes
//           // }
//           //  Future.microtask(() async {
//           //    await BankAccountSelectionDialog.showConfirmUserWithMFADialog(
//           //      Get.context!,
//           //      userTreeblazz.value.toString(),
//           //      "+${userController.user.value.phone.toString()}",
//           //      "+${userController.user.value.email.toString()}",
//           //    ).then((value)async{
//           //   //   await getUserDetails(tokenTreeblazzForMerchantToken.value, userTreeblazz.value.toString());
//           //     await getUserDetails(tokenTreeblazzForMerchantToken.value, selectedBankAccount.value.userId.toString());
//           //
//           //    });
//           //
//           //    if (isUserConfirmed.value) {
//           //      print("✅ MFA user is confirmed");
//           //
//           //    } else {
//           //      print("❌ MFA not confirmed");
//           //    }
//           //  });

//           break;
//         case PaymentFlowType.returningUser:
//           print("🧩 Flow: Returning User");
//           // Returning user already has a linked bank
//           if (selectedAccount == null) {
//             throw Exception("Returning user flow requires a selected account.");
//           }
//           tokenTreeblazzForMerchantToken.value = await _getUserForMerchantToken(
//               selectedAccount.userId ?? '', merchantIdTreeBlazz);
//           await _getAerosyncWidgetCredentials(
//               tokenTreeblazzForMerchantToken.value);

//           tokenDispensaryPartnerForMerchantToken.value =
//               await _getUserForMerchantToken(
//                   selectedAccount.userId ?? '', merchantIdDispensaryPartner);
//           await _getAerosyncWidgetCredentials(
//               tokenDispensaryPartnerForMerchantToken.value);

//           tokenDeliveryPartnerzForMerchantToken.value =
//               await _getUserForMerchantToken(
//                   selectedAccount.userId ?? '', merchantIdDeliveryPartner);
//           await _getAerosyncWidgetCredentials(
//               tokenDeliveryPartnerzForMerchantToken.value);

//           break;
//       }

//       status.value = "Ready to connect bank account!";
//     } catch (e, stackTrack) {
//       print("Error initializing Aeropay: $e and stackTrack $stackTrack");
//       status.value = "Init failed: $e";
//     } finally {
//       isLoading.value = false;
//     }
//   }

//   Future<Map<String, dynamic>> getUserDetails(
//       String token, String userId) async {
//     const String baseApi = 'https://api.sandbox-pay.aero.inc';

//     final uri = Uri.parse('$baseApi/user').replace(queryParameters: {
//       'id': userId,
//     });

//     print('Requesting: $uri');

//     final headers = {
//       'Content-Type': 'application/json',
//       'accept': 'application/json',
//       'authorizationToken': 'Bearer $token',
//     };

//     try {
//       final response = await http.get(uri, headers: headers);

//       print('Response Status: ${response.statusCode}');

//       if (response.statusCode != 200) {
//         print('Failed Body: ${response.body}');
//         throw Exception('Failed to get user details: ${response.statusCode}');
//       }

//       /// -------------------------
//       /// 📌 Parse response
//       /// -------------------------
//       final data = json.decode(response.body);
//       print("Here is the user response: ${response.body}");

//       final user = data["user"];
//       final bankAccounts = user["bankAccounts"] as List<dynamic>;

//       /// -------------------------
//       /// 📌 Convert API → BankAccountModelDetails
//       /// -------------------------
//       List<BankAccountModelDetails> accounts = bankAccounts.map((acc) {
//         return BankAccountModelDetails(
//           appUserId: userId,
//           bankDetailsId: const Uuid().v4(), // your own local id
//           userId: acc["userId"]?.toString(),
//           userForMerchantToken: tokenTreeblazzForMerchantToken.value,
//           bankAccountId: acc["bankAccountId"]?.toString(),
//           linked: acc["status"] == "verified",
//           lastTransactionId: acc["accountLast4"]?.toString(),
//           bankName: acc["bankName"],
//           accountLast4: acc["accountLast4"]?.toString(),
//           name: acc["name"],
//           externalBankAccountId: acc["externalBankAccountId"],
//           isSelected: acc["isSelected"] == "1",
//           accountType: acc["accountType"],
//           status: acc["status"],
//           createdDate: int.tryParse(acc["createdDate"] ?? '0'),
//         );
//       }).toList();

//       print("Mapped ${accounts.length} bank accounts successfully");

//       /// -------------------------
//       /// 📌 Save to your local DB
//       /// -------------------------
//       List<Map<String, dynamic>> accountsJson =
//           accounts.map((a) => a.toJson()).toList();

//       await userRepository.updateSingleField({"accounts": accountsJson});

//       print("User accounts updated successfully");

//       return data;
//     } catch (e) {
//       print('Error fetching user details: $e');
//       rethrow;
//     }
//   }

//   Future<Map<String, dynamic>> getUser(String authToken) async {
//     log("getUser api $authToken");
//     final url = Uri.parse('https://api.sandbox-pay.aero.inc/user');

//     try {
//       final response = await http.get(
//         url,
//         headers: {
//           'Content-Type': 'application/json',
//           'accept': 'application/json',
//           // The API uses 'authorizationToken' key specifically, per the screenshot
//           'authorizationToken': 'Bearer $authToken',
//         },
//       );

//       // The docs in the screenshot say "Unsuccessful response... Returns 200"
//       // So we must decode first to check logic even if status is 200.
//       if (response.statusCode == 200) {
//         final Map<String, dynamic> data = jsonDecode(response.body);

//         // Optional: Check the internal 'success' flag if your API wraps data this way
//         // Based on the error example: {"success": 0, "error": "..."}
//         if (data.containsKey('success') && data['success'] == 0) {
//           throw Exception(
//               'API Error: ${data['error']} (Code: ${data['code']})');
//         }
//         log('get user data response ${data}');
//         if (data["user"]["userStatus"] == 'Active') {
//           isUserActive.value = true;
//           final double orderTotalDollars =
//               CartController.instance.orderTotal.value;
//           await createSplitTransactions(
//             // bankAccountId: aeroPayController.bankId.value.toString(),
//             userUuidA: userId.value.toString(),
//             userUuidB: userId.value.toString(),
//             userUuidC: userId.value.toString(),
//             tokenA: tokenTreeblazzForMerchantToken.value,
//             tokenB: tokenDispensaryPartnerForMerchantToken.value,
//             tokenC: tokenDeliveryPartnerzForMerchantToken.value,
//             totalAmount: orderTotalDollars,
//           );
//         }
//         log('active data ${isUserActive.value}');

//         //isUserActive.value = data["user"]["userStatus"];

//         return data;
//       } else {
//         throw Exception('HTTP Error: ${response.statusCode}');
//       }
//     } catch (e, stackTrace) {
//       // Handle or rethrow errors
//       log(' failed $e and $stackTrace');
//       print('Error fetching user: $e');
//       rethrow;
//     }
//   }

//   // Future<Map<String, dynamic>> getUserDetails(String token, String userId) async {
//   //   // CORRECT URL: explicitly using the base API domain without '/token'
//   //   // If your 'apiUrl' variable ends in '/token', we need to strip it or use a different constant.
//   //
//   //   // Option 1: Hardcode the base for safety to test
//   //   final String baseApi = 'https://api.sandbox-pay.aero.inc';
//   //
//   //   final uri = Uri.parse('$baseApi/user').replace(queryParameters: {
//   //     'id': userId,
//   //   });
//   //
//   //   print('Requesting: $uri'); // Should print: .../user?id=1500522
//   //
//   //   final headers = {
//   //     'Content-Type': 'application/json',
//   //     'accept': 'application/json',
//   //     'authorizationToken': 'Bearer $token',
//   //   };
//   //
//   //   try {
//   //     final response = await http.get(uri, headers: headers);
//   //
//   //     print('Response Status: ${response.statusCode}');
//   //
//   //     List<BankAccountModelDetails> accounts = [];
//   //     final bankInfo = data['userBankInfo'];
//   //     final accountList = userController.user.value.accounts;
//   //     print('account adding');
//   //     accountList.add(BankAccountModelDetails(
//   //       appUserId: widgetUserId,
//   //       bankDetailsId: bankDetailsUuid.v4(),
//   //       consumerId: bankInfo['userId'],
//   //       userForMerchantToken: tokenTreeblazzForMerchantToken.value,
//   //       bankAccountId: bankInfo['bankAccountId'],
//   //       linked: true,
//   //       lastTransactionId: bankInfo['accountLast4'],
//   //     ));
//   //
//   //     List<Map<String, dynamic>> accountsJson =
//   //     accountList.map((a) => a.toJson()).toList();
//   //     print('account added');
//   //
//   //     final userData = {'accounts': accountsJson};
//   //     await userRepository.updateSingleField(userData);
//   //     log('updated the user data');
//   //
//   //
//   //     if (response.statusCode == 200) {
//   //       final data = json.decode(response.body);
//   //       print('here is the user response ${response.body}');
//   //
//   //
//   //
//   //
//   //       return data;
//   //     } else {
//   //       print('Failed Body: ${response.body}');
//   //       throw Exception('Failed to get user details: ${response.statusCode}');
//   //     }
//   //   } catch (e) {
//   //     print('Error fetching user details: $e');
//   //     rethrow;
//   //   }
//   // }
//   Future<String> _getUserForMerchantToken(
//       String userId, String merchantId) async {
//     final response = await http.post(
//       Uri.parse(apiUrl),
//       headers: {'Content-Type': 'application/json'},
//       body: json.encode({
//         'api_key': apiKey,
//         'api_secret': apiSecret,
//         'scope': 'userForMerchant',
//         'id': merchantId,
//         'userId': userId,
//       }),
//     );
//     final data = json.decode(response.body);
//     print('User For Merchant Token: $data');
//     return data['token'] ?? '';
//   }

//   Future<void> _getAerosyncWidgetCredentials(
//       String userForMerchantToken) async {
//     final response = await http.get(
//       Uri.parse(aggregatorUrl),
//       headers: {
//         'Content-Type': 'application/json',
//         'accept': 'application/json',
//         'authorizationToken': 'Bearer $userForMerchantToken',
//       },
//     );
//     final data = json.decode(response.body);
//     aerosyncToken.value = data['token'] ?? '';
//     deeplink.value = data['fastlinkURL'] ?? '';
//     consumerId.value = data['username'] ?? '';
//     print('Aerosync Widget Credentials: $data');
//   }

//   var bankDetailsUuid = const Uuid();

//   // Future<void> linkBankAccount(
//   //     String widgetUserId, String widgetUserPassword) async {
//   //   try {
//   //     isLoading.value = true;
//   //     status.value = "Linking bank account...";
//   //     log(status.value);
//   //
//   //     final response = await http.post(
//   //       Uri.parse('https://api.sandbox-pay.aero.inc/linkAccountFromAggregator'),
//   //       headers: {
//   //         'Content-Type': 'application/json',
//   //         'accept': 'application/json',
//   //         'authorizationToken':
//   //             'Bearer ${tokenTreeblazzForMerchantToken.value}',
//   //       },
//   //       body: json.encode({
//   //         'user_id': widgetUserId,
//   //         'user_password': widgetUserPassword,
//   //         'aggregator': 'aerosync',
//   //       }),
//   //     );
//   //
//   //     if (response.statusCode == 200) {
//   //       final data = json.decode(response.body);
//   //       log('here is linking response $data');
//   //
//   //       status.value = data['success'].toString();
//   //       if (status.value == 'true') {
//   //         final bankInfo = data['userBankInfo'];
//   //         final int balanceCents = bankInfo['balance'] ?? 0;
//   //
//   //         // Your order total in dollars from cart controller
//   //         final double orderTotalDollars =
//   //             CartController.instance.orderTotal.value;
//   //
//   //         // Convert order total to cents for comparison
//   //         final int orderTotalCents = (orderTotalDollars * 100).round();
//   //
//   //         log('balanceCents $balanceCents and orderTotalCents $orderTotalCents');
//   //
//   //         // Check if user has sufficient balance
//   //         // if (orderTotalCents > balanceCents) {
//   //         //
//   //         //   //
//   //         //   // Get.snackbar("Insufficient Balance",
//   //         //   //     "Your bank balance (\$${(balanceCents / 100).toStringAsFixed(2)}) is insufficient for the order amount (\$${orderTotalDollars.toStringAsFixed(2)}). Please add funds or select another bank.",
//   //         //   //     backgroundColor: Colors.red,
//   //         //   //     duration: const Duration(seconds: 3));
//   //         //   log('insufficient Balance');
//   //         //   isLoading.value = false;
//   //         //   return;
//   //         // }
//   //
//   //         // Add bank account locally
//   //         List<BankAccountModelDetails> accounts = [];
//   //         final accountList = userController.user.value.accounts;
//   //         print('account adding');
//   //         accountList.add(BankAccountModelDetails(
//   //           appUserId: widgetUserId,
//   //           bankDetailsId: bankDetailsUuid.v4(),
//   //           consumerId: bankInfo['userId'],
//   //           userForMerchantToken: tokenTreeblazzForMerchantToken.value,
//   //           bankAccountId: bankInfo['bankAccountId'],
//   //           linked: true,
//   //           lastTransactionId: bankInfo['accountLast4'],
//   //         ));
//   //
//   //         List<Map<String, dynamic>> accountsJson =
//   //             accountList.map((a) => a.toJson()).toList();
//   //         print('account added');
//   //
//   //         final userData = {'accounts': accountsJson};
//   //         await userRepository.updateSingleField(userData);
//   //         log('updated the user data');
//   //
//   //         // Proceed with split transactions or payment initiation
//   //         await createSplitTransactions(
//   //          // bankAccountId: bankInfo['bankAccountId'].toString(),
//   //           userUuidA: userTreeblazz.value,
//   //           userUuidB: userDispensaryPartner.value,
//   //           userUuidC: userDeliveryPartner.value,
//   //           tokenA: tokenTreeblazzForMerchantToken.value,
//   //           tokenB: tokenDispensaryPartnerForMerchantToken.value,
//   //           tokenC: tokenDeliveryPartnerzForMerchantToken.value,
//   //           totalAmount: orderTotalDollars,
//   //         );
//   //       } else {
//   //         isLoading.value = false;
//   //         Get.snackbar(
//   //             "Bank Link Failed", data['error'] ?? "Unknown error occurred",
//   //             backgroundColor: Colors.red);
//   //       }
//   //     } else {
//   //       isLoading.value = false;
//   //       status.value = "Failed to link account: ${response.body}";
//   //       Get.snackbar("Bank Link Failed", "Server error: ${response.statusCode}",
//   //           backgroundColor: Colors.red);
//   //     }
//   //   } catch (e, stackTrace) {
//   //     isLoading.value = false;
//   //     status.value = "Failed to link account: $e";
//   //     log("linking failed $e and $stackTrace");
//   //     Get.snackbar("Bank Link Failed", e.toString(),
//   //         backgroundColor: Colors.red);
//   //   }
//   // }
//   Future<void> linkBankAccount(
//     String widgetUserId,
//     String widgetUserPassword,
//   ) async {
//     try {
//       isLoading.value = true;
//       status.value = "Linking bank account...";
//       log(status.value);

//       final response = await http.post(
//         Uri.parse('https://api.sandbox-pay.aero.inc/linkAccountFromAggregator'),
//         headers: {
//           'Content-Type': 'application/json',
//           'accept': 'application/json',
//           'authorizationToken':
//               'Bearer ${tokenTreeblazzForMerchantToken.value}',
//         },
//         body: json.encode({
//           'user_id': widgetUserId,
//           'user_password': widgetUserPassword,
//           'aggregator': 'aerosync',
//         }),
//       );

//       if (response.statusCode != 200) {
//         isLoading.value = false;
//         status.value = "Failed to link account";
//         Get.snackbar(
//           "Bank Link Failed",
//           "Server error: ${response.statusCode}",
//           backgroundColor: Colors.red,
//         );
//         return;
//       }

//       final data = json.decode(response.body);
//       log('Here is linking response $data');
//       isLoading.value = false;

//       if (data['success'] != true) {
//         isLoading.value = false;
//         Get.snackbar("Bank Link Failed", data['error'] ?? "Unknown error",
//             backgroundColor: Colors.red);
//         isLoading.value = false;
//         isLoading.refresh();

//         return;
//       }

//       /// -----------------------------------------
//       /// Extract bank info
//       /// -----------------------------------------
//       final bankInfo = data['userBankInfo'];
//       final linkedBankId = bankInfo["bankAccountId"].toString();
//       final balanceCents = bankInfo["balance"] ?? 0;

//       final double orderTotalDollars = CartController.instance.orderTotal.value;

//       final int orderTotalCents = (orderTotalDollars * 100).round();

//       log("balanceCents $balanceCents and orderTotalCents $orderTotalCents");

//       /// ❗ If needed enable this later
//       // if (orderTotalCents > balanceCents) {
//       //   log('Insufficient Balance');
//       //   isLoading.value = false;
//       //   return;
//       // }

//       /// -----------------------------------------
//       /// SAVE BANK ACCOUNT LOCALLY (No Duplicates)
//       /// -----------------------------------------
//       final accountList = userController.user.value.accounts;

//       final exists = accountList.any(
//         (acc) => acc.bankAccountId.toString() == linkedBankId,
//       );

//       if (exists) {
//         log("Bank already exists. Skipping add.");
//       } else {
//         log("Adding new bank account: $linkedBankId");

//         final newAccount = BankAccountModelDetails(
//           appUserId: bankInfo["userId"].toString(),
//           bankDetailsId: const Uuid().v4(),
//           userId: bankInfo["userId"].toString(),
//           userForMerchantToken: tokenTreeblazzForMerchantToken.value,
//           bankAccountId: linkedBankId,
//           linked: bankInfo["status"] == "verified",
//           lastTransactionId: bankInfo["accountLast4"].toString(),

//           // Extra API fields
//           bankName: bankInfo["bankName"],
//           accountLast4: bankInfo["accountLast4"]?.toString(),
//           name: bankInfo["name"],
//           externalBankAccountId: bankInfo["externalBankAccountId"],
//           isSelected: bankInfo["isSelected"] == 1,
//           accountType: bankInfo["accountType"],
//           status: bankInfo["status"],
//           createdDate: int.parse(bankInfo["createdDate"]),
//         );

//         accountList.add(newAccount);

//         List<Map<String, dynamic>> accountsJson =
//             accountList.map((a) => a.toJson()).toList();

//         await userRepository.updateSingleField({"accounts": accountsJson});

//         log("Bank account stored successfully");
//       }

//       /// -----------------------------------------
//       /// CONTINUE WITH SPLIT TRANSACTIONS
//       /// -----------------------------------------
//       await createSplitTransactions(
//         userUuidA: userTreeblazz.value,
//         userUuidB: userDispensaryPartner.value,
//         userUuidC: userDeliveryPartner.value,
//         tokenA: tokenTreeblazzForMerchantToken.value,
//         tokenB: tokenDispensaryPartnerForMerchantToken.value,
//         tokenC: tokenDeliveryPartnerzForMerchantToken.value,
//         totalAmount: orderTotalDollars,
//       );
//       isLoading.value = false;
//     } catch (e, stackTrace) {
//       isLoading.value = false;
//       status.value = "Failed to link account: $e";

//       log("Linking failed $e");
//       log(stackTrace.toString());

//       Get.snackbar("Bank Link Failed", e.toString(),
//           backgroundColor: Colors.red);
//     } finally {
//       isLoading.value = false;
//     }
//   }

//   Future<void> createSplitTransactions({
//     // required String bankAccountId,
//     required String userUuidA,
//     required String userUuidB,
//     required String userUuidC,
//     required String tokenA,
//     required String tokenB,
//     required String tokenC,
//     required double totalAmount,
//   }) async {
//     try {
//       log('slip transetion API is calling');
//       isLoading.value = true;
//       // 🔹 Run all 3 merchant transactions concurrently
//       final responses = await Future.wait([
//         _createTransactionForMerchant(
//             merchantId: merchantIdTreeBlazz,
//             userUuid: userUuidA,
//             //   bankAccountId: bankAccountId,
//             token: tokenA,
//             amount: 1
//             //double.parse(cartController.serviceFee.value.toStringAsFixed(2)),
//             ),
//         _createTransactionForMerchant(
//             merchantId: merchantIdDispensaryPartner,
//             userUuid: userUuidB,
//             //  bankAccountId: bankAccountId,
//             token: tokenB,
//             amount: 1
//             //double.parse(cartController.totalCartAmount.value.toStringAsFixed(2)),
//             ),
//         _createTransactionForMerchant(
//             merchantId: merchantIdDeliveryPartner,
//             userUuid: userUuidC,
//             //bankAccountId: bankAccountId,
//             token: tokenC,
//             amount: 1
//             //double.parse(cartController.orderShipping.value.toStringAsFixed(2)),
//             ),
//       ]);

//       final List<SplitTransaction> splitTxList = responses.map((responseMap) {
//         final String merchantId = responseMap['merchantId'] as String;
//         final data = json.decode(responseMap['responseBody'] as String);
//         return SplitTransaction(
//           merchantName: data['merchantName'] ?? 'Unknown Merchant',
//           merchantId:
//               merchantId, // <--- 🔑 Use the stored ID from the custom map
//           transactionId: data['transactionId']?.toString(),
//           uuid: data['uuid']?.toString(),
//           amount: data['amount'] is Map
//               ? data['amount']['value'].toString()
//               : data['amount']?.toString(),
//           timestamp: data['timestamp'] ?? DateTime.now().toIso8601String(),
//           success: data['success'] == true || data['status'] == 'success',
//           errorCode: data['code'],
//           errorMessage: data['error'],
//         );
//       }).toList();

//       // 🔹 Verify that all succeeded
//       final allSucceeded = splitTxList.every((tx) => tx.success == true);

//       if (!allSucceeded) {
//         throw Exception('One or more transactions failed');
//       }

//       // 🔹 Create a master splitTransactionId
//       final splitTransactionId = const Uuid().v4();
//       final transactionUuid = const Uuid().v4();
//       final orderId = await orderUpdateFirebase();

//       // 🔹 Build and log TransactionModel
//       final transactionModel = TransactionModel(
//         userId: FirebaseAuth.instance.currentUser!.uid,
//         transactionId: transactionUuid,
//         cardId: splitTransactionId,
//         splitTransactionId: splitTransactionId,
//         orderId: orderId,
//         itemPrice: cartController.totalCartAmount.toStringAsFixed(2),
//         taxFee: cartController.orderTax.toStringAsFixed(2),
//         serviceFee: cartController.serviceFee.toStringAsFixed(2),
//         shippingFee: cartController.orderShipping.toStringAsFixed(2),
//         discount: cartController.orderDiscount.toStringAsFixed(2),
//         totalAmount: totalAmount.toStringAsFixed(2),
//         currency: TransactionCurrency(type: "USD", defaultValue: "USD"),
//         timestamps: TransactionTimestamps(
//           createdAt: DateTime.now().toIso8601String(),
//           updatedAt: DateTime.now().toIso8601String(),
//         ),
//         splitTransactions: splitTxList,
//         paymentStatus: TransactionPaymentStatus(
//           type: allSucceeded,
//           paymentStatus: allSucceeded ? 'completed' : 'failed',
//         ),
//       );

//       log('✅ Split Transaction Model Created: ${jsonEncode(transactionModel.toJson())}');

//       await FirebaseFirestore.instance
//           .collection("Transactions")
//           .doc()
//           .set(transactionModel.toJson());

//       Navigator.pop(Get.context!);

//       // Get.snackbar(
//       //   "Transaction Successful",
//       //   "Payment completed successfully!",
//       //   snackPosition: SnackPosition.BOTTOM,
//       //   backgroundColor: Colors.greenAccent,
//       //   colorText: Colors.black,
//       // );
//       isLoading.value = false;
//       Get.to(() => const OrderPlacedScreen());
//     } catch (e, stackTrace) {
//       log("❌ Error in split transactions: $e\n$stackTrace");
//       // Get.snackbar(
//       //   "Payment Failed",
//       //   "One or more transactions failed. Please try again.",
//       //   backgroundColor: Colors.redAccent,
//       //   colorText: Colors.white,
//       // );
//       isLoading.value = false;
//       Navigator.pop(Get.context!);
//     } finally {
//       isLoading.value = false;
//     }
//   }

//   Future<Map<String, dynamic>> _createTransactionForMerchant({
//     required String merchantId,
//     required String userUuid,
//     //  required String bankAccountId,
//     required String token,
//     required double amount,
//   }) async {
//     log('Processing transaction - Merchant: $merchantId, Amount: $amount  token $token uuid $userUuid');
//     isLoading.value = true;

//     try {
//       final bankTransactionUuid = const Uuid().v4();
//       final response = await http.post(
//         Uri.parse('https://api.sandbox-pay.aero.inc/transaction'),
//         headers: {
//           'Content-Type': 'application/json',
//           'authorizationToken': 'Bearer $token',
//           'X-API-Version': '1.1',
//         },
//         body: json.encode({
//           "amount": amount,
//           "merchantId": merchantId,
//           "uuid": bankTransactionUuid,
//           "userUuid": userUuid,
//           //"bankAccountId": bankAccountId,
//         }),
//       );

//       log('Transaction response: ${response.statusCode} - ${response.body}');

//       if (response.statusCode != 200) {
//         throw Exception('Transaction failed: ${response.body}');
//       }

//       // 🌟 MODIFICATION 1: Return the merchantId alongside the response body
//       return {
//         'merchantId': merchantId,
//         'responseBody': response.body,
//       };
//     } catch (e) {
//       log('Error in merchant transaction: $e');
//       rethrow;
//     } finally {
//       isLoading.value = false;
//     }
//   }

//   Future<void> confirmUserWithMFA({
//     BuildContext? context,
//     required String userId,
//     required String otpCode, // This variable holds the OTP value
//     required String phoneNumber,
//   }) async {
//     isLoading.value = true;
//     // Validate that user exists and tokens are available
//     // if (userId.isEmpty) {
//     //   throw Exception(
//     //       'User ID cannot be empty. User may not have been created.');
//     // }
//     //
//     // if (tokenTreeblazzForMerchantToken.value.isEmpty) {
//     //   throw Exception(
//     //       'User-for-merchant token not available. Please ensure user was created successfully.');
//     // }

//     final url = Uri.parse('https://api.sandbox-pay.aero.inc/confirmUser');

//     final response = await http.post(
//       url,
//       headers: {
//         'Content-Type': 'application/json',
//         'accept': 'application/json',
//         'authorizationToken': 'Bearer $tokenTreeBlazz',
//         'X-API-Version': '1.1',
//       },
//       body: jsonEncode(
//           {"userId": userId, "code": otpCode, "phone_number": phoneNumber}),
//     );

//     final data = jsonDecode(response.body);
//     log("RAW RESPONSE BODY: ${response.body}"); // <--- Do this!
//     log('here is the confirm body response $data ');
//     // Future.delayed(const Duration(seconds: 2), () {
//     //   isUserConfirmed.value = true;
//     //   log('isUserConfirmed set to true after 2 seconds');
//     // });

//     if (response.statusCode == 200) {
//       if (data['success'] == true) {
//         isUserConfirmed.value = data['success'];
//         log('user confirmation is ${isUserConfirmed.value}');

//         //linkBankAccount(widgetUserId, widgetUserPassword)

//         //   Navigator.pop(context!);
//       } else {
//         final errorMessage = data['error']?['message'] ?? 'Unknown error';
//         MySnackBar.showError(title: 'Failed', message: errorMessage);
//         final errorCode = data['error']?['code'] ?? '';
//         log('❌ OTP verification failed: $errorMessage (Code: $errorCode)');
//         // ToastBar.show(context!,"Wrong OTP Entered");
//         // throw Exception('OTP verification failed: $errorMessage');
//       }
//     } else {
//       final errorMessage = data['error']?['message'] ?? 'Unknown error';
//       final errorCode = data['error']?['code'] ?? '';
//       log('❌ Failed to confirm user. Status: ${response.statusCode}, Error: $errorMessage (Code: $errorCode)');
//       throw Exception(
//           'Failed to confirm user. Status: ${response.statusCode} ($errorMessage)');
//     }
//     // Get.back();
//   }

//   Future<void> unverifyUserForMfaTesting({
//     required String merchantToken, // Should be the Merchant Token
//     required String userId,
//     required String merchantId,
//   }) async {
//     isLoading.value = true;
//     // 1. Correct Endpoint
//     final url =
//         Uri.parse('https://api.sandbox-pay.aero.inc/userMerchantVerification');

//     // Basic validation
//     if (userId.isEmpty || merchantToken.isEmpty || merchantId.isEmpty) {
//       log('❌ Unverify failed: Missing required parameters.');
//       return; // Fail silently or throw, but don't proceed with an invalid request
//     }

//     log('Attempting DELETE /userMerchantVerification for user $userId at merchant $merchantId');

//     try {
//       // 2. Correct HTTP Method: DELETE
//       final response = await http.delete(
//         url,
//         headers: {
//           'Content-Type': 'application/json',
//           'accept': 'application/json',
//           // Use the token passed as an argument
//           'authorizationToken': 'Bearer $merchantToken',
//         },
//         body: jsonEncode({
//           "userId": userId,
//           "merchantId": merchantId, // Use the merchantId passed as an argument
//         }),
//       );

//       final data = jsonDecode(response.body);
//       log('User Unverification Response: ${response.statusCode} - $data');

//       if (response.statusCode == 200 && data['success'] == true) {
//         log('✅ User $userId successfully UNVERIFIED for MFA testing.');
//       } else {
//         final errorMessage = data['error']?['message'] ?? 'Unknown error';
//         log('❌ Failed to unverify user: $errorMessage (Code: ${data['error']?['code']})');
//         // Throwing here is okay, but often for testing steps like this, logging and continuing is sufficient.
//         // For robustness, you may want to throw:
//         // throw Exception('Failed to unverify user: $errorMessage');+
//       }
//     } catch (e) {
//       log('Exception during user unverification: $e');
//       // throw e; // Re-throw if critical
//     }
//   }

//   Future<void> _newUserProcess() async {
//     tokenTreeblazzForMerchantToken.value =
//         await _getUserForMerchantToken(userIdOnce.value, merchantIdTreeBlazz);
//     await _getAerosyncWidgetCredentials(tokenTreeblazzForMerchantToken.value);

//     tokenDispensaryPartner.value =
//         await _getMerchantToken(merchantIdDispensaryPartner);
//     userDispensaryPartner.value =
//         await createAeropayUser(authToken: tokenDispensaryPartner.value);
//     tokenDispensaryPartnerForMerchantToken.value =
//         await _getUserForMerchantToken(
//             userDispensaryPartner.value, merchantIdDispensaryPartner);
//     await _getAerosyncWidgetCredentials(
//         tokenDispensaryPartnerForMerchantToken.value);

//     tokenDeliveryPartner.value =
//         await _getMerchantToken(merchantIdDeliveryPartner);
//     userDeliveryPartner.value =
//         await createAeropayUser(authToken: tokenDeliveryPartner.value);
//     tokenDeliveryPartnerzForMerchantToken.value =
//         await _getUserForMerchantToken(
//             userDeliveryPartner.value, merchantIdDeliveryPartner);
//     await _getAerosyncWidgetCredentials(
//         tokenDeliveryPartnerzForMerchantToken.value);
//   }

//   Future<void> _networkUserProcess() async {
//     tokenTreeblazzForMerchantToken.value =
//         await _getUserForMerchantToken(userIdOnce.value, merchantIdTreeBlazz);

//     tokenDispensaryPartner.value =
//         await _getMerchantToken(merchantIdDispensaryPartner);
//     userDispensaryPartner.value =
//         await createAeropayUser(authToken: tokenDispensaryPartner.value);
//     tokenDispensaryPartnerForMerchantToken.value =
//         await _getUserForMerchantToken(
//             userDispensaryPartner.value, merchantIdDispensaryPartner);

//     tokenDeliveryPartner.value =
//         await _getMerchantToken(merchantIdDeliveryPartner);
//     userDeliveryPartner.value =
//         await createAeropayUser(authToken: tokenDeliveryPartner.value);
//     tokenDeliveryPartnerzForMerchantToken.value =
//         await _getUserForMerchantToken(
//             userDeliveryPartner.value, merchantIdDeliveryPartner);
//   }

//   Future<void> DeleteUserMerchantVerification(BuildContext context) async {
//     isLoading.value = true;
//        tokenTreeBlazz.value = await _getMerchantToken(merchantIdTreeBlazz);

//        userTreeblazz.value = await createAeropayUser(authToken:
//    tokenTreeBlazz.value);

//           // userTreeblazz.value = await _createUserForMerchant(context,
//           //     tokenTreeBlazz.value, merchantIdTreeBlazz,
//           //     withHeader: false);

//           await unverifyUserForMfaTesting(
//               merchantId: merchantIdTreeBlazz,
//               userId: userTreeblazz.value,
//               merchantToken: tokenTreeBlazz.value);
//                List<BankAccountModelDetails> accounts = [];
//            await userRepository.updateSingleField({"accounts": accounts});
//   }

//   // Future<String> confirmUserWithMFA({
//   //   required String userId,
//   //   required String otpCode,
//   //   required String phoneNumber,
//   // }) async {
//   //   final url = Uri.parse('https://api.sandbox-pay.aero.inc/confirmUser');

//   //   final response = await http.post(
//   //     url,
//   //     headers: {
//   //       'Content-Type': 'application/json',
//   //       'accept': 'application/json',
//   //       'authorizationToken': 'Bearer ${tokenTreeBlazz.value}',
//   //       'X-API-Version': '1.1',
//   //     },
//   //     body: jsonEncode({
//   //       "userId": "$userId",
//   //       "code": "$otpCode",
//   //       "phone_number": "$phoneNumber"
//   //     }),
//   //   );

//   //   if (response.statusCode == 200) {
//   //     final data = jsonDecode(response.body);
//   //     log('here is the confirm body response $data');
//   //     if (data['success'] == true && data['userId'] != null) {
//   //       return data['userId'];
//   //     } else {
//   //       throw Exception(
//   //           'OTP verification failed: ${data['error'] ?? 'Unknown error'}');
//   //     }
//   //   } else {
//   //     log(response.body);
//   //     throw Exception(
//   //         'Failed to confirm user. Status: ${response.statusCode} ');
//   //   }
//   // }

//   Future<String> orderUpdateFirebase() async {
//     final orderController = Get.put(OrderController());
//     final cartController = Get.put(CartController());
//     final userController = UserController.instance;
//     final orderRepo = Get.put(OrderRepository());

//     RxList<OrderModel> orders = <OrderModel>[].obs;

//     // Generate unique order ID
//     final orderId = generateOrderID(
//       userController.user.value.id,
//       cartController.cartItems.first.product.storeId,
//       cartController.cartItems.first.product.id,
//     );

//     // Build suborders
//     final subOrders = await orderController.buildSubOrdersFromCart();

//     // Create order model with new subOrders list and other info
//     final orderModel = OrderModel(
//       id: orderId,
//       userId: userController.user.value.id,
//       subOrders: subOrders,
//       placedAt: DateTime.now(),
//       statusHistory: orderController.buildStatusHistory(),
//     );

//     // Place order on Firestore DB
//     await orderRepo.placeOrder(orderModel).onError(
//           (error, stackTrace) => throw stackTrace,
//         );
//     // Update stock for all products in cart
//     await ProductRepositories.instance
//         .updateProductStock(cartController.cartItems);

//     cartController.clearCart();
//     orders.insert(0, orderModel);
//     orders.refresh();

//     return orderId ?? "null";
//   }

//   bool? _parseBool(dynamic value) {
//     if (value == null) return null;
//     if (value is bool) return value;
//     if (value is int) return value == 1;
//     if (value is String) {
//       return value.toLowerCase() == 'true' || value == '1';
//     }
//     return null;
//   }

//   int? _parseInt(dynamic value) {
//     if (value == null) return null;
//     if (value is int) return value;
//     if (value is String) return int.tryParse(value);
//     return null;
//   }
// }
// '