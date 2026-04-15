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
import '../services/webhook_service.dart';
import '../utils/aeropay_constants.dart';

/// Main controller for Aeropay payment integration
///
/// Handles all Aeropay API interactions including:
/// - User creation and authentication
/// - Bank account linking and selection
/// - MFA verification
/// - Split payment transactions across multiple merchants
class AeropayController extends GetxController {
  // ============================================================================
  // Singleton Instance
  // ============================================================================

  static AeropayController get instance => Get.find<AeropayController>();

  // ============================================================================
  // Dependencies
  // ============================================================================

  final cartController = CartController.instance;
  final userController = UserController.instance;
  final userRepository = UserRepository.instance;
  final webhookService = Get.put(WebhookService());

  // ============================================================================
  // State Management - Bank Accounts
  // ============================================================================

  /// List of available bank accounts for the user
  final RxList<BankAccountModelDetails> bankAccounts =
      <BankAccountModelDetails>[].obs;

  /// Selected bank account ID
  final RxString bankId = ''.obs;

  /// Selected bank account index
  final RxnInt selectedIndex = RxnInt();

  // ============================================================================
  // State Management - User & Authentication
  // ============================================================================

  /// Whether user has completed MFA verification
  final RxBool isUserConfirmed = false.obs;

  /// Current user ID (integer)
  final RxInt userId = 0.obs;

  /// Selected bank account ID (integer)
  final RxInt selectedBankAccountId = 0.obs;

  /// Display message for existing user flow
  final RxString existUserDisplayMessage = ''.obs;

  // ============================================================================
  // State Management - User IDs per Merchant
  // ============================================================================

  /// User ID for TreeBlazz merchant
  final RxString userTreeblazz = ''.obs;

  /// User ID for Dispensary Partner merchant
  final RxString userDispensaryPartner = ''.obs;

  /// User ID for Delivery Partner merchant
  final RxString userDeliveryPartner = ''.obs;

  // ============================================================================
  // State Management - Tokens
  // ============================================================================

  /// Merchant token for TreeBlazz
  final RxString tokenTreeBlazz = ''.obs;

  /// Merchant token for Dispensary Partner
  final RxString tokenDispensaryPartner = ''.obs;

  /// Merchant token for Delivery Partner
  final RxString tokenDeliveryPartner = ''.obs;

  /// User-for-merchant token for TreeBlazz
  final RxString tokenTreeblazzForMerchantToken = ''.obs;

  /// User-for-merchant token for Dispensary Partner
  final RxString tokenDispensaryPartnerForMerchantToken = ''.obs;

  /// User-for-merchant token for Delivery Partner
  final RxString tokenDeliveryPartnerzForMerchantToken = ''.obs;

  /// General merchant token (legacy)
  final RxString merchantToken = ''.obs;

  // ============================================================================
  // State Management - Aerosync Widget
  // ============================================================================

  /// Aerosync widget token
  final RxString aerosyncToken = ''.obs;

  /// Aerosync widget deeplink URL
  final RxString deeplink = ''.obs;

  /// Aerosync consumer ID
  final RxString consumerId = ''.obs;

  // ============================================================================
  // State Management - Loading & Status
  // ============================================================================

  /// Main loading state
  final RxBool isLoading = false.obs;

  /// Loading state for link account button
  final RxBool isLinkAccountButtonLoading = false.obs;

  /// Current status message
  final RxString status = ''.obs;

  // ============================================================================
  // Public Methods - Payment Flow
  // ============================================================================

  /// Initiates the split payment flow based on the payment flow type
  ///
  /// [paymentFlowType] - The type of payment flow (newUser, networkUser, returningUser)
  /// [context] - Optional build context for showing dialogs
  Future<void> initiateSplitPayment(
    PaymentFlowType paymentFlowType, {
    BuildContext? context,
  }) async {
    try {
      log('🚀 Initializing Aeropay payment flow: $paymentFlowType');
      _resetState();
      isLoading.value = true;
      status.value = 'Initializing...';

      switch (paymentFlowType) {
        case PaymentFlowType.newUser:
          await _handleNewUserFlow(context);
          break;
        case PaymentFlowType.networkUser:
          await _handleNetworkUserFlow(context);
          break;
        case PaymentFlowType.returningUser:
          await _handleReturningUserFlow(context);
          break;
      }

      status.value = 'Ready to connect bank account!';
    } catch (e, stackTrace) {
      log('❌ Error initializing Aeropay: $e\n$stackTrace');
      status.value = 'Init failed: $e';
      isLoading.value = false;
      rethrow;
    }
  }

