import 'dart:convert';
import 'dart:developer';
import 'package:aerosync_flutter_sdk/aerosync_flutter_SDK.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:uuid/uuid.dart';

import '../../../controllers/user_controller.dart';
import '../../../data/models/bank_account_details_model.dart';
import '../../../data/models/order_model.dart';
import '../../../data/models/transection_model.dart';
import '../../../data/repositories/user_repository.dart';
import '../../../utils/constant/enum.dart';
import '../../../utils/helper/random_orderId_generator.dart';
import '../../shop/cart/controller/cart_controller.dart';
import '../../shop/checkout/view/screens/order_placed_screen.dart';
import '../../shop/order/controller/order_controller.dart';
import '../../shop/order/repositories/order_repository.dart';
import '../../shop/product/repositories/product_repositories.dart';
import '../screen/widgets/payment_dialogs.dart';

class AeropayController extends GetxController {
  static AeropayController get instance => Get.find<AeropayController>();
  final cartController = CartController.instance;
  static const String baseUrl = "https://sandbox-api.aeropay.com/v2";
  static const String apiUrl = "https://api.sandbox-pay.aero.inc/token";
  final userController = UserController.instance;
  final userRepository = UserRepository.instance;
  static const String aggregatorUrl =
      'https://api.sandbox-pay.aero.inc/aggregatorCredentials?aggregator=aerosync';
  // AeroPay sandbox credentials
  static const String apiKey = "8e7291d8-d637-40c6-85fa-14883892e884";
  static const String apiSecret = "dc4d22e3-9f8a-43c6-b8a9-c515aea28850";
  RxList<BankAccountModelDetails> bankAccounts =
      <BankAccountModelDetails>[].obs;
  RxString bankId = ''.obs;
  RxBool isUserConfirmed = false.obs;
  final selectedIndex = RxnInt();

  var status = ''.obs;

  // Merchant IDs for split
  final String merchantIdTreeBlazz = '1584';
  final String merchantIdDispensaryPartner = '2004';
  final String merchantIdDeliveryPartner = '2005';
  var isLoading = false.obs;
  var isLinkAccountButtonLoading = false.obs;

  var aerosyncToken = ''.obs;
  var deeplink = ''.obs;
  var consumerId = ''.obs;

  RxString merchantToken = ''.obs;
  RxInt userId = 0.obs;
  RxInt selectedBankAccountId = 0.obs;

  RxString userTreeblazz = ''.obs;
  RxString userDispensaryPartner = ''.obs;
  RxString userDeliveryPartner = ''.obs;
  RxString tokenTreeblazzForMerchantToken = ''.obs;
  RxString tokenDispensaryPartnerForMerchantToken = ''.obs;
  RxString tokenDeliveryPartnerzForMerchantToken = ''.obs;
  RxString tokenTreeBlazz = ''.obs;
  RxString tokenDispensaryPartner = ''.obs;
  RxString tokenDeliveryPartner = ''.obs;
  RxString existUserDisplayMessage = ''.obs;

  /// Step 1: Generate merchant token
  Future<String> _getMerchantToken(String merchantId) async {
    final url = Uri.parse(apiUrl);
    final response = await http.post(
      url,
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({
        'api_key': apiKey,
        'api_secret': apiSecret,
        'scope': 'merchant',
        'id': merchantId,
      }),
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      log("✅ Merchant Token Generated: $data and merchantId: $merchantId");
      return data["token"];
    } else {
      print("❌ Failed to generate token: ${response.body}");
      throw Exception("Failed to generate merchant token");
    }
  }

  Future<String> _createUserForMerchant(String token,
      {bool withHeader = false}) async {
    var user = userController.user.value.userName;
    String email = userController.user.value.email;
    var phone = userController.user.value.phone;

    String userFirstName = user.split(" ")[0];
    String userLastName = user.split(" ").length > 1 ? user.split(" ")[1] : "";

    debugPrint("✅ User Created: $userFirstName and merchantId: $userLastName");

    final headers = {
      'authorizationToken': 'Bearer $token',
      'Content-Type': 'application/json',
    };

    if (withHeader) headers['X-API-Version'] = '1.1';

    final response = await http.post(
      Uri.parse('https://api.sandbox-pay.aero.inc/user'),
      headers: headers,
      body: json.encode({
        'first_name': "${userFirstName}",
        'last_name': "{$userLastName}",
        'phone_number': "+$phone",
        'email': email,
      }),
    );

    final data = json.decode(response.body);
    log('User Created at Merchant $userFirstName $userLastName $email $phone   $data');

    // Consolidated Error Handling: Checks non-200 status codes
    if (response.statusCode != 200) {
      final errorMsg = data['error']?['message'] ??
          data['error']?.toString() ??
          'Unknown error';
      final errorCode = data['error']?['code'] ?? '';
      log('❌ Failed to create user. Status: ${response.statusCode}, Error: $errorMsg (Code: $errorCode)');
      throw Exception('Failed to create user for merchant  $errorMsg');
    }

    // Success Handling: Checks for success=true (Status Code 200)
    if (data['success'] == true) {
      String? userId;
      dynamic bankAccountData;

      // Case 1: Standard User object found (User created, found, or accounts returned)
      if (data['user'] != null && data['user']['userId'] != null) {
        userId = data['user']['userId'].toString();
        bankAccountData = data['user']['bankAccounts']; // Accounts are here
        log('✅ User created/found successfully with userId: $userId');
      }

      // Case 2: Network User / existingUser object found (MFA Trigger)
      else if (data['existingUser'] != null &&
          data['existingUser']['userId'] != null) {
        userId = data['existingUser']['userId'].toString();
        bankId.value = data['existingUser']['userId'].toString();
        // bankAccountData remains null/empty for MFA trigger
        existUserDisplayMessage.value = data['displayMessage'];
        log('⚠️ Network User found. MFA required for userId: $userId. Display: ${data['displayMessage']}');
      }

      // If we got a userId, process the accounts (if available) and return the ID.
      if (userId != null) {
        // Only process bank accounts if they are present in the response
        if (bankAccountData != null) {
          for (var bankAccount in bankAccountData) {
            bankAccounts.add(_mapBankAccountDetails(
                Map<String, dynamic>.from(bankAccount as Map)));
          }
        }

        return userId;
      }
    }

    // If success=true but no 'user' or 'existingUser' was found, throw an error
    final errorMsg = data['error']?['message'] ??
        data['error']?.toString() ??
        'Unknown error';
    final errorCode = data['error']?['code'] ?? '';
    log('❌ Failed to create user: $errorMsg (Code: $errorCode)');
    throw Exception('Failed to create user for merchant $errorMsg');
  }

