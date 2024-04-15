import 'package:cloud_firestore/cloud_firestore.dart';

class BannerModel {
  final bool isActive;
  final String imageUrl;
  final String targetScreen;
  final String targetValue;

  BannerModel({
    required this.isActive,
    required this.imageUrl,
    required this.targetScreen,
    required this.targetValue,
  });

  // to convert json data to BannerModel
  factory BannerModel.fromJson(Map<String, dynamic> json) {
    return BannerModel(
      isActive: json['active'],
      imageUrl: json['imageUrl'],
      targetScreen: json['targetScreen'],
      targetValue: json['targetValue'],
    );
  }

  // to convert BannerModel to json data
  Map<String, dynamic> toJson() {
    return {
      'active': isActive,
      'imageUrl': imageUrl,
      'targetScreen': targetScreen,
      'targetValue': targetValue,
    };
  }

  // Empty BannerModel
  static BannerModel empty() {
    return BannerModel(
      isActive: false,
      imageUrl: '',
      targetScreen: '',
      targetValue: '',
    );
  }

  // to convert Firestore data to BannerModel
  factory BannerModel.fromFirestore(DocumentSnapshot doc) {
    Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
    return BannerModel(
      isActive: data['active'] ?? false,
      imageUrl: data['imageUrl'] ?? '',
      targetScreen: data['targetScreen'] ?? '',
      targetValue: data['targetValue'] ?? '',
    );
  }

  // toString method
  @override
  String toString() {
    return 'BannerModel{isActive: $isActive, imageUrl: $imageUrl, targetScreen: $targetScreen, targetValue: $targetValue}';
  }
}
