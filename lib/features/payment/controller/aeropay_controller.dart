import 'dart:convert';
import 'dart:developer';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tree_blazz_01/utils/constant/enum.dart';
import 'package:uuid/uuid.dart';
import '../../../controllers/user_controller.dart';
import '../../../data/models/bank_account_details_model.dart';
import '../../../data/models/order_model.dart';
import '../../../data/models/transection_model.dart';
import '../../../data/repositories/user_repository.dart';
import 'package:http/http.dart' as http;
import '../../../utils/comman/my_text.dart';
import '../../../utils/constant/app_images.dart';
import '../../../utils/helper/random_orderId_generator.dart';
import '../../shop/cart/controller/cart_controller.dart';
import '../../shop/checkout/view/screens/order_placed_screen.dart';
import '../../shop/product/repositories/product_repositories.dart';
import '../../shop/order/repositories/order_repository.dart';
import '../../shop/order/controller/order_controller.dart';
import '../screen/widgets/payment_dialogs.dart';

class AeropayController extends GetxController {
  static AeropayController get instance => Get.find<AeropayController>();
  static const String apiKey = "8e7291d8-d637-40c6-85fa-14883892e884";
  static const String apiSecret = "dc4d22e3-9f8a-43c6-b8a9-c515aea28850";
  static const String merchantId = "1584";
  static const String apiUrl = "https://api.sandbox-pay.aero.inc/token";
  static const String aggregatorUrl =
      'https://api.sandbox-pay.aero.inc/aggregatorCredentials?aggregator=aerosync';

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
  RxList<BankAccountModelDetails> bankAccounts =
      <BankAccountModelDetails>[].obs;
  RxString bankId = ''.obs;

