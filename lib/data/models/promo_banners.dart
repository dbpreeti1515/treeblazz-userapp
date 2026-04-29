import 'package:cloud_firestore/cloud_firestore.dart';

class BannerModel {
  final String id;
  final bool isActive;
  final String imageUrl;
  final String targetScreen;
  final String targetValue;
  final int priority;
  final DateTime? createdAt;

  BannerModel({
    required this.id,
    required this.isActive,
    required this.imageUrl,
    required this.targetScreen,
    required this.targetValue,
    required this.priority,
    this.createdAt,
  });

  /// From JSON
  factory BannerModel.fromJson(Map<String, dynamic> json, String id) {
    return BannerModel(
      id: id,
      isActive: json['active'] ?? false,
      imageUrl: json['imageUrl'] ?? '',
      targetScreen: json['targetScreen'] ?? '',
      targetValue: json['targetValue'] ?? '',
      priority: json['priority'] ?? 0,
      createdAt: json['createdAt'] != null
          ? (json['createdAt'] as Timestamp).toDate()
          : null,
    );
  }

  /// To JSON
  Map<String, dynamic> toJson() {
    return {
      'active': isActive,
      'imageUrl': imageUrl,
      'targetScreen': targetScreen,
      'targetValue': targetValue,
      'priority': priority,
      'createdAt': FieldValue.serverTimestamp(),
    };
  }

  /// Empty model
  factory BannerModel.empty() {
    return BannerModel(
      id: '',
      isActive: false,
      imageUrl: '',
      targetScreen: '',
      targetValue: '',
      priority: 0,
      createdAt: null,
    );
  }

  /// From Firestore
  factory BannerModel.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>? ?? {};

    return BannerModel(
      id: doc.id,
      isActive: data['active'] ?? false,
      imageUrl: data['imageUrl'] ?? '',
      targetScreen: data['targetScreen'] ?? '',
      targetValue: data['targetValue'] ?? '',
      priority: data['priority'] ?? 0,
      createdAt: data['createdAt'] != null
          ? (data['createdAt'] as Timestamp).toDate()
          : null,
    );
  }

  @override
  String toString() {
    return 'BannerModel(id: $id, active: $isActive, priority: $priority)';
  }
}