  Future<String> createAeropayUser({
    required String authToken, // Your JWT Bearer token
    //String type = 'consumer', // Defaults to 'consumer'
    // String? businessName, // Required only if type is 'business'
    // Toggle for sandbox/production URL
  }) async {
    var user = userController.user.value.userName;
    String email = userController.user.value.email;
    var phone = userController.user.value.phone;

    String userFirstName = user.split(" ")[0];
    String userLastName = user.split(" ").length > 1 ? user.split(" ")[1] : "";
    debugPrint("✅ User Created: $userFirstName and merchantId: $userLastName");

    // 1. Define the Endpoint URL (Sandbox URL from your screenshot)
    // final String baseUrl = isSandbox
    //     ? 'https://api.sandbox-pay.aero.inc/user'
    //     : 'https://api.pay.aero.inc/user'; // Verify prod URL in your docs

    final Uri url = Uri.parse('https://api.sandbox-pay.aero.inc/user');

    // 2. Prepare the Headers
    // Note: Your screenshot shows 'authorizationToken' instead of the standard 'Authorization'
    final Map<String, String> headers = {
      'Content-Type': 'application/json',
      'accept': 'application/json',
      'authorizationToken': 'Bearer $authToken',
    };

    // 3. Prepare the Body
    final Map<String, dynamic> bodyData = {
      'first_name': "${userFirstName}",
      'last_name': "{$userLastName}",
      'phone_number': "+$phone",
      'email': email,

      /// "type": type,
    };

    // if (type == 'business' && businessName != null) {
    //   bodyData['business_name'] = businessName;
    // }

    try {
      // 4. Send the POST request
      final http.Response response = await http.post(
        url,
        headers: headers,
        body: jsonEncode(bodyData),
      );
      String userId;

      // 5. Handle the Response
      final responseBody = jsonDecode(response.body);

      if (response.statusCode == 200 || response.statusCode == 201) {
        print("✅ User Created Successfully: $responseBody");
        userId = responseBody['user']['userId'].toString();
        return userId;
        ;
      } else {
        print("❌ Error Creating User: ${response.statusCode}");
        print("Response: $responseBody");
        throw Exception(
            'Failed to create user: ${responseBody['message'] ?? 'Unknown error'}');
      }
    } catch (e) {
      print("❌ Exception: $e");
      rethrow;
    }
  }

