class BankAccountModelDetails {
  String? appUserId;
  String? aerosyncUserId;
  String? consumerId;
  String? userForMerchantToken;
  String? bankAccountId;
  bool? linked;
  String? lastTransactionId;

  BankAccountModelDetails({
    this.appUserId,
    this.aerosyncUserId,
    this.consumerId,
    this.userForMerchantToken,
    this.bankAccountId,
    this.linked,
    this.lastTransactionId,
  });

  factory BankAccountModelDetails.fromJson(Map<String, dynamic> json) {
    return BankAccountModelDetails(
      appUserId: json['app_user_id'],
      aerosyncUserId: json['aerosync_user_id'],
      consumerId: json['consumer_id'],
      userForMerchantToken: json['user_for_merchant_token'],
      bankAccountId: json['bank_account_id'],
      linked: json['linked'],
      lastTransactionId: json['last_transaction_id'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'app_user_id': appUserId,
      'aerosync_user_id': aerosyncUserId,
      'consumer_id': consumerId,
      'user_for_merchant_token': userForMerchantToken,
      'bank_account_id': bankAccountId,
      'linked': linked,
      'last_transaction_id': lastTransactionId,
    };
  }
}