  /// Handles network user verification and bank account selection
  ///
  /// Shows MFA dialog if needed, then allows user to select or link a bank account
  Future<void> handleNetworkUserVerificationAndSelection(
    BuildContext? context,
  ) async {
    final dialogContext = context ?? Get.context;
    if (dialogContext == null) {
      log('❌ Unable to show dialogs: context is null');
      return;
    }

    // Show MFA dialog if needed
    if (existUserDisplayMessage.value.isNotEmpty) {
      final isVerified = await _showMfaVerificationDialog(dialogContext);
      if (isVerified != true) {
        _handleMfaCancellation();
        return;
      }
      log('✅ MFA verified, proceeding with account selection...');
    }

    // Update user's Aeropay ID in database
    await _updateUserAeropayId();

    try {
      // Prepare merchant tokens for split payment
      await _prepareMerchantTokensForSplit();

      // Fetch user's bank accounts
      await _getUserAeropayAccount(userTreeblazz.value);
    } catch (e, stackTrace) {
      log('❌ Failed to load Aeropay accounts: $e\n$stackTrace');
      _showErrorSnackbar(
        'Unable to fetch accounts',
        e.toString().replaceFirst('Exception: ', ''),
      );
      isUserConfirmed.value = false;
      return;
    }

    // If no accounts found, open linking widget
    if (bankAccounts.isEmpty) {
      log('❌ No bank accounts found, opening linking widget');
      status.value = 'Linking bank account...';
      await loadAerosyncSDKAndLinkAccount(dialogContext);
      isUserConfirmed.value = false;
      return;
    }

    // Show account selection dialog
    final selectedBankAccountId = await BankAccountSelectionDialog.show(
      dialogContext,
      bankAccounts,
    );

    if (selectedBankAccountId == null) {
      log('⚠️ User closed bank selection dialog without choosing');
      isUserConfirmed.value = false;
      return;
    }

    _handleBankAccountSelection(selectedBankAccountId);
  }

  /// Loads Aerosync SDK widget and handles account linking
  ///
  /// Opens the Aerosync widget for users to link their bank account
  Future<void> loadAerosyncSDKAndLinkAccount(BuildContext? context) async {
    final dialogContext = context ?? Get.context;
    if (dialogContext == null || !dialogContext.mounted) {
      log('❌ Unable to open Aerosync SDK: context is null or not mounted');
      isLoading.value = false;
      return;
    }

    try {
      // Get aggregator credentials
      await _getAggregatorCredentialsAndLinkAccount();

      // Verify credentials are available
      if (aerosyncToken.value.isEmpty || deeplink.value.isEmpty) {
        log('❌ Aerosync credentials not available');
        _showErrorSnackbar(
          'Setup Error',
          'Unable to load bank linking widget. Please try again.',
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
          builder: (context) => _buildAerosyncWidget(context),
        ),
      );
    } catch (e, stackTrace) {
      log('❌ Error loading Aerosync SDK: $e\n$stackTrace');
      isLoading.value = false;
      _showErrorSnackbar(
        'Setup Error',
        'Failed to load bank linking widget: ${e.toString()}',
      );
    }
  }

  /// Confirms user with MFA (OTP verification)
  ///
  /// [userId] - The user ID to confirm
  /// [otpCode] - The OTP code entered by the user
  /// [phoneNumber] - The user's phone number
  Future<bool> confirmUserWithMFA({
    required String userId,
    required String otpCode,
    required String phoneNumber,
  }) async {
    isLoading.value = true;
    try {
      if (userId.isEmpty) {
        throw Exception(
          'User ID cannot be empty. User may not have been created.',
        );
      }

      final response = await http.post(
        Uri.parse(AeropayConstants.confirmUserEndpoint),
        headers: AeropayConstants.getJsonHeadersWithVersion(
          authToken: tokenTreeBlazz.value,
        ),
        body: jsonEncode({
          'userId': userId,
          'code': otpCode,
          'phone_number': phoneNumber,
        }),
      );

      final data = jsonDecode(response.body);
      log('📧 Confirm user response: $data');

      if (response.statusCode == 200 && data['success'] == true) {
        return true;
      }

      final errorMessage = data['error']?['message'] ?? 'Unknown error';
      final errorCode = data['error']?['code'] ?? '';
      log('❌ OTP verification failed: $errorMessage (Code: $errorCode)');
      throw Exception('OTP verification failed: $errorMessage');
    } finally {
      isLoading.value = false;
    }
  }

