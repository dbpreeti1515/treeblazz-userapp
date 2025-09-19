import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:tree_blazz_01/data/models/address_model.dart';
import 'package:tree_blazz_01/data/models/cart_model.dart';
import 'package:tree_blazz_01/data/models/document_verification_model.dart';

// class UserModel {
//   final String id;
//   String userName;
//   final String email;
//   final String? phone;
//   String profilePicture;
//   List<AddressModel> address;
//   List<DocumentStatus> userDocuments;
//   CartModel cart;
//   List<String> ordersId;
//   bool isEmailVerified;
//   bool isPhoneVerified;
//   bool isBlocked;
//   final DateTime createdAt;
//   DateTime updatedAt;
//
//   UserModel({
//     required this.id,
//     required this.userName,
//     required this.email,
//     this.phone,
//     required this.profilePicture,
//     required this.address,
//     required this.userDocuments,
//     required this.cart,
//     this.ordersId = const [],
//     this.isEmailVerified = false,
//     this.isPhoneVerified = false,
//     this.isBlocked = false,
//     required this.createdAt,
//     required this.updatedAt,
//   });
//
//   // Static function to split full name into first and last name.
//   static List<String> nameParts(fullName) => fullName.split(' ');
//
//   // static function to create an empty user model
//   static UserModel empty() => UserModel(
//         id: '',
//         userName: '',
//         email: '',
//         phone: '',
//         profilePicture: '',
//         address: [],
//         userDocuments: [],
//         cart: CartModel.empty(),
//         ordersId: [],
//         isEmailVerified: false,
//         isPhoneVerified: false,
//         isBlocked: false,
//         createdAt: DateTime.now(),
//         updatedAt: DateTime.now(),
//       );
//
//   //
//   factory UserModel.fromFirestore(DocumentSnapshot doc) {
//     Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
//     return UserModel(
//       id: doc.id,
//       userName: data['userName'] ?? '',
//       email: data['email'] ?? '',
//       phone: data['phone'] ?? '',
//       profilePicture: data['profilePicture'] ?? '',
//       address: (data['address'] as List)
//           .map((item) => AddressModel.fromJson(item))
//           .toList(),
//       userDocuments: (data['userDocuments'] as List)
//           .map((item) => DocumentStatus.fromJson(item))
//           .toList(),
//       cart: CartModel.fromJson(data['cart']),
//       ordersId:
//           (data['ordersId'] as List).map((item) => item.toString()).toList(),
//       isEmailVerified: data['isEmailVerified'] ?? false,
//       isPhoneVerified: data['isPhoneVerified'] ?? false,
//       isBlocked: data['isBlocked'] ?? false,
//       createdAt: (data['createdAt'] as Timestamp).toDate(),
//       updatedAt: (data['updatedAt'] as Timestamp).toDate(),
//     );
//   }
//
//   // toJson
//   Map<String, dynamic> toJson() {
//     return {
//       'userName': userName,
//       'email': email,
//       'phone': phone,
//       'profilePicture': profilePicture,
//       'address': address.map((item) => item.toJson()).toList(),
//       'userDocuments': userDocuments.map((item) => item.toJson()).toList(),
//       'cart': cart.toJson(),
//       'ordersId': ordersId,
//       'isEmailVerified': isEmailVerified,
//       'isPhoneVerified': isPhoneVerified,
//       'isBlocked': isBlocked,
//       'createdAt': createdAt,
//       'updatedAt': updatedAt,
//     };
//   }
//
//   // fromJson
//   factory UserModel.fromJson(Map<String, dynamic> data) {
//     return UserModel(
//       id: data['id'] ?? '',
//       userName: data['userName'] ?? '',
//       email: data['email'] ?? '',
//       phone: data['phone'] ?? '',
//       profilePicture: data['profilePicture'] ?? '',
//       address: (data['address'] as List)
//           .map((item) => AddressModel.fromJson(item))
//           .toList(),
//       userDocuments: (data['userDocuments'] as List)
//           .map((item) => DocumentStatus.fromJson(item))
//           .toList(),
//       cart: CartModel.fromJson(data['cart']),
//       ordersId:
//           (data['ordersId'] as List).map((item) => item.toString()).toList(),
//       isEmailVerified: data['isEmailVerified'] ?? false,
//       isPhoneVerified: data['isPhoneVerified'] ?? false,
//       isBlocked: data['isBlocked'] ?? false,
//       createdAt: (data['createdAt'] as Timestamp).toDate(),
//       updatedAt: (data['updatedAt'] as Timestamp).toDate(),
//     );
//   }
//
//   // toString
//   @override
//   String toString() {
//     return 'UserModel{id: $id, userName: $userName, email: $email, phone: $phone, profilePicture: $profilePicture, address: $address, userDocuments: $userDocuments, cart: $cart, ordersId: $ordersId, isEmailVerified: $isEmailVerified, isPhoneVerified: $isPhoneVerified, isBlocked: $isBlocked, createdAt: $createdAt, updatedAt: $updatedAt}';
//   }
// }
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:tree_blazz_01/data/models/address_model.dart';
import 'package:tree_blazz_01/data/models/cart_model.dart';
import 'package:tree_blazz_01/data/models/document_verification_model.dart';

import '../../utils/constant/enum.dart';
import 'bank_account_details_model.dart';

class UserModel {
  final String id;
  String userName;
  final String email;
  final String? phone;
  String profilePicture;
  List<AddressModel> address;
  List<DocumentStatus> userDocuments;
  CartModel cart;
  List<String> ordersId;
  bool isEmailVerified;
  bool isPhoneVerified;
  bool isBlocked;
  final DateTime createdAt;
  DateTime updatedAt;
  Role role;
  List<BankAccountModelDetails> accounts; // ✅ Added field

