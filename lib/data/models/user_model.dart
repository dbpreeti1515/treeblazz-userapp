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

import '../../utils/constant/enum.dart';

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

  /// ✅ Aeropay user identifier
  String aeropayUserId;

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
    this.aeropayUserId = '', // ✅ default
  });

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
        aeropayUserId: '',
      );

  factory UserModel.fromFirestore(DocumentSnapshot doc) {
    final rawData = doc.data();
    if (rawData == null) {
      return UserModel.empty();
    }

    final data = rawData as Map<String, dynamic>;

    return UserModel(
      id: doc.id,
      userName: data['userName'] ?? '',
      email: data['email'] ?? '',
      phone: data['phone'],
      profilePicture: data['profilePicture'] ?? '',
      address: (data['address'] as List<dynamic>? ?? [])
          .map((e) => AddressModel.fromJson(e))
          .toList(),
      userDocuments: (data['userDocuments'] as List<dynamic>? ?? [])
          .map((e) => DocumentStatus.fromJson(e))
          .toList(),
      cart: data['cart'] != null
          ? CartModel.fromJson(data['cart'])
          : CartModel.empty(),
      ordersId: (data['ordersId'] as List<dynamic>? ?? [])
          .map((e) => e.toString())
          .toList(),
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
      aeropayUserId: data['aeropayUserId'] ?? '', // ✅
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'userName': userName,
      'email': email,
      'phone': phone,
      'profilePicture': profilePicture,
      'address': address.map((e) => e.toJson()).toList(),
      'userDocuments': userDocuments.map((e) => e.toJson()).toList(),
      'cart': cart.toJson(),
      'ordersId': ordersId,
      'isEmailVerified': isEmailVerified,
      'isPhoneVerified': isPhoneVerified,
      'isBlocked': isBlocked,
      'createdAt': createdAt,
      'updatedAt': updatedAt,
      'role': role.name,
      'aeropayUserId': aeropayUserId, // ✅
    };
  }

  factory UserModel.fromJson(Map<String, dynamic> data) {
    return UserModel(
      id: data['id'] ?? '',
      userName: data['userName'] ?? '',
      email: data['email'] ?? '',
      phone: data['phone'],
      profilePicture: data['profilePicture'] ?? '',
      address: (data['address'] as List<dynamic>? ?? [])
          .map((e) => AddressModel.fromJson(e))
          .toList(),
      userDocuments: (data['userDocuments'] as List<dynamic>? ?? [])
          .map((e) => DocumentStatus.fromJson(e))
          .toList(),
      cart: CartModel.fromJson(data['cart']),
      ordersId: (data['ordersId'] as List<dynamic>? ?? [])
          .map((e) => e.toString())
          .toList(),
      isEmailVerified: data['isEmailVerified'] ?? false,
      isPhoneVerified: data['isPhoneVerified'] ?? false,
      isBlocked: data['isBlocked'] ?? false,
      createdAt: (data['createdAt'] as Timestamp).toDate(),
      updatedAt: (data['updatedAt'] as Timestamp).toDate(),
      role: RoleExtension.fromString(data['role'] ?? 'user'),
      aeropayUserId: data['aeropayUserId'] ?? '', // ✅
    );
  }

  @override
  String toString() {
    return 'UserModel{id: $id, userName: $userName, email: $email, phone: $phone, '
        'profilePicture: $profilePicture, address: $address, '
        'userDocuments: $userDocuments, cart: $cart, ordersId: $ordersId, '
        'isEmailVerified: $isEmailVerified, isPhoneVerified: $isPhoneVerified, '
        'isBlocked: $isBlocked, createdAt: $createdAt, updatedAt: $updatedAt, '
        'role: $role, aeropayUserId: $aeropayUserId}';
  }
}