  Future<void> initiateSplitPayment(

    PaymentFlowType paymentFlowType, {
    BuildContext? context,
  }) async {
    try {
      print("Initializing Aeropay");
      bankAccounts.clear();
      isLoading.value = true;
      status.value = "Initializing...";
      switch (paymentFlowType) {
        case PaymentFlowType.newUser:
          tokenTreeBlazz.value = await _getMerchantToken(merchantIdTreeBlazz);
          // userTreeblazz.value = await _createUserForMerchant(
          //     tokenTreeBlazz.value, merchantIdTreeBlazz,
          //     withHeader: false);
          //
          // await unverifyUserForMfaTesting(
          //     merchantId: merchantIdTreeBlazz,
          //     userId: userTreeblazz.value,
          //     merchantToken: tokenTreeBlazz.value);

          userTreeblazz.value = await _createUserForMerchant(
              tokenTreeBlazz.value,
              withHeader: true);

          tokenTreeblazzForMerchantToken.value = await _getUserForMerchantToken(
              userTreeblazz.value, merchantIdTreeBlazz);
          await _getAerosyncWidgetCredentials(
              tokenTreeblazzForMerchantToken.value);

          tokenDispensaryPartner.value =
              await _getMerchantToken(merchantIdDispensaryPartner);
          userDispensaryPartner.value =
              await _createUserForMerchant(tokenDispensaryPartner.value);
          tokenDispensaryPartnerForMerchantToken.value =
              await _getUserForMerchantToken(
                  userDispensaryPartner.value, merchantIdDispensaryPartner);
          await _getAerosyncWidgetCredentials(
              tokenDispensaryPartnerForMerchantToken.value);

          tokenDeliveryPartner.value =
              await _getMerchantToken(merchantIdDeliveryPartner);
          userDeliveryPartner.value =
              await _createUserForMerchant(tokenDeliveryPartner.value);
          tokenDeliveryPartnerzForMerchantToken.value =
              await _getUserForMerchantToken(
                  userDeliveryPartner.value, merchantIdDeliveryPartner);
          await _getAerosyncWidgetCredentials(
              tokenDeliveryPartnerzForMerchantToken.value);
          print("Create Split Transactions: bankId ${bankId.value},"
              " userUuidA ${userTreeblazz.value},"
              " userUuidB ${userDispensaryPartner.value}, "
              "userUuidC ${userDeliveryPartner.value},"
              " tokenA ${tokenTreeblazzForMerchantToken.value},"
              " tokenB ${tokenDispensaryPartnerForMerchantToken.value},"
              " tokenC ${tokenDeliveryPartnerzForMerchantToken.value},");

          // If Aeropay reports an existing user, trigger MFA + account selection
          if (existUserDisplayMessage.value.isNotEmpty) {
            await handleNetworkUserVerificationAndSelection(context);
            return;
          }

          break;
        case PaymentFlowType.networkUser:
          tokenTreeBlazz.value = await _getMerchantToken(merchantIdTreeBlazz);

          ///
          // userTreeblazz.value = await _createUserForMerchant(
          //     tokenTreeBlazz.value,
          //     withHeader: false);
          //
          // await unverifyUserForMfaTesting(
          //     merchantId: merchantIdTreeBlazz,
          //     userId: userTreeblazz.value,
          //     merchantToken: tokenTreeBlazz.value);
          ///
          ///
          userTreeblazz.value = await _createUserForMerchant(
              tokenTreeBlazz.value,
              withHeader: true);

          tokenDispensaryPartner.value =
              await _getMerchantToken(merchantIdDispensaryPartner);
          userDispensaryPartner.value =
              await createAeropayUser(authToken: tokenDispensaryPartner.value);

          tokenDeliveryPartner.value =
              await _getMerchantToken(merchantIdDeliveryPartner);
          userDeliveryPartner.value = await createAeropayUser(
            authToken: tokenDeliveryPartner.value,
         );

         await handleNetworkUserVerificationAndSelection(context);
          break;
        case PaymentFlowType.returningUser:
          print("🧩 Flow: Returning User");
          // Returning user already has a linked bank
          // if (selectedAccount == null) {
          //   throw Exception("Returning user flow requires a selected account.");
          // }
          // tokenTreeblazzForMerchantToken.value = await _getUserForMerchantToken(
          //     selectedAccount.userId ?? '', merchantIdTreeBlazz);
          // await _getAerosyncWidgetCredentials(
          //     tokenTreeblazzForMerchantToken.value);
          //
          // tokenDispensaryPartnerForMerchantToken.value =
          //     await _getUserForMerchantToken(
          //         selectedAccount.userId ?? '', merchantIdDispensaryPartner);
          // await _getAerosyncWidgetCredentials(
          //     tokenDispensaryPartnerForMerchantToken.value);
          //
          // tokenDeliveryPartnerzForMerchantToken.value =
          //     await _getUserForMerchantToken(
          //         selectedAccount.userId ?? '', merchantIdDeliveryPartner);
          // await _getAerosyncWidgetCredentials(
          //     tokenDeliveryPartnerzForMerchantToken.value);

          await handleNetworkUserVerificationAndSelection(context);

          break;
      }

      status.value = "Ready to connect bank account!";
      // Don't set loading to false here - it will be managed by the next step
      // (either createSplitTransactions or Aerosync widget callbacks)
    } catch (e, stackTrack) {
      print("Error initializing Aeropay: $e and stackTrack $stackTrack");
      status.value = "Init failed: $e";
      isLoading.value = false; // Only set to false on error
      rethrow; // Re-throw so calling code can handle it
    }
  }