  UserModel({
    required this.id,
    required this.userName,
    required this.email,
    this.phone,
    required this.profilePicture,
    required this.address,
    required this.userDocuments,
    required this.cart,
    this.ordersId = const [],
    this.isEmailVerified = false,
    this.isPhoneVerified = false,
    this.isBlocked = false,
    required this.createdAt,
    required this.updatedAt,
    this.role = Role.user,
    this.accounts = const [], // ✅ Default empty list
  });

  static List<String> nameParts(fullName) => fullName.split(' ');

  static UserModel empty() => UserModel(
    id: '',
    userName: '',
    email: '',
    phone: '',
    profilePicture: '',
    address: [],
    userDocuments: [],
    cart: CartModel.empty(),
    ordersId: [],
    isEmailVerified: false,
    isPhoneVerified: false,
    isBlocked: false,
    createdAt: DateTime.now(),
    updatedAt: DateTime.now(),
    role: Role.user,
    accounts: [], // ✅ Empty accounts
  );

  factory UserModel.fromFirestore(DocumentSnapshot doc) {
    final rawData = doc.data();
    if (rawData == null) {
      return UserModel.empty();
    }

    Map<String, dynamic> data = rawData as Map<String, dynamic>;
    final addressList = (data['address'] as List<dynamic>?) ?? [];
    final userDocumentsList = (data['userDocuments'] as List<dynamic>?) ?? [];
    final ordersIdList = (data['ordersId'] as List<dynamic>?) ?? [];
    final accountsList = (data['accounts'] as List<dynamic>?) ?? [];

    return UserModel(
      id: doc.id,
      userName: data['userName'] ?? '',
      email: data['email'] ?? '',
      phone: data['phone'] ?? '',
      profilePicture: data['profilePicture'] ?? '',
      address: addressList.map((item) => AddressModel.fromJson(item)).toList(),
      userDocuments:
      userDocumentsList.map((item) => DocumentStatus.fromJson(item)).toList(),
      cart: data['cart'] != null
          ? CartModel.fromJson(data['cart'])
          : CartModel.empty(),
      ordersId: ordersIdList.map((item) => item.toString()).toList(),
      isEmailVerified: data['isEmailVerified'] ?? false,
      isPhoneVerified: data['isPhoneVerified'] ?? false,
      isBlocked: data['isBlocked'] ?? false,
      createdAt: data['createdAt'] != null
          ? (data['createdAt'] as Timestamp).toDate()
          : DateTime.now(),
      updatedAt: data['updatedAt'] != null
          ? (data['updatedAt'] as Timestamp).toDate()
          : DateTime.now(),
      role: RoleExtension.fromString(data['role'] ?? 'user'),
      accounts:
      accountsList.map((item) => BankAccountModelDetails.fromJson(item)).toList(), // ✅
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'userName': userName,
      'email': email,
      'phone': phone,
      'profilePicture': profilePicture,
      'address': address.map((item) => item.toJson()).toList(),
      'userDocuments': userDocuments.map((item) => item.toJson()).toList(),
      'cart': cart.toJson(),
      'ordersId': ordersId,
      'isEmailVerified': isEmailVerified,
      'isPhoneVerified': isPhoneVerified,
      'isBlocked': isBlocked,
      'createdAt': createdAt,
      'updatedAt': updatedAt,
      'role': role.name,
      'accounts': accounts.map((item) => item.toJson()).toList(), // ✅
    };
  }

  factory UserModel.fromJson(Map<String, dynamic> data) {
    final addressList = (data['address'] as List<dynamic>?) ?? [];
    final userDocumentsList = (data['userDocuments'] as List<dynamic>?) ?? [];
    final ordersIdList = (data['ordersId'] as List<dynamic>?) ?? [];
    final accountsList = (data['accounts'] as List<dynamic>?) ?? [];

    return UserModel(
      id: data['id'] ?? '',
      userName: data['userName'] ?? '',
      email: data['email'] ?? '',
      phone: data['phone'] ?? '',
      profilePicture: data['profilePicture'] ?? '',
      address: addressList.map((item) => AddressModel.fromJson(item)).toList(),
      userDocuments:
      userDocumentsList.map((item) => DocumentStatus.fromJson(item)).toList(),
      cart: CartModel.fromJson(data['cart']),
      ordersId: ordersIdList.map((item) => item.toString()).toList(),
      isEmailVerified: data['isEmailVerified'] ?? false,
      isPhoneVerified: data['isPhoneVerified'] ?? false,
      isBlocked: data['isBlocked'] ?? false,
      createdAt: (data['createdAt'] as Timestamp).toDate(),
      updatedAt: (data['updatedAt'] as Timestamp).toDate(),
      role: RoleExtension.fromString(data['role'] ?? 'user'),
      accounts:
      accountsList.map((item) => BankAccountModelDetails.fromJson(item)).toList(), // ✅
    );
  }

  @override
  String toString() {
    return 'UserModel{id: $id, userName: $userName, email: $email, phone: $phone, '
        'profilePicture: $profilePicture, address: $address, userDocuments: $userDocuments, '
        'cart: $cart, ordersId: $ordersId, isEmailVerified: $isEmailVerified, '
        'isPhoneVerified: $isPhoneVerified, isBlocked: $isBlocked, '
        'createdAt: $createdAt, updatedAt: $updatedAt, role: $role, '
        'accounts: $accounts}';
  }
}