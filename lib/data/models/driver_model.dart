import 'package:cloud_firestore/cloud_firestore.dart';
import '../../utils/constant/enum.dart';
import 'address_model.dart';
import 'driver_delivery_history_model.dart';
import 'vechicle_info_model.dart';

class DriverModel {
  final String? driverId;
  final String? userName;
  String? name;
  final String? email;
  String? phoneNumber;
  String? profilePicture;
  final AddressModel? address;
  final double? latitude;
  final double? longitude;
  final List<VehicleInfoModel>? vehicleInfoModel;
  final List<DriverDeliveryHistory>? deliveryHistory;
  final double? averageRating;
  final bool? assignedOrders;
  final bool? status;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final String? companyId;
  String? document;
  final Role? role;
  final List<String>? fcmTokens;

  DriverModel({
    this.driverId,
    this.userName,
    this.name,
    this.email,
    this.phoneNumber,
    this.profilePicture,
    this.address,
    this.latitude,
    this.longitude,
    this.vehicleInfoModel,
    this.deliveryHistory,
    this.averageRating,
    this.assignedOrders,
    this.status,
    this.createdAt,
    this.updatedAt,
    this.companyId,
    this.document,
    this.role,
    this.fcmTokens,
  });

  DriverModel copyWith({
    String? driverId,
    String? userName,
    String? name,
    String? email,
    String? phoneNumber,
    String? profilePicture,
    AddressModel? address,
    double? latitude,
    double? longitude,
    List<VehicleInfoModel>? vehicleInfoModel,
    List<DriverDeliveryHistory>? deliveryHistory,
    double? averageRating,
    bool? assignedOrders,
    bool? status,
    DateTime? createdAt,
    DateTime? updatedAt,
    String? companyId,
    String? document,
    Role? role,
    List<String>? fcmTokens,
  }) {
    return DriverModel(
      driverId: driverId ?? this.driverId,
      userName: userName ?? this.userName,
      name: name ?? this.name,
      email: email ?? this.email,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      profilePicture: profilePicture ?? this.profilePicture,
      address: address ?? this.address,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      vehicleInfoModel: vehicleInfoModel ?? this.vehicleInfoModel,
      deliveryHistory: deliveryHistory ?? this.deliveryHistory,
      averageRating: averageRating ?? this.averageRating,
      assignedOrders: assignedOrders ?? this.assignedOrders,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      companyId: companyId ?? this.companyId,
      document: document ?? this.document,
      role: role ?? this.role,
      fcmTokens: fcmTokens ?? this.fcmTokens,
    );
  }

  factory DriverModel.fromJson(Map<String, dynamic> json) {
    return DriverModel(
      driverId: json['driverId'],
      userName: json['userName'],
      name: json['name'],
      email: json['email'],
      phoneNumber: json['phoneNumber'],
      profilePicture: json['profilePicture'],
      address: json['address'] != null
          ? AddressModel.fromJson(json['address'])
          : null,
      latitude:
      json['latitude'] != null ? (json['latitude'] as num).toDouble() : null,
      longitude: json['longitude'] != null
          ? (json['longitude'] as num).toDouble()
          : null,
      vehicleInfoModel: (json['vehicleInfoModel'] as List<dynamic>? ?? [])
          .map((e) => VehicleInfoModel.fromJson(e))
          .toList(),
      deliveryHistory: (json['deliveryHistory'] as List<dynamic>? ?? [])
          .map((e) => DriverDeliveryHistory.fromJson(e))
          .toList(),
      averageRating: json['averageRating'] != null
          ? (json['averageRating'] as num).toDouble()
          : null,
      assignedOrders: json['assignedOrders'],
      status: json['status'],
      createdAt: json['createdAt'] != null
          ? (json['createdAt'] is Timestamp
          ? (json['createdAt'] as Timestamp).toDate()
          : DateTime.tryParse(json['createdAt'].toString()))
          : null,
      updatedAt: json['updatedAt'] != null
          ? (json['updatedAt'] is Timestamp
          ? (json['updatedAt'] as Timestamp).toDate()
          : DateTime.tryParse(json['updatedAt'].toString()))
          : null,
      companyId: json['companyId'],
      document: json['document'],
      role: json['role'] != null
          ? Role.values.firstWhere(
              (e) => e.toString() == 'Role.${json['role']}')
          : null,
      fcmTokens: List<String>.from(json['fcmTokens'] ?? []),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'driverId': driverId,
      'userName': userName,
      'name': name,
      'email': email,
      'phoneNumber': phoneNumber,
      'profilePicture': profilePicture,
      'address': address?.toJson(),
      'latitude': latitude,
      'longitude': longitude,
      'vehicleInfoModel': vehicleInfoModel?.map((e) => e.toJson()).toList(),
      'deliveryHistory': deliveryHistory?.map((e) => e.toJson()).toList(),
      'averageRating': averageRating,
      'assignedOrders': assignedOrders,
      'status': status,
      'createdAt': createdAt != null ? Timestamp.fromDate(createdAt!) : null,
      'updatedAt': updatedAt != null ? Timestamp.fromDate(updatedAt!) : null,
      'companyId': companyId,
      'document': document,
      'role': role?.name,
      'fcmTokens': fcmTokens,
    };
  }

  static DriverModel empty() {
    return DriverModel(
      driverId: '',
      userName: '',
      name: '',
      email: '',
      phoneNumber: '',
      profilePicture: '',
      address: AddressModel.empty(),
      latitude: 0.0,
      longitude: 0.0,
      vehicleInfoModel: [],
      deliveryHistory: [],
      averageRating: 0.0,
      assignedOrders: false,
      status: true,
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
      companyId: '',
      document: '',
      role: Role.driver,
      fcmTokens: [],
    );
  }

  factory DriverModel.fromSnapshot(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>?;

    if (data == null) return DriverModel.empty();

    return DriverModel(
      driverId: data['driverId'] ?? doc.id,
      userName: data['userName'],
      name: data['name'],
      email: data['email'],
      phoneNumber: data['phoneNumber'],
      profilePicture: data['profilePicture'],
      address:
      data['address'] != null ? AddressModel.fromJson(data['address']) : null,
      latitude:
      data['latitude'] != null ? (data['latitude'] as num).toDouble() : null,
      longitude: data['longitude'] != null
          ? (data['longitude'] as num).toDouble()
          : null,
      vehicleInfoModel: (data['vehicleInfoModel'] as List<dynamic>? ?? [])
          .map((e) => VehicleInfoModel.fromJson(e))
          .toList(),
      deliveryHistory: (data['deliveryHistory'] as List<dynamic>? ?? [])
          .map((e) => DriverDeliveryHistory.fromJson(e))
          .toList(),
      averageRating: data['averageRating'] != null
          ? (data['averageRating'] as num).toDouble()
          : null,
      assignedOrders: data['assignedOrders'],
      status: data['status'],
      createdAt: data['createdAt'] != null
          ? (data['createdAt'] is Timestamp
          ? (data['createdAt'] as Timestamp).toDate()
          : DateTime.tryParse(data['createdAt'].toString()))
          : null,
      updatedAt: data['updatedAt'] != null
          ? (data['updatedAt'] is Timestamp
          ? (data['updatedAt'] as Timestamp).toDate()
          : DateTime.tryParse(data['updatedAt'].toString()))
          : null,
      companyId: data['companyId'],
      document: data['document'],
      role: data['role'] != null
          ? Role.values.firstWhere(
              (e) => e.toString() == 'Role.${data['role']}')
          : null,
      fcmTokens: List<String>.from(data['fcmTokens'] ?? []),
    );
  }
}