  Future<void> handleNetworkUserVerificationAndSelection(
      BuildContext? context) async {
    final dialogContext = context ?? Get.context;

    if (dialogContext == null) {
      log('❌ Unable to show dialogs: context is null');
      return;
    }
    log('here is the value existUserDisplayMessage ${existUserDisplayMessage.value}');

    // Only show confirm dialog if existUserDisplayMessage is set
    if (existUserDisplayMessage.value.isNotEmpty) {
      log('🔐 Starting network user verification flow');
      final bool? isVerified =
          await BankAccountSelectionDialog.showConfirmUserWithMFADialog(
        dialogContext,
        userTreeblazz.value.toString(),
        "+${userController.user.value.phone.toString()}",
        userController.user.value.email,
      );

      if (isVerified != true) {
        log('⚠️ MFA dialog closed without verification');
        Get.snackbar(
          "Verification Required",
          "Please verify your Aeropay identity to continue.",
          backgroundColor: Colors.orangeAccent,
        );
        isUserConfirmed.value = false;
        return;
      }

      log('✅ MFA verified, getting user-for-merchant token...');
    }
    if(userTreeblazz.value!=''&& userTreeblazz.value.isNotEmpty){

      Map<String, dynamic> data = {'aeropayUserId': userTreeblazz.value};

       await userRepository.updateSingleField(data);

    }

    log('here is aeropay User Id ${userController.user.value.aeropayUserId}'
        ' and ${userTreeblazz.value}');

    try {
      // Get userForMerchant token first after MFA confirmation

      await _prepareMerchantTokensForSplit();

      log('✅ Token obtained, loading Aeropay bank accounts...');
      await _getUserAeropayAccount(userTreeblazz.value);
    } catch (e, stackTrace) {
      log('❌ Failed to load Aeropay accounts: $e and stackTrace $stackTrace');
      Get.snackbar(
        "Unable to fetch accounts",
        e.toString().replaceFirst('Exception: ', ''),
        backgroundColor: Colors.redAccent,
      );
      isUserConfirmed.value = false;
      return;
    }

    if (bankAccounts.isEmpty) {
      log('❌ Aeropay returned 0 linked accounts for user ${userTreeblazz.value}');

      status.value = "Linking bank account...";

      // Load Aerosync SDK and link account
      await loadAerosyncSDKAndLinkAccount(dialogContext);

      isUserConfirmed.value = false;
      return;
    }

    log('📋 Showing Aeropay bank selection dialog');
    final selectedBankAccountId =
        await BankAccountSelectionDialog.show(dialogContext, bankAccounts);

    if (selectedBankAccountId == null) {
      log('⚠️ User closed bank selection dialog without choosing');
      isUserConfirmed.value = false;
      return;
    }

    log('✅ User selected Aeropay bank account id: $selectedBankAccountId');
    final selectedAccount = _findBankAccountById(selectedBankAccountId);

    if (selectedAccount == null) {
      log('❌ Selected bank account id not found in local list');
      Get.snackbar(
        "Selection Failed",
        "Unable to continue with the selected bank account. Please try again.",
        backgroundColor: Colors.redAccent,
      );
      isUserConfirmed.value = false;
      return;
    }

    bankId.value = selectedAccount.bankAccountId ?? selectedBankAccountId;
    userId.value = int.tryParse(selectedAccount.userId ?? '0') ?? 0;

    log('✅ Network user flow ready. bankId=${bankId.value}, userId=${userId.value}');
    isUserConfirmed.value = true;
  }
  // }Future<void> _handleNetworkUserVerificationAndSelection(
  //     BuildContext? context) async {
  //   final dialogContext = context ?? Get.context;
  //
  //   if (dialogContext == null) {
  //     log('❌ Unable to show dialogs: context is null');
  //     return;
  //   }
  //
  //   log('🔐 Starting network user verification flow');
  //   final bool? isVerified =
  //       await BankAccountSelectionDialog.showConfirmUserWithMFADialog(
  //     dialogContext,
  //     userTreeblazz.value.toString(),
  //     "+${userController.user.value.phone.toString()}",
  //     userController.user.value.email,
  //   );
  //
  //   if (isVerified != true) {
  //     log('⚠️ MFA dialog closed without verification');
  //     Get.snackbar(
  //       "Verification Required",
  //       "Please verify your Aeropay identity to continue.",
  //       backgroundColor: Colors.orangeAccent,
  //     );
  //     isUserConfirmed.value = false;
  //     return;
  //   }
  //
  //   log('✅ MFA verified, getting user-for-merchant token...');
  //   try {
  //     // Get userForMerchant token first after MFA confirmation
  //     tokenTreeblazzForMerchantToken.value = await _getUserForMerchantToken(
  //         userTreeblazz.value, merchantIdTreeBlazz);
  //
  //     log('✅ Token obtained, loading Aeropay bank accounts...');
  //     await _loadUserBankAccountsFromNetwork(userTreeblazz.value);
  //   } catch (e, stackTrace) {
  //     log('❌ Failed to load Aeropay accounts: $e and stackTrace $stackTrace');
  //     Get.snackbar(
  //       "Unable to fetch accounts",
  //       e.toString().replaceFirst('Exception: ', ''),
  //       backgroundColor: Colors.redAccent,
  //     );
  //     isUserConfirmed.value = false;
  //     return;
  //   }
  //
  //   if (bankAccounts.isEmpty) {
  //     log('❌ Aeropay returned 0 linked accounts for user ${userTreeblazz.value}');
  //     Get.snackbar(
  //       "No Accounts Found",
  //       "We could not find any linked bank accounts for your Aeropay profile.",
  //       backgroundColor: Colors.redAccent,
  //     );
  //     isUserConfirmed.value = false;
  //     return;
  //   }
  //
  //   log('📋 Showing Aeropay bank selection dialog');
  //   final selectedBankAccountId =
  //       await BankAccountSelectionDialog.show(dialogContext, bankAccounts);
  //
  //   if (selectedBankAccountId == null) {
  //     log('⚠️ User closed bank selection dialog without choosing');
  //     isUserConfirmed.value = false;
  //     return;
  //   }
  //
  //   log('✅ User selected Aeropay bank account id: $selectedBankAccountId');
  //   final selectedAccount = _findBankAccountById(selectedBankAccountId);
  //
  //   if (selectedAccount == null) {
  //     log('❌ Selected bank account id not found in local list');
  //     Get.snackbar(
  //       "Selection Failed",
  //       "Unable to continue with the selected bank account. Please try again.",
  //       backgroundColor: Colors.redAccent,
  //     );
  //     isUserConfirmed.value = false;
  //     return;
  //   }
  //
  //   bankId.value = selectedAccount.bankAccountId ?? selectedBankAccountId;
  //   userId.value = int.tryParse(selectedAccount.userId ?? '0') ?? 0;
  //
  //   try {
  //     log('🔄 Preparing user-for-merchant tokens for split payments');
  //     await _prepareMerchantTokensForSplit();
  //   } catch (e) {
  //     log('❌ Failed to prepare merchant tokens: $e');
  //     Get.snackbar(
  //       "Setup Incomplete",
  //       "Could not prepare payment tokens. Please try again.",
  //       backgroundColor: Colors.redAccent,
  //     );
  //     isUserConfirmed.value = false;
  //     return;
  //   }
  //
  //   log('✅ Network user flow ready. bankId=${bankId.value}, userId=${userId.value}');
  //   isUserConfirmed.value = true;
  // }

  Future<void> _prepareMerchantTokensForSplit() async {
    tokenTreeblazzForMerchantToken.value = await _getUserForMerchantToken(
        userTreeblazz.value, merchantIdTreeBlazz);

    tokenDispensaryPartnerForMerchantToken.value =
        await _getUserForMerchantToken(
            userTreeblazz.value, merchantIdDispensaryPartner);

    tokenDeliveryPartnerzForMerchantToken.value =
        await _getUserForMerchantToken(
            userTreeblazz.value, merchantIdDeliveryPartner);
  }

  Future<void> _getAggregatorCredentialsAndLinkAccount() async {
    await _getAerosyncWidgetCredentials(tokenTreeblazzForMerchantToken.value);

    await _getAerosyncWidgetCredentials(
        tokenDispensaryPartnerForMerchantToken.value);

    await _getAerosyncWidgetCredentials(
        tokenDeliveryPartnerzForMerchantToken.value);
  }

