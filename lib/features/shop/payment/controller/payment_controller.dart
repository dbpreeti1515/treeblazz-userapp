import 'package:get/get.dart';
import 'package:tree_blazz_01/data/models/payment_user_model.dart';

class PaymentController extends GetxController {
  static PaymentController get instance => Get.find();

  // Variables
  final Rx<String> _merchantToken = ''.obs;
  final Rx<String> _userForMerchantToken = ''.obs;
  final _paymentUser = PaymentUser.emptyUser().obs;
  final _aggregatorUrl = ''.obs;
  final _aggregatorToken = ''.obs;
  final _aggregatorUserId = ''.obs;
  final _aggregatorUserPassword = ''.obs;
  final _bankAccountId = ''.obs;
  // Getters

  // Functions

  //* --------------[ Merchant Token ]--------------

  // --
  void generateMerchantToken() {}

  // --
  void generateUserForMerchantToken() {}

  //* ----------------[ Create a User ]----------------
  // --[Post/Token UserForMerchantToken]---[Post/user]

  // --
  void createUser() {}

  // --
  void confrimUserIdentity() {}

  // --
  void fetchUser() {}

  //* ----------------[ Link Bank Account ]----------------
  // --[Post/Token UserForMerchantToken]---[Get/aggregatorCredentials]---[Launch Aggregator Widget]---[Post/linkBankAccountFromAggregator]

  // --
  void getAggregatorCredentials() {}

  // --
  void linkBankAccountFromAggregator() {}

  //* ----------------[ Payment ]----------------
  // --[Post/Token UserForMerchantToken]---[Get/User]---[Post/transaction]

  // --
  void createTransaction() {}
}