  /// Creates split transactions across all three merchants
  ///
  /// [bankAccountId] - The selected bank account ID
  /// [userId] - The user ID
  /// [tokenA] - Token for TreeBlazz merchant
  /// [tokenB] - Token for Dispensary Partner merchant
  /// [tokenC] - Token for Delivery Partner merchant
  /// [totalAmount] - Total amount for the order
  Future<void> createSplitTransactions({
    required String bankAccountId,
    required String userId,
    required String tokenA,
    required String tokenB,
    required String tokenC,
    required double totalAmount,
  }) async {
    try {
      log('💳 Creating split transactions...');
      isLoading.value = true;

      // Run all 3 merchant transactions concurrently
      final responses = await Future.wait([
        _createTransactionForMerchant(
          merchantId: AeropayConstants.merchantIdTreeBlazz,
          userUuid: userId,
          bankAccountId: bankAccountId,
          token: tokenA,
          amount: 1.0, // TODO: Use actual service fee
        ),
        _createTransactionForMerchant(
          merchantId: AeropayConstants.merchantIdDispensaryPartner,
          userUuid: userId,
          bankAccountId: bankAccountId,
          token: tokenB,
          amount: 1.0, // TODO: Use actual cart total
        ),
        _createTransactionForMerchant(
          merchantId: AeropayConstants.merchantIdDeliveryPartner,
          userUuid: userId,
          bankAccountId: bankAccountId,
          token: tokenC,
          amount: 1.0, // TODO: Use actual shipping fee
        ),
      ]);

      // Map responses to SplitTransaction models
      final splitTxList = _mapResponsesToSplitTransactions(responses);

      // Verify all transactions succeeded
      final allSucceeded = splitTxList.every((tx) => tx.success == true);
      if (!allSucceeded) {
        throw Exception('One or more transactions failed');
      }

      //Create order and transaction records
      final orderId = await orderUpdateFirebase();
      final splitTransactionId = await _saveTransactionToFirestore(
        splitTxList: splitTxList,
        orderId: orderId,
        totalAmount: totalAmount,
      );

      // Start listening to webhook updates
      if (splitTransactionId != null) {
        _startListeningToWebhooks(splitTransactionId, orderId);
      }

      // Navigate to success screen
      Navigator.pop(Get.context!);
      isLoading.value = false;
      Get.to(() => const OrderPlacedScreen());
    } catch (e, stackTrace) {
      log('❌ Error in split transactions: $e\n$stackTrace');
      isLoading.value = false;
      Navigator.pop(Get.context!);
    } finally {
      isLoading.value = false;
    }
  }

  /// Links a bank account using widget credentials
  ///
  /// [widgetUserId] - User ID from Aerosync widget
  /// [widgetUserPassword] - User password from Aerosync widget
  Future<void> linkBankAccount(
    String widgetUserId,
    String widgetUserPassword,
  ) async {
    try {
      isLoading.value = true;
      status.value = 'Linking bank account...';
      log(status.value);

      final response = await http.post(
        Uri.parse(AeropayConstants.linkAccountEndpoint),
        headers: AeropayConstants.getJsonHeaders(
          authToken: tokenTreeblazzForMerchantToken.value,
        ),
        body: jsonEncode({
          'user_id': widgetUserId,
          'user_password': widgetUserPassword,
          'aggregator': AeropayConstants.aerosyncAggregator,
        }),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        log('🔗 Bank linking response: $data');

        if (data['success'] == true) {
          final bankInfo = data['userBankInfo'];
          final orderTotalDollars = CartController.instance.orderTotal.value;

          // Proceed with split transactions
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
          _showErrorSnackbar(
            'Bank Link Failed',
            data['error'] ?? 'Unknown error occurred',
          );
        }
      } else {
        isLoading.value = false;
        status.value = 'Failed to link account: ${response.body}';
        _showErrorSnackbar(
          'Bank Link Failed',
          'Server error: ${response.statusCode}',
        );
      }
    } catch (e, stackTrace) {
      isLoading.value = false;
      status.value = 'Failed to link account: $e';
      log('❌ Linking failed: $e\n$stackTrace');
      _showErrorSnackbar('Bank Link Failed', e.toString());
    }
  }

  // ============================================================================
  // Private Methods - Payment Flow Handlers
  // ============================================================================

  /// Handles new user payment flow
  Future<void> _handleNewUserFlow(BuildContext? context) async {
    // Setup TreeBlazz merchant
    tokenTreeBlazz.value = await _getMerchantToken(
      AeropayConstants.merchantIdTreeBlazz,
    );
    userTreeblazz.value = await _createUserForMerchant(
      tokenTreeBlazz.value,
      withHeader: true,
    );
    tokenTreeblazzForMerchantToken.value = await _getUserForMerchantToken(
      userTreeblazz.value,
      AeropayConstants.merchantIdTreeBlazz,
    );
    await _getAerosyncWidgetCredentials(
      tokenTreeblazzForMerchantToken.value,
    );

    // Setup Dispensary Partner merchant
    tokenDispensaryPartner.value = await _getMerchantToken(
      AeropayConstants.merchantIdDispensaryPartner,
    );
    userDispensaryPartner.value = await _createUserForMerchant(
      tokenDispensaryPartner.value,
    );
    tokenDispensaryPartnerForMerchantToken.value =
        await _getUserForMerchantToken(
      userDispensaryPartner.value,
      AeropayConstants.merchantIdDispensaryPartner,
    );
    await _getAerosyncWidgetCredentials(
      tokenDispensaryPartnerForMerchantToken.value,
    );

    // Setup Delivery Partner merchant
    tokenDeliveryPartner.value = await _getMerchantToken(
      AeropayConstants.merchantIdDeliveryPartner,
    );
    userDeliveryPartner.value = await _createUserForMerchant(
      tokenDeliveryPartner.value,
    );
    tokenDeliveryPartnerzForMerchantToken.value =
        await _getUserForMerchantToken(
      userDeliveryPartner.value,
      AeropayConstants.merchantIdDeliveryPartner,
    );
    await _getAerosyncWidgetCredentials(
      tokenDeliveryPartnerzForMerchantToken.value,
    );

    log('✅ All merchants setup complete');

    // If existing user detected, trigger MFA flow
    if (existUserDisplayMessage.value.isNotEmpty) {
      await handleNetworkUserVerificationAndSelection(context);
      return;
    }
  }

