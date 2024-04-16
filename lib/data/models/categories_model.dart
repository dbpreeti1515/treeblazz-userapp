import 'package:cloud_firestore/cloud_firestore.dart';

class CategoryModel {
  final String id;
  String name;
  final String image;
  final String description;

  CategoryModel({
    this.id = '',
    required this.name,
    this.image = '',
    this.description = '',
  });

  // Empty Helper Function
  static CategoryModel empty() => CategoryModel(
        id: "",
        name: "",
        image: "",
        description: "",
      );

  // Conver Model to Json strucutre so that you can store data in Firestore
  Map<String, dynamic> toJson() {
    return {
      "id": id,
      "name": name,
      "image": image,
      "description": description,
    };
  }

  // FromJson
  factory CategoryModel.fromJson(Map<String, dynamic> json) {
    return CategoryModel(
      id: json['id'] ?? "",
      name: json['name'] ?? "",
      image: json['image'] ?? '',
      description: json['description'] ?? "",
    );
  }

  // Map Json oriented document snapshot from Firesbase to CategoryModel
  factory CategoryModel.fromSnapshot(
      DocumentSnapshot<Map<String, dynamic>> json) {
    if (json.data() != null) {
      final data = json.data()!;
      return CategoryModel(
        id: json.id,
        name: data['name'] ?? "",
        image: data['image'] ?? '',
        description: data['description'] ?? "",
      );
    } else {
      return CategoryModel.empty();
    }
  }

  // CopyWith Function
  CategoryModel copyWith({
    String? id,
    String? name,
    String? image,
    String? description,
  }) {
    return CategoryModel(
      id: id ?? this.id,
      name: name ?? this.name,
      image: image ?? this.image,
      description: description ?? this.description,
    );
  }

  // toString Method
  @override
  String toString() {
    return 'CategoryModel{id: $id, name: $name, image: $image, description: $description}';
  }
}
