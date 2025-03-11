import 'package:cloud_firestore/cloud_firestore.dart';

class AppPageModel {
  String content;
  String name;

  AppPageModel({required this.content, required this.name});

  factory AppPageModel.fromFirestore(DocumentSnapshot snapshot) {
    return AppPageModel(
      content: snapshot['content'],
      name: snapshot['name'],
    );
  }

  // from json
  factory AppPageModel.fromJson(Map<String, dynamic> json) {
    return AppPageModel(
      content: json['content'],
      name: json['name'],
    );
  }

  // to Json
  Map<String, dynamic> toJson() {
    return {
      'content': content,
      'name': name,
    };
  }

  // to String
  @override
  String toString() {
    return 'AppPageModel(content: $content, name: $name)';
  }

  // empty
  static AppPageModel empty() {
    return AppPageModel(
      content: '',
      name: '',
    );
  }
}