  /// Handles network user payment flow
  Future<void> _handleNetworkUserFlow(BuildContext? context) async {
    // Setup TreeBlazz merchant
    tokenTreeBlazz.value = await _getMerchantToken(
      AeropayConstants.merchantIdTreeBlazz,
    );
    // userTreeblazz.value = await _createUserForMerchant(
    //     tokenTreeBlazz.value,
    //     withHeader: false);
    //
    // await unverifyUserForMfaTesting(
    //
    //
    //     userId: userTreeblazz.value,
    //     merchantToken: tokenTreeBlazz.value);
    //

    userTreeblazz.value = await _createUserForMerchant(
      tokenTreeBlazz.value,
      withHeader: true,
    );

    // Setup Dispensary Partner merchant
    tokenDispensaryPartner.value = await _getMerchantToken(
      AeropayConstants.merchantIdDispensaryPartner,
    );
    userDispensaryPartner.value = await createAeropayUser(
      authToken: tokenDispensaryPartner.value,
    );

    // Setup Delivery Partner merchant
    tokenDeliveryPartner.value = await _getMerchantToken(
      AeropayConstants.merchantIdDeliveryPartner,
    );
    userDeliveryPartner.value = await createAeropayUser(
      authToken: tokenDeliveryPartner.value,
    );

    await handleNetworkUserVerificationAndSelection(context);
  }

  /// Handles returning user payment flow
  Future<void> _handleReturningUserFlow(BuildContext? context) async {
    log('🔄 Flow: Returning User');
    await handleNetworkUserVerificationAndSelection(context);
  }

  // ============================================================================
  // Private Methods - API Calls
  // ============================================================================

  /// Generates a merchant token for the given merchant ID
  Future<String> _getMerchantToken(String merchantId) async {
    final response = await http.post(
      Uri.parse(AeropayConstants.tokenEndpoint),
      headers: AeropayConstants.getJsonHeaders(),
      body: jsonEncode({
        'api_key': AeropayConstants.apiKey,
        'api_secret': AeropayConstants.apiSecret,
        'scope': 'merchant',
        'id': merchantId,
      }),
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      log('✅ Merchant token generated for merchant: $merchantId');
      return data['token'] as String;
    } else {
      log('❌ Failed to generate token: ${response.body}');
      throw Exception('Failed to generate merchant token');
    }
  }

