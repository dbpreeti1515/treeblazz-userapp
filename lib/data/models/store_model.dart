import 'package:cloud_firestore/cloud_firestore.dart';
import '../../utils/constant/enum.dart';
import 'address_model.dart';
import 'document_verification_model.dart';

class StoreModel {
  final String id;
  String storeName;
  String userName;
  final String email;
  List<AddressModel> address;
  final String mobile;
  String description;
  String profilePicture;
  List<String> storeImages;
  List<DocumentStatus> storeDocuments;
  double averageRating;
  final String paySwifterAccount;
  bool openOrClose;
  bool isVerified;
  bool pushNotifications;

  /// Role
  Role role;

  /// timestamps
  DateTime? createdAt;
  DateTime? updatedAt;

  /// FCM tokens (multiple devices)
  List<String> fcmTokens;

  StoreModel({
    required this.id,
    required this.storeName,
    required this.userName,
    required this.email,
    required this.mobile,
    required this.address,
    this.description = "",
    required this.profilePicture,
    required this.storeImages,
    required this.storeDocuments,
    this.paySwifterAccount = "",
    this.openOrClose = true,
    this.isVerified = false,
    this.averageRating = 5.0,
    this.pushNotifications = true,
    this.role = Role.user,
    this.createdAt,
    this.updatedAt,
    this.fcmTokens = const [],
  });

  static StoreModel empty() => StoreModel(
    id: "",
    storeName: "",
    userName: "",
    email: "",
    mobile: "",
    profilePicture: "",
    address: [],
    storeImages: [],
    storeDocuments: [],
    role: Role.user,
    fcmTokens: [],
  );

  factory StoreModel.fromFirestore(DocumentSnapshot doc) {
    final rawData = doc.data();

    if (rawData == null) {
      return StoreModel.empty();
    }

    final data = rawData as Map<String, dynamic>;

    Timestamp? createdTimestamp = data['createdAt'];
    Timestamp? updatedTimestamp = data['updatedAt'];

    return StoreModel(
      id: doc.id,
      storeName: data['storeName'] ?? '',
      userName: data['userName'] ?? '',
      email: data['email'] ?? '',
      mobile: data['mobile'] ?? '',
      address: (data['address'] as List<dynamic>? ?? [])
          .map((item) => AddressModel.fromJson(item))
          .toList(),
      description: data['description'] ?? '',
      profilePicture: data['profilePicture'] ?? '',
      storeImages: List<String>.from(data['storeImages'] ?? []),
      storeDocuments: (data['storeDocuments'] as List<dynamic>? ?? [])
          .map((item) => DocumentStatus.fromJson(item))
          .toList(),
      paySwifterAccount: data['paySwifterAccount'] ?? '',
      openOrClose: data['openOrClose'] ?? true,
      isVerified: data['isVerified'] ?? false,
      averageRating: (data['averageRating'] ?? 5.0).toDouble(),
      pushNotifications: data['pushNotifications'] ?? true,
      role: RoleExtension.fromString(data['role'] ?? 'user'),
      createdAt: createdTimestamp?.toDate(),
      updatedAt: updatedTimestamp?.toDate(),
      fcmTokens: List<String>.from(data['fcmTokens'] ?? []),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'storeName': storeName,
      'userName': userName,
      'email': email,
      'mobile': mobile,
      'address': address.map((a) => a.toJson()).toList(),
      'description': description,
      'profilePicture': profilePicture,
      'storeImages': storeImages,
      'storeDocuments': storeDocuments.map((d) => d.toJson()).toList(),
      'paySwifterAccount': paySwifterAccount,
      'openOrClose': openOrClose,
      'isVerified': isVerified,
      'averageRating': averageRating,
      'pushNotifications': pushNotifications,
      'role': role.name,
      'createdAt': createdAt,
      'updatedAt': updatedAt,
      'fcmTokens': fcmTokens,
    };
  }

  factory StoreModel.fromJson(Map<String, dynamic> data) {
    return StoreModel(
      id: data['id'] ?? '',
      storeName: data['storeName'] ?? '',
      userName: data['userName'] ?? '',
      email: data['email'] ?? '',
      mobile: data['mobile'] ?? '',
      address: (data['address'] as List<dynamic>? ?? [])
          .map((item) => AddressModel.fromJson(item))
          .toList(),
      description: data['description'] ?? '',
      profilePicture: data['profilePicture'] ?? '',
      storeImages: List<String>.from(data['storeImages'] ?? []),
      storeDocuments: (data['storeDocuments'] as List<dynamic>? ?? [])
          .map((item) => DocumentStatus.fromJson(item))
          .toList(),
      paySwifterAccount: data['paySwifterAccount'] ?? '',
      openOrClose: data['openOrClose'] ?? true,
      isVerified: data['isVerified'] ?? false,
      averageRating: (data['averageRating'] ?? 5.0).toDouble(),
      pushNotifications: data['pushNotifications'] ?? true,
      role: RoleExtension.fromString(data['role'] ?? 'user'),
      createdAt: data['createdAt'] != null
          ? (data['createdAt'] as Timestamp).toDate()
          : null,
      updatedAt: data['updatedAt'] != null
          ? (data['updatedAt'] as Timestamp).toDate()
          : null,
      fcmTokens: List<String>.from(data['fcmTokens'] ?? []),
    );
  }

  @override
  String toString() {
    return 'StoreModel('
        'id: $id, '
        'storeName: $storeName, '
        'userName: $userName, '
        'email: $email, '
        'mobile: $mobile, '
        'address: ${address.map((a) => a.toString()).join(', ')}, '
        'description: $description, '
        'profilePicture: $profilePicture, '
        'storeImages: ${storeImages.join(', ')}, '
        'storeDocuments: ${storeDocuments.map((d) => d.toString()).join(', ')}, '
        'averageRating: $averageRating, '
        'paySwifterAccount: $paySwifterAccount, '
        'openOrClose: ${openOrClose ? 'Open' : 'Close'}, '
        'isVerified: $isVerified, '
        'pushNotifications: $pushNotifications, '
        'role: $role, '
        'createdAt: $createdAt, '
        'updatedAt: $updatedAt, '
        'fcmTokens: $fcmTokens'
        ')';
  }
}