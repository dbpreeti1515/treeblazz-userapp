import 'dart:convert';
import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;

import '../../../data/models/bank_account_details_model.dart';
import '../screen/widgets/payment_dialogs.dart';

class AeropayPaymentController extends GetxController {
  static const String baseUrl = "https://api.sandbox-pay.aero.inc";
  static const String apiUrl = "https://api.sandbox-pay.aero.inc/token";
  static const String apiKey = "8e7291d8-d637-40c6-85fa-14883892e884";
  static const String apiSecret = "dc4d22e3-9f8a-43c6-b8a9-c515aea28850";
  final String merchantIdTreeBlazz = '1584';
  final String merchantIdDispensaryPartner = '2004';
  final String merchantIdDeliveryPartner = '2005';
  var isLoading = false.obs;
  RxList<BankAccountModelDetails> bankAccounts =
      <BankAccountModelDetails>[].obs;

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
  RxInt userId = 0.obs;
  RxString bankId = ''.obs;
  RxBool isUserConfirmed = false.obs;

  // (production) https://api.aeropay.com
  // Future<String> _getMerchantToken(String merchantId) async {
  //   final url = Uri.parse(apiUrl);
  //   final response = await http.post(
  //     url,
  //     headers: {"Content-Type": "application/json"},
  //     body: jsonEncode({
  //       'api_key': apiKey,
  //       'api_secret': apiSecret,
  //       'scope': 'merchant',
  //       'id': merchantId,
  //     }),
  //   );

  //   if (response.statusCode == 200) {
  //     final data = jsonDecode(response.body);
  //     log("✅ Merchant Token Generated: $data and merchantId: $merchantId");
  //     return data["token"];
  //   } else {
  //     print("❌ Failed to generate token: ${response.body}");
  //     throw Exception("Failed to generate merchant token");
  //   }
  // }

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

  Future<void> _loadUserBankAccountsFromNetwork(String userUuid) async {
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

  Future<void> _prepareMerchantTokensForSplit(String userIdStore) async {
    tokenDispensaryPartnerForMerchantToken.value =
        await _getUserForMerchantToken(
            userIdStore, merchantIdDispensaryPartner);

    tokenDeliveryPartnerzForMerchantToken.value =
        await _getUserForMerchantToken(userIdStore, merchantIdDeliveryPartner);
  }

  Future<void> returnUser(String userIdStore, BuildContext context) async {
    final dialogContext = context;
    try {
      // Get userForMerchant token first after MFA confirmation
      tokenTreeblazzForMerchantToken.value =
          await _getUserForMerchantToken(userIdStore, merchantIdTreeBlazz);

      log('✅ Token obtained, loading Aeropay bank accounts...');
      await _loadUserBankAccountsFromNetwork(userIdStore);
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
      Get.snackbar(
        "No Accounts Found",
        "We could not find any linked bank accounts for your Aeropay profile.",
        backgroundColor: Colors.redAccent,
      );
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

    try {
      log('🔄 Preparing user-for-merchant tokens for split payments');
      await _prepareMerchantTokensForSplit(userIdStore);
    } catch (e) {
      log('❌ Failed to prepare merchant tokens: $e');
      Get.snackbar(
        "Setup Incomplete",
        "Could not prepare payment tokens. Please try again.",
        backgroundColor: Colors.redAccent,
      );
      isUserConfirmed.value = false;
      return;
    }

    log('✅ Network user flow ready. bankId=${bankId.value}, userId=${userId.value}');
    isUserConfirmed.value = true;
  }
}