  /// Creates a user for the given merchant token
  ///
  /// Returns the user ID and handles both new users and existing network users
  ///
  // Future<String> _createUserForMerchant(
  //   String token, {
  //   bool withHeader = false,
  // }) async {
  //   final user = userController.user.value;
  //   final userParts = user.userName.split(' ');
  //   final userFirstName = userParts[0];
  //   final userLastName = userParts.length > 1 ? userParts[1] : '';
  //
  //   final headers = AeropayConstants.getJsonHeaders(authToken: token);
  //   if (withHeader) {
  //     headers['X-API-Version'] = '1.1';
  //   }
  //
  //   final response = await http.post(
  //     Uri.parse(AeropayConstants.userEndpoint),
  //     headers: headers,
  //     body: jsonEncode({
  //       'first_name': "$userFirstName",
  //       'last_name': '$userLastName',
  //       'phone_number': '+${user.phone}',
  //       'email': user.email,
  //     }),
  //   );
  //
  //   final data = jsonDecode(response.body);
  //   log('👤 User creation response: $data');
  //
  //   if (response.statusCode != 200) {
  //     final errorMsg = data['error']?['message'] ??
  //         data['error']?.toString() ??
  //         'Unknown error';
  //     final errorCode = data['error']?['code'] ?? '';
  //     log('❌ Failed to create user. Status: ${response.statusCode}, Error: $errorMsg (Code: $errorCode)');
  //     throw Exception('Failed to create user for merchant: $errorMsg');
  //   }
  //
  //   if (data['success'] == true) {
  //     String? userId;
  //     dynamic bankAccountData;
  //
  //     // Case 1: Standard user (new or existing with accounts)
  //     if (data['user'] != null && data['user']['userId'] != null) {
  //       userId = data['user']['userId'].toString();
  //       bankAccountData = data['user']['bankAccounts'];
  //       log('✅ User created/found successfully with userId: $userId');
  //     }
  //     // Case 2: Network user (requires MFA)
  //     else if (data['existingUser'] != null &&
  //         data['existingUser']['userId'] != null) {
  //       userId = data['existingUser']['userId'].toString();
  //       bankId.value = userId;
  //       existUserDisplayMessage.value = data['displayMessage'] ?? '';
  //       log('⚠️ Network user found. MFA required for userId: $userId');
  //     }
  //
  //     if (userId != null) {
  //       // Process bank accounts if available
  //       if (bankAccountData != null && bankAccountData is List) {
  //         for (var account in bankAccountData) {
  //           bankAccounts.add(
  //             _mapBankAccountDetails(
  //               Map<String, dynamic>.from(account as Map),
  //             ),
  //           );
  //         }
  //       }
  //       return userId;
  //     }
  //   }
  //
  //   // If we reach here, something went wrong
  //   final errorMsg = data['error']?['message'] ??
  //       data['error']?.toString() ??
  //       'Unknown error';
  //   final errorCode = data['error']?['code'] ?? '';
  //   log('❌ Failed to create user: $errorMsg (Code: $errorCode)');
  //   throw Exception('Failed to create user for merchant: $errorMsg');
  // }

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
        'first_name': userFirstName,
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

  /// Creates an Aeropay user (alternative method)
  // Future<String> createAeropayUser({
  //   required String authToken,
  // }) async {
  //   final user = userController.user.value;
  //   final userParts = user.userName.split(' ');
  //   final userFirstName = userParts[0];
  //   final userLastName = userParts.length > 1 ? userParts[1] : '';
  //
  //   final response = await http.post(
  //     Uri.parse(AeropayConstants.userEndpoint),
  //     headers: AeropayConstants.getJsonHeaders(authToken: authToken),
  //     body: jsonEncode({
  //       'first_name': userFirstName,
  //       'last_name': userLastName??'',
  //       'phone_number': '+${user.phone}',
  //       'email': user.email,
  //     }),
  //   );
  //
  //   final responseBody = jsonDecode(response.body);
  //
  //   if (response.statusCode == 200 || response.statusCode == 201) {
  //     log('✅ User created successfully');
  //     return responseBody['user']['userId'].toString();
  //   } else {
  //     log('❌ Error creating user: ${response.statusCode}');
  //     throw Exception(
  //       'Failed to create user: ${responseBody['message'] ?? 'Unknown error'}',
  //     );
  //   }
  // }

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
      'first_name': userFirstName,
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

  /// Gets user-for-merchant token
  Future<String> _getUserForMerchantToken(
    String userId,
    String merchantId,
  ) async {
    final response = await http.post(
      Uri.parse(AeropayConstants.tokenEndpoint),
      headers: AeropayConstants.getJsonHeaders(),
      body: jsonEncode({
        'api_key': AeropayConstants.apiKey,
        'api_secret': AeropayConstants.apiSecret,
        'scope': 'userForMerchant',
        'id': merchantId,
        'userId': userId,
      }),
    );

    final data = jsonDecode(response.body);
    log('🔑 User-for-merchant token obtained');
    return data['token'] ?? '';
  }

  /// Gets Aerosync widget credentials
  Future<void> _getAerosyncWidgetCredentials(
    String userForMerchantToken,
  ) async {
    final response = await http.get(
      Uri.parse(AeropayConstants.aggregatorCredentialsEndpoint),
      headers: AeropayConstants.getJsonHeaders(
        authToken: userForMerchantToken,
      ),
    );

    final data = jsonDecode(response.body);
    aerosyncToken.value = data['token'] ?? '';
    deeplink.value = data['fastlinkURL'] ?? '';
    consumerId.value = data['username'] ?? '';
    log('🎨 Aerosync widget credentials obtained');
  }

