import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:tree_blazz_01/data/models/address_model.dart';
import 'package:tree_blazz_01/data/models/cart_model.dart';
import 'package:tree_blazz_01/data/models/document_verification_model.dart';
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
  String aeropayUserId;
  List<String> fcmTokens;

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
    this.aeropayUserId = '',
    this.fcmTokens = const [],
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
    createdAt: DateTime.now(),
    updatedAt: DateTime.now(),
    role: Role.user,
    aeropayUserId: '',
    fcmTokens: [],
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
      aeropayUserId: data['aeropayUserId'] ?? '',
      fcmTokens: List<String>.from(data['fcmTokens'] ?? []),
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
      'aeropayUserId': aeropayUserId,
      'fcmTokens': fcmTokens,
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
      aeropayUserId: data['aeropayUserId'] ?? '',
      fcmTokens: List<String>.from(data['fcmTokens'] ?? []),
    );
  }
}