  void selectAccount(int index) => selectedIndex.value = index;
  Future<void> initializeAeropay(
    BankAccountModelDetails? selectedAccount,
    PaymentFlowType paymentFlowType,
  ) async {
    try {
      print("Initializing Aeropay");
      isLoading.value = true;
      status.value = "Initializing...";

      switch (paymentFlowType) {
        case PaymentFlowType.newUser:
          print("Generating merchant token");
          merchantToken.value = await _getMerchantToken();
          userId.value = await _createOrFetchUser(merchantToken.value);
          userForMerchantToken.value =
              await _getUserForMerchantToken(userId.value);
          await _getAerosyncWidgetCredentials(userForMerchantToken.value);

          break;

        case PaymentFlowType.networkUser:

          // Network user goes through MFA (/confirmUser flow)
          merchantToken.value = await _getMerchantToken();
          userId.value = await _createOrFetchUser(merchantToken.value);
         // if (bankAccounts.isNotEmpty) {
         //    final selectedBankId = await BankAccountSelectionDialog.show(
         //      Get.context!,
         //      bankAccounts,
         //    );
         //
         //    if (selectedBankId != null) {
         //      bankId.value = selectedBankId;
         //    }
         //  // } else {
         //  //   // _showErrorDialog(Get.context!, "None of connected account found");
         //  // }
         //
         //  //  userId.value = await _confirmUserWithMFA(); // simulate MFA flow
         //  userForMerchantToken.value =
         //      await _getUserForMerchantToken(userId.value);
         //  await _getAerosyncWidgetCredentials(userForMerchantToken.value);

          break;

        case PaymentFlowType.returningUser:
          print("🧩 Flow: Returning User");
          // Returning user already has a linked bank
          if (selectedAccount == null) {
            throw Exception("Returning user flow requires a selected account.");
          }
          userForMerchantToken.value =
              await _getUserForMerchantToken(selectedAccount.consumerId ?? '');
          await _getAerosyncWidgetCredentials(userForMerchantToken.value);
          break;
      }

      status.value = "Ready to connect bank account!";
    } catch (e, stackTrack) {
      print("Error initializing Aeropay: $e and stackTrack $stackTrack");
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
    try {
    var user = userController.user.value.userName;
    String email = userController.user.value.email;
    var phone = userController.user.value.phone;

    String userFirstName = user.split(" ")[0];
    String userLastName = user.split(" ").length > 1 ? user.split(" ")[1] : "";
    final response = await http.post(
      Uri.parse('https://api.sandbox-pay.aero.inc/user'),
      headers: {
        'authorizationToken': 'Bearer $token',
        'Content-Type': 'application/json',
      },
      body: json.encode({
        'first_name': '${userFirstName}',
        'last_name': '$userLastName',
        'phone_number': '$phone',
        'email': '$email',
      }),
    );
    final data = json.decode(response.body);
    log('User Created: $data');
    if (data['success'] == true) {
    userId.value = data['user']['userId'] ?? '';
    for (var bankAccount in data['user']['bankAccounts']) {
      bankAccounts.add(BankAccountModelDetails(
        bankDetailsId: bankAccount['bankAccountId'],
        consumerId: bankAccount['userId'],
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
      ));
    }
    return data['user']['userId'] ?? '';
    }else {
      Get.back();
      Get.snackbar('Error', 'Failed to create user: ${data['error'] ?? 'Unknown error'}',backgroundColor: Colors.red, colorText: Colors.white);
      throw Exception('Failed to create user: ${data['error']['message'] ?? 'Unknown error'}');
    }
  }catch (e) {
    log('Error creating user: $e');
    return '';
  }}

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
    try {
      status.value = "Linking bank account...";
      log(status.value);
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
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        log('here is linking response ${data}');
        status.value = data['success'].toString();
        if (status.value == 'true') {
          List<BankAccountModelDetails> accounts = [];
          final accountList = userController.user.value.accounts;
          print('account adding');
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
          print('account added');

          final userData = {
            'accounts': accountsJson,
          };
          await userRepository.updateSingleField(userData);
          log('updated the user data');

          initiatePayment(
              data['userBankInfo']['userId'],
              data['userBankInfo']['bankAccountId'],
              userForMerchantToken.value,
              bankDetailsUuid.v4());
        }
      } else {
        isLoading.value = false;
        status.value = "Failed to link account: ${response.body}";
      }
    } catch (e, stackTrack) {
      isLoading.value = false;
      status.value = "Failed to link account: $e";
      log("linking failed $e and $stackTrack");
    }
  }

  Future<void> initiatePayment(String userUuid, String bankAccountId,
      String userForMerchantToken, String cardId) async {
    isLoading.value = true;
    final cartController = CartController.instance;
    final response = await http.post(
      Uri.parse('https://api.sandbox-pay.aero.inc/transaction'),
      headers: {
        'Content-Type': 'application/json',
        'authorizationToken': 'Bearer $userForMerchantToken',
        'X-AP-Version': '2023-07-24',
      },
      body: json.encode({
        "amount":
        //"1",
           "${cartController.orderTotal.value}", // Replace with your test amount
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
      if (data['success'] == true) {
        var transactionUuid = const Uuid();
        // final orderId = await orderUpdateFirebase();

        //   Store the transaction in the database
        // final transactionModel = TransactionModel(
        //   itemPrice: cartController.totalCartAmount.toStringAsFixed(2),
        //   taxFee: cartController.orderTax.toStringAsFixed(2),
        //   serviceFee: cartController.serviceFee.toStringAsFixed(2),
        //   shippingFee: cartController.orderShipping.toStringAsFixed(2),
        //   discount: cartController.orderDiscount.toStringAsFixed(2),
        //   totalAmount: '54',
        //   userId: FirebaseAuth.instance.currentUser!.uid,
        //   currency: TransactionCurrency(type: "USD", defaultValue: "USD"),
        //   cardId: cardId,
        //   orderId: orderId,
        //   transactionId: transactionUuid.v4(),
        //   timestamps: TransactionTimestamps(
        //       createdAt: DateTime.now().toString(),
        //       updatedAt: DateTime.now().toString()),
        //   paymentStatus: TransactionPaymentStatus(
        //       type: data['success'] as bool,
        //       paymentStatus: data['success'] == 'true' ? 'completed' : 'failed'),
        // );
        isLoading.value = false;
        Navigator.pop(Get.context!);

        Get.snackbar("Transaction Successful", "Payment completed! Thank you",
            snackPosition: SnackPosition.BOTTOM,
            backgroundColor: Colors.greenAccent);
        //
        // await FirebaseFirestore.instance
        //     .collection("Transactions")
        //     .doc()
        //     .set(transactionModel.toJson());

        Get.to(() => const OrderPlacedScreen());
      } else {
        log('Payment failed: ${response.body}');
        Get.snackbar("Payment Failed", data['error'],
            backgroundColor: Colors.red);
        isLoading.value = false;
        Navigator.pop(Get.context!);
      }
    } else {
      // Handle error
      log('Payment failed: ${response.body}');
      Get.snackbar("Payment Failed", response.body,
          backgroundColor: Colors.red);
      isLoading.value = false;
      Navigator.pop(Get.context!);
    }
  }

  Future<String> _confirmUserWithMFA({
    required String email,
    required String otpCode,
    required String merchantToken,
  }) async {
    final url = Uri.parse('https://api.sandbox-pay.aero.inc/confirmUser');

    final response = await http.post(
      url,
      headers: {
        'Content-Type': 'application/json',
        'accept': 'application/json',
        'authorizationToken': 'Bearer $merchantToken',
        'X-API-Version': '1.1',
      },
      body: jsonEncode({
        "email": email,
        "otp": otpCode,
      }),
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      if (data['success'] == true && data['userId'] != null) {
        return data['userId'];
      } else {
        throw Exception(
            'OTP verification failed: ${data['error'] ?? 'Unknown error'}');
      }
    } else {
      throw Exception('Failed to confirm user. Status: ${response.statusCode}');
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
    await ProductRepositories.instance
        .updateProductStock(cartController.cartItems);

    cartController.clearCart();
    orders.insert(0, orderModel);
    orders.refresh();

    return orderId ?? "null";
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