  /// Fetches user's Aeropay bank accounts
  Future<void> _getUserAeropayAccount(String userUuid) async {
    if (userUuid.isEmpty) {
      throw Exception('Cannot fetch accounts without a user id');
    }

    if (tokenTreeblazzForMerchantToken.value.isEmpty) {
      throw Exception(
        'User-for-merchant token not available. Please complete MFA verification first.',
      );
    }

    final response = await http.get(
      Uri.parse('${AeropayConstants.userEndpoint}?userId=$userUuid'),
      headers: AeropayConstants.getJsonHeadersWithVersion(
        authToken: tokenTreeblazzForMerchantToken.value,
      ),
    );

    final data = jsonDecode(response.body);
    log('📋 User bank accounts response: $data');

    if (response.statusCode != 200 ||
        (data['success'] != true && data['success'] != 1)) {
      final errorMessage = data['error'] is String
          ? data['error']
          : (data['error'] is Map
              ? data['error']['message'] ?? 'Unknown error'
              : 'Unknown error');
      final errorCode = data['code'] ?? '';
      throw Exception(
        'Failed to fetch user accounts: $errorMessage${errorCode.isNotEmpty ? ' (Code: $errorCode)' : ''}',
      );
    }

    final bankAccountsData = data['user']?['bankAccounts'];
    if (bankAccountsData == null || bankAccountsData is! List) {
      log('⚠️ No bank accounts found in response');
      bankAccounts.clear();
      return;
    }

    final accounts = bankAccountsData
        .map((account) {
          try {
            return _mapBankAccountDetails(
              Map<String, dynamic>.from(account as Map),
            );
          } catch (e) {
            log('⚠️ Error mapping account: $e');
            return null;
          }
        })
        .whereType<BankAccountModelDetails>()
        .toList();

    bankAccounts.assignAll(accounts);
  }

  /// Creates a transaction for a specific merchant
  Future<Map<String, dynamic>> _createTransactionForMerchant({
    required String merchantId,
    required String userUuid,
    required String bankAccountId,
    required String token,
    required double amount,
  }) async {
    log('💳 Processing transaction - Merchant: $merchantId, Amount: $amount');

    try {
      final bankTransactionUuid = const Uuid().v4();
      final response = await http.post(
        Uri.parse(AeropayConstants.transactionEndpoint),
        headers: AeropayConstants.getJsonHeadersWithVersion(authToken: token),
        body: jsonEncode({
          'amount': amount,
          'merchantId': merchantId,
          'uuid': bankTransactionUuid,
          'userUuid': userUuid,
          'bankAccountId': bankAccountId,
        }),
      );

      log('💳 Transaction response: ${response.statusCode} - ${response.body}');

      if (response.statusCode != 200) {
        final errorData = jsonDecode(response.body);
        final errorMsg = errorData['error'] is Map
            ? errorData['error']['message'] ?? 'Transaction failed'
            : (errorData['error'] ?? 'Transaction failed');
        throw Exception('Transaction failed: $errorMsg');
      }

      return {
        'merchantId': merchantId,
        'responseBody': response.body,
      };
    } catch (e) {
      log('❌ Error in merchant transaction: $e');
      rethrow;
    }
  }

  // ============================================================================
  // Private Methods - Helper Functions
  // ============================================================================

  /// Resets controller state
  void _resetState() {
    bankAccounts.clear();
    bankId.value = '';
    isUserConfirmed.value = false;
    existUserDisplayMessage.value = '';
  }

  /// Prepares merchant tokens for split payment
  Future<void> _prepareMerchantTokensForSplit() async {
    tokenTreeblazzForMerchantToken.value = await _getUserForMerchantToken(
      userTreeblazz.value,
      AeropayConstants.merchantIdTreeBlazz,
    );

    tokenDispensaryPartnerForMerchantToken.value =
        await _getUserForMerchantToken(
      userTreeblazz.value,
      AeropayConstants.merchantIdDispensaryPartner,
    );

    tokenDeliveryPartnerzForMerchantToken.value =
        await _getUserForMerchantToken(
      userTreeblazz.value,
      AeropayConstants.merchantIdDeliveryPartner,
    );
  }

  /// Gets aggregator credentials for all merchants
  Future<void> _getAggregatorCredentialsAndLinkAccount() async {
    await _getAerosyncWidgetCredentials(tokenTreeblazzForMerchantToken.value);
    await _getAerosyncWidgetCredentials(
      tokenDispensaryPartnerForMerchantToken.value,
    );
    await _getAerosyncWidgetCredentials(
      tokenDeliveryPartnerzForMerchantToken.value,
    );
  }