  /// Loads Aerosync Flutter SDK widget and handles account linking
  Future<void> loadAerosyncSDKAndLinkAccount(BuildContext? context) async {
    final dialogContext = context ?? Get.context;
    if (dialogContext == null) {
      log('❌ Unable to open Aerosync SDK: context is null');
      isLoading.value = false;
      return;
    }

    // Check if context is still mounted and has a Navigator
    if (!dialogContext.mounted) {
      log('❌ Context is not mounted');
      isLoading.value = false;
      return;
    }

    try {
      // Get aggregator credentials first
      await _getAggregatorCredentialsAndLinkAccount();

      // Verify credentials are available
      if (aerosyncToken.value.isEmpty || deeplink.value.isEmpty) {
        log('❌ Aerosync credentials not available');
        Get.snackbar(
          "Setup Error",
          "Unable to load bank linking widget. Please try again.",
          backgroundColor: Colors.redAccent,
        );
        isLoading.value = false;
        return;
      }

      // Check context again before navigation
      if (!dialogContext.mounted) {
        log('❌ Context no longer mounted before navigation');
        isLoading.value = false;
        return;
      }

      // Open Aerosync SDK widget
      await Navigator.of(dialogContext).push(
        MaterialPageRoute(
          builder: (context) => AerosyncSDKPage(
            env: "sandbox",
            token: aerosyncToken.value,
            style: {
              'width': '${MediaQuery.of(context).size.width * 0.85}',
              'height': '${MediaQuery.of(context).size.height * 0.75}',
              'bgColor': '#FAFAFA',
            },
            theme: "light",
            deeplink: deeplink.value,
            consumerId: consumerId.value,
            handleMFA: false,
            jobId: "",
            userId: userTreeblazz.value,
            onEvent: (eventType, data) =>
                log("Aerosync Event: $eventType $data"),
            onSuccess: (eventType, data) async {
              log("Aerosync Success: $eventType $data");
              try {
                final successData = (data is String)
                    ? jsonDecode(data)
                    : Map<String, dynamic>.from(data);
                final payload = successData['payload'];
                final widgetUserId = payload['user_id'];
                final widgetUserPassword = payload['user_password'];
                if (widgetUserId != null && widgetUserPassword != null) {
                  // Link the account
                  await linkBankAccount(widgetUserId, widgetUserPassword);
                  // After successful linking, set isUserConfirmed to true
                  isUserConfirmed.value = true;
                  log('✅ Account linked successfully, isUserConfirmed set to true');
                } else {
                  log('⚠️ Widget credentials missing from success data');
                  isLoading.value = false;
                  Get.snackbar(
                    "Linking Failed",
                    "Unable to retrieve bank account credentials.",
                    backgroundColor: Colors.redAccent,
                  );
                }
              } catch (e, stackTrace) {
                log('❌ Error processing Aerosync success: $e\n$stackTrace');
                isLoading.value = false;
                Get.snackbar(
                  "Linking Failed",
                  "Error processing bank account link: ${e.toString()}",
                  backgroundColor: Colors.redAccent,
                );
              }
            },
            onClose: (t, d) {
              log("Aerosync Widget Closed: $d");
              // Only set loading to false if user closes without completing
              if (!isLoading.value) {
                isLoading.value = false;
              }
            },
            onLoad: (t, d) => log("Aerosync Widget Loaded: $d"),
            onError: (t, d) {
              log("Aerosync Widget Error: $d");
              isLoading.value = false;
              Get.snackbar(
                "Widget Error",
                "An error occurred while linking your bank account.",
                backgroundColor: Colors.redAccent,
              );
            },
          ),
        ),
      );
    } catch (e, stackTrace) {
      log('❌ Error loading Aerosync SDK: $e\n$stackTrace');
      isLoading.value = false;
      Get.snackbar(
        "Setup Error",
        "Failed to load bank linking widget: ${e.toString()}",
        backgroundColor: Colors.redAccent,
      );
    }
  }

  /// Loads Aerosync Flutter SDK widget and handles account linking

  Future<void> _getUserAeropayAccount(String userUuid) async {
    if (userUuid.isEmpty) {
      throw Exception('Cannot fetch accounts without a user id');
    }

    // Use userForMerchant token after MFA confirmation
    if (tokenTreeblazzForMerchantToken.value.isEmpty) {
      throw Exception(
          'User-for-merchant token not available. Please complete MFA verification first.');
    }

    final response = await http.get(
      Uri.parse('https://api.sandbox-pay.aero.inc/user?userId=$userUuid'),
      headers: {
        'Content-Type': 'application/json',
        'accept': 'application/json',
        'authorizationToken': 'Bearer ${tokenTreeblazzForMerchantToken.value}',
        'X-API-Version': '1.1',
      },
    );

    final data = jsonDecode(response.body);
    log('user bank accounts response $data');

    // Check for error response (success: 0 or success != true)
    if (response.statusCode != 200 ||
        (data['success'] != true && data['success'] != 1)) {
      final errorMessage = data['error'] is String
          ? data['error']
          : (data['error'] is Map
              ? data['error']['message'] ?? 'Unknown error'
              : 'Unknown error');
      final errorCode = data['code'] ?? '';
      throw Exception(
          'Failed to fetch user accounts: $errorMessage${errorCode.isNotEmpty ? ' (Code: $errorCode)' : ''}');
    }

    // Safely extract bank accounts
    final bankAccountsData = data['user']?['bankAccounts'];
    if (bankAccountsData == null) {
      log('⚠️ No bankAccounts field in response');
      bankAccounts.clear();
      return;
    }

    if (bankAccountsData is! List) {
      log('⚠️ bankAccounts is not a list: ${bankAccountsData.runtimeType}');
      bankAccounts.clear();
      return;
    }

    final accounts = bankAccountsData
        .map((account) {
          try {
            return _mapBankAccountDetails(
                Map<String, dynamic>.from(account as Map));
          } catch (e) {
            log('⚠️ Error mapping account: $e');
            return null;
          }
        })
        .whereType<BankAccountModelDetails>()
        .toList();

    bankAccounts.assignAll(accounts);
  }

