class BankAccountModelDetails {
  String? appUserId;
  String? bankDetailsId;
  String? consumerId;
  String? userForMerchantToken;
  String? bankAccountId;
  bool? linked;
  String? lastTransactionId;

  String? bankName;
  String? accountLast4;
  String? name;
  String? externalBankAccountId;
  bool? isSelected;
  String? accountType;
  String? status;
  int? createdDate;

  BankAccountModelDetails({
    this.appUserId,
    this.bankDetailsId,
    this.consumerId,
    this.userForMerchantToken,
    this.bankAccountId,
    this.linked,
    this.lastTransactionId,
    this.bankName,
    this.accountLast4,
    this.name,
    this.externalBankAccountId,
    this.isSelected,
    this.accountType,
    this.status,
    this.createdDate,
  });

  factory BankAccountModelDetails.fromJson(Map<String, dynamic> json) {
    return BankAccountModelDetails(
      appUserId: json['app_user_id'],
      bankDetailsId: json['aerosync_user_id'],
      consumerId: json['consumer_id'],
      userForMerchantToken: json['user_for_merchant_token'],
      bankAccountId: json['bank_account_id'],
      linked: _parseBool(json['linked']),
      lastTransactionId: json['last_transaction_id'],
      bankName: json['bank_name'],
      accountLast4: json['account_last4']?.toString(),
      name: json['name'],
      externalBankAccountId: json['external_bank_account_id'],
      isSelected: _parseBool(json['is_selected']),
      accountType: json['account_type'],
      status: json['status'],
      createdDate: _parseInt(json['created_date']),
    );
  }


  Map<String, dynamic> toJson() {
    return {
      'app_user_id': appUserId,
      'aerosync_user_id': bankDetailsId,
      'consumer_id': consumerId,
      'user_for_merchant_token': userForMerchantToken,
      'bank_account_id': bankAccountId,
      'linked': linked,
      'last_transaction_id': lastTransactionId,
      'bank_name': bankName,
      'account_last4': accountLast4,
      'name': name,
      'external_bank_account_id': externalBankAccountId,
      'is_selected': isSelected == true ? 1 : 0,
      'account_type': accountType,
      'status': status,
      'created_date': createdDate,
    };
  }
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