  Future<void> unverifyUserForMfaTesting({
    required String merchantToken, // Should be the Merchant Token
    required String userId,
  }) async {
    isLoading.value = true;
    const String merchantId = '1584';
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

  /// Shows MFA verification dialog
  Future<bool?> _showMfaVerificationDialog(BuildContext context) async {
    log('🔐 Starting network user verification flow');
    return await BankAccountSelectionDialog.showConfirmUserWithMFADialog(
      context,
      userTreeblazz.value.toString(),
      '+${userController.user.value.phone.toString()}',
      userController.user.value.email,
    );
  }

  /// Handles MFA cancellation
  void _handleMfaCancellation() {
    log('⚠️ MFA dialog closed without verification');
    _showErrorSnackbar(
      'Verification Required',
      'Please verify your Aeropay identity to continue.',
      backgroundColor: Colors.orangeAccent,
    );
    isUserConfirmed.value = false;
  }

  /// Updates user's Aeropay ID in database
  Future<void> _updateUserAeropayId() async {
    if (userTreeblazz.value.isNotEmpty) {
      await userRepository.updateSingleField(
        {'aeropayUserId': userTreeblazz.value},
      );
      log('✅ Updated user Aeropay ID: ${userTreeblazz.value}');
    }
  }

  /// Handles bank account selection
  void _handleBankAccountSelection(String selectedBankAccountId) {
    log('✅ User selected bank account: $selectedBankAccountId');
    final selectedAccount = _findBankAccountById(selectedBankAccountId);

    if (selectedAccount == null) {
      log('❌ Selected bank account not found in local list');
      _showErrorSnackbar(
        'Selection Failed',
        'Unable to continue with the selected bank account. Please try again.',
      );
      isUserConfirmed.value = false;
      return;
    }

    bankId.value = selectedAccount.bankAccountId ?? selectedBankAccountId;
    userId.value = int.tryParse(selectedAccount.userId ?? '0') ?? 0;

    log('✅ Network user flow ready. bankId=${bankId.value}, userId=${userId.value}');
    isUserConfirmed.value = true;
  }

  /// Finds a bank account by ID
  BankAccountModelDetails? _findBankAccountById(String bankAccountId) {
    try {
      return bankAccounts.firstWhere(
        (account) => account.bankAccountId == bankAccountId,
      );
    } catch (_) {
      return null;
    }
  }

  /// Maps API responses to SplitTransaction models
  List<SplitTransaction> _mapResponsesToSplitTransactions(
    List<Map<String, dynamic>> responses,
  ) {
    return responses.map((responseMap) {
      final merchantId = responseMap['merchantId'] as String;
      final data = jsonDecode(responseMap['responseBody'] as String);
      return SplitTransaction(
        merchantName: data['merchantName'] ?? 'Unknown Merchant',
        merchantId: merchantId,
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
  }

  /// Saves transaction to Firestore
  /// Returns the splitTransactionId for webhook listening
  Future<String?> _saveTransactionToFirestore({
    required List<SplitTransaction> splitTxList,
    required String orderId,
    required double totalAmount,
  }) async {
    final splitTransactionId = const Uuid().v4();
    final transactionUuid = const Uuid().v4();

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
      currency: TransactionCurrency(type: 'USD', defaultValue: 'USD'),
      timestamps: TransactionTimestamps(
        createdAt: DateTime.now().toIso8601String(),
        updatedAt: DateTime.now().toIso8601String(),
      ),
      splitTransactions: splitTxList,
      paymentStatus: TransactionPaymentStatus(
        type: splitTxList.every((tx) => tx.success == true),
        paymentStatus: splitTxList.every((tx) => tx.success == true)
            ? 'completed'
            : 'failed',
      ),
    );

    log('✅ Split transaction model created');
    await FirebaseFirestore.instance
        .collection('Transactions')
        .doc()
        .set(transactionModel.toJson());

    return splitTransactionId;
  }

  /// Start listening to webhook updates for transaction and order
  void _startListeningToWebhooks(String splitTransactionId, String orderId) {
    try {
      // Listen to transaction updates by splitTransactionId
      webhookService.listenToTransactionBySplitId(
        splitTransactionId,
        onUpdate: (transaction) {
          _handleTransactionUpdate(transaction);
        },
        onError: (error) {
          log('Error listening to transaction: $error');
        },
      );

      // Listen to order updates
      webhookService.listenToOrder(
        orderId,
        onUpdate: (order) {
          _handleOrderUpdate(order);
        },
        onError: (error) {
          log('Error listening to order: $error');
        },
      );

      log('✅ Started listening to webhook updates for transaction: $splitTransactionId, order: $orderId');
    } catch (e) {
      log('❌ Error starting webhook listeners: $e');
    }
  }

  /// Handle transaction updates from webhooks
  void _handleTransactionUpdate(TransactionModel transaction) {
    final status = transaction.paymentStatus?.paymentStatus;

    log('📢 Transaction update received: $status');

    if (status == 'completed') {
      // Show success message if not already on success screen
      if (Get.currentRoute != '/OrderPlacedScreen') {
        Get.snackbar(
          'Payment Completed',
          'Your payment was successfully processed!',
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.green,
          colorText: Colors.white,
        );
      }
    } else if (status == 'failed') {
      // Show error message
      Get.snackbar(
        'Payment Failed',
        'Your payment could not be processed. Please try again.',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
      isLoading.value = false;
    } else if (status == 'refunded') {
      // Show refund message
      Get.snackbar(
        'Refund Processed',
        'Your refund has been processed successfully.',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.blue,
        colorText: Colors.white,
      );
    }
  }

  /// Handle order updates from webhooks
  void _handleOrderUpdate(OrderModel order) {
    log('📢 Order update received for order: ${order.id}');
    // Handle order status updates as needed
    // You can check order.statusHistory for latest status
    if (order.statusHistory.isNotEmpty) {
      final latestStatus = order.statusHistory.last;
      log('Latest order status: ${latestStatus.status}');
    }
  }

  /// Builds Aerosync widget
  Widget _buildAerosyncWidget(BuildContext context) {
    return AerosyncSDKPage(
      env: AeropayConstants.aerosyncEnvironment,
      token: aerosyncToken.value,
   //   debuggingEnabled: false,
      style: {
        'width':
            '${MediaQuery.of(context).size.width * AeropayConstants.widgetWidthPercentage}',
        'height':
            '${MediaQuery.of(context).size.height * AeropayConstants.widgetHeightPercentage}',
        'bgColor': AeropayConstants.widgetBackgroundColor,
      },
      theme: Theme.of(context).brightness == Brightness.dark ? 'dark' : 'light',
      deeplink: deeplink.value,
      consumerId: AeropayConstants.aerosyncEnvironment == 'sandbox'
          ? 'dfc9fc1f-7f56-4439-9688-1747f1202325'
          : consumerId.value,
      handleMFA: false,
      jobId: '',
      userId: userTreeblazz.value,
      onEvent: (eventType, data) => log('Aerosync Event: $eventType $data'),
      onSuccess: (eventType, data) async {
        log('✅ Aerosync Success: $eventType $data');
        try {
          final successData = (data is String)
              ? jsonDecode(data)
              : Map<String, dynamic>.from(data);
          final payload = successData['payload'];
          final widgetUserId = payload['user_id'];
          final widgetUserPassword = payload['user_password'];

          if (widgetUserId != null && widgetUserPassword != null) {
            await linkBankAccount(widgetUserId, widgetUserPassword);
            isUserConfirmed.value = true;
            log('✅ Account linked successfully');
          } else {
            log('⚠️ Widget credentials missing from success data');
            isLoading.value = false;
            _showErrorSnackbar(
              'Linking Failed',
              'Unable to retrieve bank account credentials.',
            );
          }
        } catch (e, stackTrace) {
          log('❌ Error processing Aerosync success: $e\n$stackTrace');
          isLoading.value = false;
          _showErrorSnackbar(
            'Linking Failed',
            'Error processing bank account link: ${e.toString()}',
          );
        }
      },
      onClose: (t, d) {
        log('🚪 Aerosync Widget Closed: $d');
        if (!isLoading.value) {
          isLoading.value = false;
        }
      },
      onLoad: (t, d) => log('📱 Aerosync Widget Loaded: $d'),
      onError: (t, d) {
        log('❌ Aerosync Widget Error: $d');
        isLoading.value = false;
        _showErrorSnackbar(
          'Widget Error',
          'An error occurred while linking your bank account.',
        );
      },
    );
  }

  /// Shows error snackbar
  void _showErrorSnackbar(
    String title,
    String message, {
    Color? backgroundColor,
  }) {
    Get.snackbar(
      title,
      message,
      backgroundColor: backgroundColor ?? Colors.redAccent,
      colorText: Colors.white,
    );
  }

  /// Maps bank account data from API response
  BankAccountModelDetails _mapBankAccountDetails(
    Map<String, dynamic> bankAccount,
  ) {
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

  /// Parses boolean value from various types
  bool? _parseBool(dynamic value) {
    if (value == null) return null;
    if (value is bool) return value;
    if (value is int) return value == 1;
    if (value is String) {
      return value.toLowerCase() == 'true' || value == '1';
    }
    return null;
  }

  /// Parses integer value from various types
  int? _parseInt(dynamic value) {
    if (value == null) return null;
    if (value is int) return value;
    if (value is String) return int.tryParse(value);
    return null;
  }

  /// Updates order in Firebase and returns order ID
  Future<String> orderUpdateFirebase() async {
    final orderController = Get.put(OrderController());
    final cartController = Get.put(CartController());
    final userController = UserController.instance;
    final orderRepo = Get.put(OrderRepository());

    // Generate unique order ID
    final orderId = generateOrderID(
      userController.user.value.id,
      cartController.cartItems.first.product.storeId,
      cartController.cartItems.first.product.id,
    );

    // Build suborders
    final subOrders = await orderController.buildSubOrdersFromCart();

    // Create order model
    final orderModel = OrderModel(
      id: orderId,
      userId: userController.user.value.id,
      subOrders: subOrders,
      placedAt: DateTime.now(),
      statusHistory: orderController.buildStatusHistory(),
    );

    // Place order on Firestore
    await orderRepo.placeOrder(orderModel).onError(
          (error, stackTrace) => throw stackTrace,
        );

    // Update stock for all products in cart
    await ProductRepositories.instance.updateProductStock(
      cartController.cartItems,
    );

    cartController.clearCart();

    return orderId;
  }
}
