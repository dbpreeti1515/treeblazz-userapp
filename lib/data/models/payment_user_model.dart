class PaymentUserModel {
  bool? success;
  Null? error;
  PaymentUser? user;

  PaymentUserModel({this.success, this.error, this.user});

  PaymentUserModel.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    error = json['error'];
    user = json['user'] != null ? PaymentUser.fromJson(json['user']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['success'] = success;
    data['error'] = error;
    if (user != null) {
      data['user'] = user!.toJson();
    }
    return data;
  }
}

class PaymentUser {
  String? userId;
  String? firstName;
  String? lastName;
  String? type;
  String? email;
  String? phone;
  List<BankAccounts>? bankAccounts;
  String? createdDate;

  PaymentUser(
      {this.userId,
      this.firstName,
      this.lastName,
      this.type,
      this.email,
      this.phone,
      this.bankAccounts,
      this.createdDate});

  PaymentUser.fromJson(Map<String, dynamic> json) {
    userId = json['userId'];
    firstName = json['firstName'];
    lastName = json['lastName'];
    type = json['type'];
    email = json['email'];
    phone = json['phone'];
    if (json['bankAccounts'] != null) {
      bankAccounts = <BankAccounts>[];
      json['bankAccounts'].forEach((v) {
        bankAccounts!.add(BankAccounts.fromJson(v));
      });
    }
    createdDate = json['createdDate'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['userId'] = userId;
    data['firstName'] = firstName;
    data['lastName'] = lastName;
    data['type'] = type;
    data['email'] = email;
    data['phone'] = phone;
    if (bankAccounts != null) {
      data['bankAccounts'] = bankAccounts!.map((v) => v.toJson()).toList();
    }
    data['createdDate'] = createdDate;
    return data;
  }

  // Empty User
  static PaymentUser emptyUser() {
    return PaymentUser(
      userId: '',
      firstName: '',
      lastName: '',
      type: '',
      email: '',
      phone: '',
      bankAccounts: <BankAccounts>[],
      createdDate: '',
    );
  }
}

class BankAccounts {
  String? bankAccountId;
  String? userId;
  String? bankName;
  String? accountLast4;
  String? name;
  String? externalBankAccountId;
  String? plaidToken;
  String? isSelected;
  String? accountType;
  String? status;
  String? createdDate;

  BankAccounts(
      {this.bankAccountId,
      this.userId,
      this.bankName,
      this.accountLast4,
      this.name,
      this.externalBankAccountId,
      this.plaidToken,
      this.isSelected,
      this.accountType,
      this.status,
      this.createdDate});

  BankAccounts.fromJson(Map<String, dynamic> json) {
    bankAccountId = json['bankAccountId'];
    userId = json['userId'];
    bankName = json['bankName'];
    accountLast4 = json['accountLast4'];
    name = json['name'];
    externalBankAccountId = json['externalBankAccountId'];
    plaidToken = json['plaidToken'];
    isSelected = json['isSelected'];
    accountType = json['accountType'];
    status = json['status'];
    createdDate = json['createdDate'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['bankAccountId'] = bankAccountId;
    data['userId'] = userId;
    data['bankName'] = bankName;
    data['accountLast4'] = accountLast4;
    data['name'] = name;
    data['externalBankAccountId'] = externalBankAccountId;
    data['plaidToken'] = plaidToken;
    data['isSelected'] = isSelected;
    data['accountType'] = accountType;
    data['status'] = status;
    data['createdDate'] = createdDate;
    return data;
  }
}
