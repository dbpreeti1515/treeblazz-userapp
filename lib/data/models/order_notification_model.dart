import 'package:cloud_firestore/cloud_firestore.dart';

class OrderNotificationModel {
  String id;
  final Timestamp createdAt;
  final NotificationData data;
  final String orderId;
  final String orderImage;
  bool read;
  final String recipientId;
  final String recipientType;
  final String text;

  OrderNotificationModel({
    required this.id,
    required this.createdAt,
    required this.data,
    required this.orderId,
    required this.orderImage,
    required this.read,
    required this.recipientId,
    required this.recipientType,
    required this.text,
  });

  // Empty Helper Function
  static OrderNotificationModel empty() => OrderNotificationModel(
        id: "",
        createdAt: Timestamp.now(),
        data: NotificationData.empty(),
        orderId: "",
        orderImage: "",
        read: false,
        recipientId: "",
        recipientType: "",
        text: "",
      );

  // Convert Model to Json for Firestore
  Map<String, dynamic> toJson() {
    return {
      'createdAt': createdAt,
      'data': data.toJson(),
      'orderId': orderId,
      'orderImage': orderImage,
      'read': read,
      'recipientId': recipientId,
      'recipientType': recipientType,
      'text': text,
    };
  }

  // Map Snapshot from Firebase to Model
  factory OrderNotificationModel.fromSnapshot(
      DocumentSnapshot<Map<String, dynamic>> document) {
    if (document.data() == null) return OrderNotificationModel.empty();
    final data = document.data()!;

    return OrderNotificationModel(
      id: document.id,
      createdAt: data['createdAt'] ?? Timestamp.now(),
      data: data['data'] != null
          ? NotificationData.fromJson(data['data'])
          : NotificationData.empty(),
      orderId: data['orderId'] ?? '',
      orderImage: data['orderImage'] ?? '',
      read: data['read'] ?? false,
      recipientId: data['recipientId'] ?? '',
      recipientType: data['recipientType'] ?? '',
      text: data['text'] ?? '',
    );
  }

  // From Json mapping
  factory OrderNotificationModel.fromJson(Map<String, dynamic> data) {
    return OrderNotificationModel(
      id: data['id'] ?? '',
      createdAt: data['createdAt'] ?? Timestamp.now(),
      data: data['data'] != null
          ? NotificationData.fromJson(data['data'])
          : NotificationData.empty(),
      orderId: data['orderId'] ?? '',
      orderImage: data['orderImage'] ?? '',
      read: data['read'] ?? false,
      recipientId: data['recipientId'] ?? '',
      recipientType: data['recipientType'] ?? '',
      text: data['text'] ?? '',
    );
  }

  @override
  String toString() {
    return 'OrderNotificationModel{id: $id, orderId: $orderId, status: ${data.status}, read: $read}';
  }
}

class NotificationData {
  final String orderId;
  final String status;
  final String storeId;
  final String type;

  NotificationData({
    required this.orderId,
    required this.status,
    required this.storeId,
    required this.type,
  });

  static NotificationData empty() => NotificationData(
        orderId: "",
        status: "",
        storeId: "",
        type: "",
      );

  Map<String, dynamic> toJson() {
    return {
      'orderId': orderId,
      'status': status,
      'storeId': storeId,
      'type': type,
    };
  }

  factory NotificationData.fromJson(Map<String, dynamic> data) {
    return NotificationData(
      orderId: data['orderId'] ?? '',
      status: data['status'] ?? '',
      storeId: data['storeId'] ?? '',
      type: data['type'] ?? '',
    );
  }
}