  BankAccountModelDetails? _findBankAccountById(String bankAccountId) {
    try {
      return bankAccounts.firstWhere(
        (account) => account.bankAccountId == bankAccountId,
      );
    } catch (_) {
      return null;
    }
  }

  Future<String> _getUserForMerchantToken(
      String userId, String merchantId) async {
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

  var bankDetailsUuid = const Uuid();

  Future<void> linkBankAccount(
      String widgetUserId, String widgetUserPassword) async {
    try {
      isLoading.value = true;
      status.value = "Linking bank account...";
      log(status.value);

      final response = await http.post(
        Uri.parse('https://api.sandbox-pay.aero.inc/linkAccountFromAggregator'),
        headers: {
          'Content-Type': 'application/json',
          'accept': 'application/json',
          'authorizationToken':
              'Bearer ${tokenTreeblazzForMerchantToken.value}',
        },
        body: json.encode({
          'user_id': widgetUserId,
          'user_password': widgetUserPassword,
          'aggregator': 'aerosync',
        }),
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        log('here is linking response $data');

        status.value = data['success'].toString();
        if (status.value == 'true') {
          final bankInfo = data['userBankInfo'];
          final int balanceCents = bankInfo['balance'] ?? 0;

          // Your order total in dollars from cart controller
          final double orderTotalDollars =
              CartController.instance.orderTotal.value;

          // Convert order total to cents for comparison
          final int orderTotalCents = (orderTotalDollars * 100).round();

          log('balanceCents $balanceCents and orderTotalCents $orderTotalCents');

          // Check if user has sufficient balance
          // if (orderTotalCents > balanceCents) {
          //
          //   //
          //   // Get.snackbar("Insufficient Balance",
          //   //     "Your bank balance (\$${(balanceCents / 100).toStringAsFixed(2)}) is insufficient for the order amount (\$${orderTotalDollars.toStringAsFixed(2)}). Please add funds or select another bank.",
          //   //     backgroundColor: Colors.red,
          //   //     duration: const Duration(seconds: 3));
          //   log('insufficient Balance');
          //   isLoading.value = false;
          //   return;
          // }

          // Add bank account locally (merge, avoid duplicates)
          // final existingAccounts = List<BankAccountModelDetails>.from(
          //     userController.user.value.accounts);
          // final linkedId = bankInfo['bankAccountId'].toString();
          // final alreadyLinked =
          //     existingAccounts.any((a) => a.bankAccountId == linkedId);
          //
          // if (!alreadyLinked) {
          //   existingAccounts.add(BankAccountModelDetails(
          //     appUserId: widgetUserId,
          //     bankDetailsId: bankDetailsUuid.v4(),
          //     userId: bankInfo['userId']?.toString(),
          //     userForMerchantToken: tokenTreeblazzForMerchantToken.value,
          //     bankAccountId: linkedId,
          //     linked: true,
          //     lastTransactionId: bankInfo['accountLast4']?.toString(),
          //     bankName: bankInfo['bankName'],
          //     accountLast4: bankInfo['accountLast4']?.toString(),
          //     name: bankInfo['name'],
          //     externalBankAccountId: bankInfo['externalBankAccountId'],
          //     isSelected: bankInfo['isSelected'] == 1,
          //     accountType: bankInfo['accountType'],
          //     status: bankInfo['status'],
          //     createdDate:
          //         int.tryParse(bankInfo['createdDate']?.toString() ?? ''),
          //   ));
          // }
          //
          // await userRepository.updateSingleField(
          //     {'accounts': existingAccounts.map((a) => a.toJson()).toList()});
          // log('updated the user data with ${existingAccounts.length} account(s)');

          // Proceed with split transactions or payment initiation
          await createSplitTransactions(
            bankAccountId: bankInfo['bankAccountId'].toString(),
            userId: userTreeblazz.value,
            tokenA: tokenTreeblazzForMerchantToken.value,
            tokenB: tokenDispensaryPartnerForMerchantToken.value,
            tokenC: tokenDeliveryPartnerzForMerchantToken.value,
            totalAmount: orderTotalDollars,
          );
        } else {
          isLoading.value = false;
          Get.snackbar(
              "Bank Link Failed", data['error'] ?? "Unknown error occurred",
              backgroundColor: Colors.red);
        }
      } else {
        isLoading.value = false;
        status.value = "Failed to link account: ${response.body}";
        Get.snackbar("Bank Link Failed", "Server error: ${response.statusCode}",
            backgroundColor: Colors.red);
      }
    } catch (e, stackTrace) {
      isLoading.value = false;
      status.value = "Failed to link account: $e";
      log("linking failed $e and $stackTrace");
      Get.snackbar("Bank Link Failed", e.toString(),
          backgroundColor: Colors.red);
    }
  }

  Future<void> createSplitTransactions({
    required String bankAccountId,
    required String userId,
    required String tokenA,
    required String tokenB,
    required String tokenC,
    required double totalAmount,
  }) async {
    try {
      log('slip transetion API is calling');
      isLoading.value = true;
      // 🔹 Run all 3 merchant transactions concurrently
      final responses = await Future.wait([
        _createTransactionForMerchant(
            merchantId: merchantIdTreeBlazz,
            userUuid: userId,
            bankAccountId: bankAccountId,
            token: tokenA,
            amount: 1
            //double.parse(cartController.serviceFee.value.toStringAsFixed(2)),
            ),
        _createTransactionForMerchant(
            merchantId: merchantIdDispensaryPartner,
            userUuid: userId,
            bankAccountId: bankAccountId,
            token: tokenB,
            amount: 1
            //double.parse(cartController.totalCartAmount.value.toStringAsFixed(2)),
            ),
        _createTransactionForMerchant(
            merchantId: merchantIdDeliveryPartner,
            userUuid: userId,
            bankAccountId: bankAccountId,
            token: tokenC,
            amount: 1
            //double.parse(cartController.orderShipping.value.toStringAsFixed(2)),
            ),
      ]);

      final List<SplitTransaction> splitTxList = responses.map((responseMap) {
        final String merchantId = responseMap['merchantId'] as String;
        final data = json.decode(responseMap['responseBody'] as String);
        return SplitTransaction(
          merchantName: data['merchantName'] ?? 'Unknown Merchant',
          merchantId:
              merchantId, // <--- 🔑 Use the stored ID from the custom map
          transactionId: data['transactionId']?.toString(),
          uuid: data['uuid']?.toString(),
          amount: data['amount'] is Map
              ? data['amount']['value'].toString()
              : data['amount']?.toString(),
          timestamp: data['timestamp'] ?? DateTime.now().toIso8601String(),
          success: data['success'] == true || data['status'] == 'success',
          errorCode: data['code'],
          errorMessage: data['error'],
        );
      }).toList();

      // 🔹 Verify that all succeeded
      final allSucceeded = splitTxList.every((tx) => tx.success == true);

      if (!allSucceeded) {
        throw Exception('One or more transactions failed');
      }

      // 🔹 Create a master splitTransactionId
      final splitTransactionId = const Uuid().v4();
      final transactionUuid = const Uuid().v4();
      final orderId = await orderUpdateFirebase();

      // 🔹 Build and log TransactionModel
      final transactionModel = TransactionModel(
        userId: FirebaseAuth.instance.currentUser!.uid,
        transactionId: transactionUuid,
        cardId: splitTransactionId,
        splitTransactionId: splitTransactionId,
        orderId: orderId,
        itemPrice: cartController.totalCartAmount.toStringAsFixed(2),
        taxFee: cartController.orderTax.toStringAsFixed(2),
        serviceFee: cartController.serviceFee.toStringAsFixed(2),
        shippingFee: cartController.orderShipping.toStringAsFixed(2),
        discount: cartController.orderDiscount.toStringAsFixed(2),
        totalAmount: totalAmount.toStringAsFixed(2),
        currency: TransactionCurrency(type: "USD", defaultValue: "USD"),
        timestamps: TransactionTimestamps(
          createdAt: DateTime.now().toIso8601String(),
          updatedAt: DateTime.now().toIso8601String(),
        ),
        splitTransactions: splitTxList,
        paymentStatus: TransactionPaymentStatus(
          type: allSucceeded,
          paymentStatus: allSucceeded ? 'completed' : 'failed',
        ),
      );

      log('✅ Split Transaction Model Created: ${jsonEncode(transactionModel.toJson())}');

      await FirebaseFirestore.instance
          .collection("Transactions")
          .doc()
          .set(transactionModel.toJson());

      Navigator.pop(Get.context!);

      // Get.snackbar(
      //   "Transaction Successful",
      //   "Payment completed successfully!",
      //   snackPosition: SnackPosition.BOTTOM,
      //   backgroundColor: Colors.greenAccent,
      //   colorText: Colors.black,
      // );
      isLoading.value = false;
      Get.to(() => const OrderPlacedScreen());
    } catch (e, stackTrace) {
      log("❌ Error in split transactions: $e\n$stackTrace");
      // Get.snackbar(
      //   "Payment Failed",
      //   "One or more transactions failed. Please try again.",
      //   backgroundColor: Colors.redAccent,
      //   colorText: Colors.white,
      // );
      isLoading.value = false;
      Navigator.pop(Get.context!);
    } finally {
      isLoading.value = false;
    }
  }

  Future<Map<String, dynamic>> _createTransactionForMerchant({
    required String merchantId,
    required String userUuid,
    required String bankAccountId,
    required String token,
    required double amount,
  }) async {
    log('Processing transaction - Merchant: $merchantId, Amount: $amount accountId $bankAccountId token $token uuid $userUuid');
    // Don't set loading here - it's managed by createSplitTransactions
    // isLoading.value = true;

    try {
      final bankTransactionUuid = const Uuid().v4();
      final response = await http.post(
        Uri.parse('https://api.sandbox-pay.aero.inc/transaction'),
        headers: {
          'Content-Type': 'application/json',
          'authorizationToken': 'Bearer $token',
          'X-API-Version': '1.1',
        },
        body: json.encode({
          "amount": amount,
          "merchantId": merchantId,
          "uuid": bankTransactionUuid,
          "userUuid": userUuid,
          "bankAccountId": bankAccountId,
        }),
      );

      log('Transaction response: ${response.statusCode} - ${response.body}');

      if (response.statusCode != 200) {
        final errorData = jsonDecode(response.body);
        final errorMsg = errorData['error'] is Map
            ? errorData['error']['message'] ?? 'Transaction failed'
            : (errorData['error'] ?? 'Transaction failed');
        throw Exception('Transaction failed: $errorMsg');
      }

      // 🌟 MODIFICATION 1: Return the merchantId alongside the response body
      return {
        'merchantId': merchantId,
        'responseBody': response.body,
      };
    } catch (e) {
      log('Error in merchant transaction: $e');
      rethrow;
    }
    // Removed finally block - loading state managed by createSplitTransactions
  }

  Future<bool> confirmUserWithMFA({
    required String userId,
    required String otpCode, // This variable holds the OTP value
    required String phoneNumber,
  }) async {
    isLoading.value = true;
    try {
      if (userId.isEmpty) {
        throw Exception(
            'User ID cannot be empty. User may not have been created.');
      }

      final url = Uri.parse('https://api.sandbox-pay.aero.inc/confirmUser');

      final response = await http.post(
        url,
        headers: {
          'Content-Type': 'application/json',
          'accept': 'application/json',
          'authorizationToken': 'Bearer $tokenTreeBlazz',
          'X-API-Version': '1.1',
        },
        body: jsonEncode(
            {"userId": userId, "code": otpCode, "phone_number": phoneNumber}),
      );

      final data = jsonDecode(response.body);
      log('here is the confirm body response $data ');

      if (response.statusCode == 200) {
        if (data['success'] == true) {
          return true;
        } else {
          final errorMessage = data['error']?['message'] ?? 'Unknown error';
          final errorCode = data['error']?['code'] ?? '';
          log('❌ OTP verification failed: $errorMessage (Code: $errorCode)');
          throw Exception('OTP verification failed: $errorMessage');
        }
      } else {
        final errorMessage = data['error']?['message'] ?? 'Unknown error';
        final errorCode = data['error']?['code'] ?? '';
        log('❌ Failed to confirm user. Status: ${response.statusCode}, Error: $errorMessage (Code: $errorCode)');
        throw Exception(
            'Failed to confirm user. Status: ${response.statusCode} ($errorMessage)');
      }
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> unverifyUserForMfaTesting({
    required String merchantToken, // Should be the Merchant Token
    required String userId,
    required String merchantId,
  }) async {
    isLoading.value = true;
    // 1. Correct Endpoint
    final url =
        Uri.parse('https://api.sandbox-pay.aero.inc/userMerchantVerification');

    // Basic validation
    if (userId.isEmpty || merchantToken.isEmpty || merchantId.isEmpty) {
      log('❌ Unverify failed: Missing required parameters.');
      return; // Fail silently or throw, but don't proceed with an invalid request
    }

    log('Attempting DELETE /userMerchantVerification for user $userId at merchant $merchantId');

    try {
      // 2. Correct HTTP Method: DELETE
      final response = await http.delete(
        url,
        headers: {
          'Content-Type': 'application/json',
          'accept': 'application/json',
          // Use the token passed as an argument
          'authorizationToken': 'Bearer $merchantToken',
        },
        body: jsonEncode({
          "userId": userId,
          "merchantId": merchantId, // Use the merchantId passed as an argument
        }),
      );

      final data = jsonDecode(response.body);
      log('User Unverification Response: ${response.statusCode} - $data');

      if (response.statusCode == 200 && data['success'] == true) {
        log('✅ User $userId successfully UNVERIFIED for MFA testing.');
      } else {
        final errorMessage = data['error']?['message'] ?? 'Unknown error';
        log('❌ Failed to unverify user: $errorMessage (Code: ${data['error']?['code']})');
        // Throwing here is okay, but often for testing steps like this, logging and continuing is sufficient.
        // For robustness, you may want to throw:
        // throw Exception('Failed to unverify user: $errorMessage');+
      }
    } catch (e) {
      log('Exception during user unverification: $e');
      // throw e; // Re-throw if critical
    }
  }

  // Future<String> confirmUserWithMFA({
  //   required String userId,
  //   required String otpCode,
  //   required String phoneNumber,
  // }) async {
  //   final url = Uri.parse('https://api.sandbox-pay.aero.inc/confirmUser');

  //   final response = await http.post(
  //     url,
  //     headers: {
  //       'Content-Type': 'application/json',
  //       'accept': 'application/json',
  //       'authorizationToken': 'Bearer ${tokenTreeBlazz.value}',
  //       'X-API-Version': '1.1',
  //     },
  //     body: jsonEncode({
  //       "userId": "$userId",
  //       "code": "$otpCode",
  //       "phone_number": "$phoneNumber"
  //     }),
  //   );

  //   if (response.statusCode == 200) {
  //     final data = jsonDecode(response.body);
  //     log('here is the confirm body response $data');
  //     if (data['success'] == true && data['userId'] != null) {
  //       return data['userId'];
  //     } else {
  //       throw Exception(
  //           'OTP verification failed: ${data['error'] ?? 'Unknown error'}');
  //     }
  //   } else {
  //     log(response.body);
  //     throw Exception(
  //         'Failed to confirm user. Status: ${response.statusCode} ');
  //   }
  // }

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
          (error, stackTrace) => throw stackTrace,
        );
    // Update stock for all products in cart
    await ProductRepositories.instance
        .updateProductStock(cartController.cartItems);

    cartController.clearCart();
    orders.insert(0, orderModel);
    orders.refresh();

    return orderId;
  }

  BankAccountModelDetails _mapBankAccountDetails(
      Map<String, dynamic> bankAccount) {
    return BankAccountModelDetails(
      appUserId: bankAccount['userId']?.toString(),
      bankDetailsId: bankAccount['bankAccountId']?.toString(),
      userId: bankAccount['userId']?.toString(),
      accountType: bankAccount['accountType'],
      accountLast4: bankAccount['accountLast4']?.toString(),
      bankName: bankAccount['bankName'],
      name: bankAccount['name'],
      externalBankAccountId: bankAccount['externalBankAccountId'],
      isSelected: _parseBool(bankAccount['isSelected']),
      linked: _parseBool(bankAccount['linked']),
      lastTransactionId: bankAccount['lastTransactionId'],
      status: bankAccount['status'],
      createdDate: _parseInt(bankAccount['createdDate']),
      bankAccountId: bankAccount['bankAccountId']?.toString(),
    );
  }

  bool? _parseBool(dynamic value) {
    if (value == null) return null;
    if (value is bool) return value;
    if (value is int) return value == 1;
    if (value is String) {
      return value.toLowerCase() == 'true' || value == '1';
    }
    return null;
  }

  int? _parseInt(dynamic value) {
    if (value == null) return null;
    if (value is int) return value;
    if (value is String) return int.tryParse(value);
    return null;
  }
}
