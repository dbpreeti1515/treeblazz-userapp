import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:tree_blazz_01/data/models/categories_model.dart';
import 'package:tree_blazz_01/data/models/rating_review_model.dart';

import '../../utils/constant/enum.dart';

// class Products {
//   final ProductCategory category;
//   final String name;
//   final int price;
//   final String description;
//   final double rating;
//   final List images;

//   Products(
//     this.name,
//     this.price,
//     this.description,
//     this.rating,
//     this.images,
//     this.category,
//   );
// }

// class Product {
//   final String id;
//   final String name;
//   final double price;
//   final String description;
//   final ProductCategories category;
//   final int availableQuantity;
//   final bool productVisibility;
//   final String thumbnailImg;
//   final List imgs;

//   Product({
//     required this.id,
//     required this.name,
//     required this.price,
//     required this.description,
//     required this.category,
//     required this.availableQuantity,
//     required this.productVisibility,
//     required this.thumbnailImg,
//     required this.imgs,
//   });
// }

class NewProductModel {
  final String id;
  String name;
  double price;
  double salePrice;
  String description;
  int availableQuantity;
  bool isFeatured;
  bool isPopular;
  bool published;
  List imgs;
  String thumbnailImg;
  double thcPercentage;
  double cbdPercentage;
  CategoryModel category;
  final String storeId;
  final String storeName;
  List<RatingReviewModel>? ratingReview;

  NewProductModel({
    required this.id,
    required this.name,
    required this.price,
    required this.salePrice,
    required this.description,
    required this.availableQuantity,
    required this.isFeatured,
    required this.isPopular,
    required this.imgs,
    required this.thumbnailImg,
    required this.thcPercentage,
    required this.cbdPercentage,
    required this.category,
    required this.published,
    required this.storeId,
    required this.storeName,
    required this.ratingReview,
  });

  // Empty Helper Function
  static NewProductModel empty() => NewProductModel(
        id: "",
        name: "",
        price: 0.0,
        salePrice: 0.0,
        description: "",
        availableQuantity: 0,
        isFeatured: false,
        isPopular: false,
        imgs: [],
        thumbnailImg: "",
        thcPercentage: 0.0,
        cbdPercentage: 0.0,
        category: CategoryModel.empty(),
        published: false,
        storeId: "",
        storeName: "",
        ratingReview: [],
      );

  // Conver Model to Json strucutre so that you can store data in Firestore
  Map<String, dynamic> toJson() {
    return {
      "id": id,
      "name": name,
      "price": price,
      "salePrice": salePrice,
      "description": description,
      "availableQuantity": availableQuantity,
      "isFeatured": isFeatured,
      "isPopular": isPopular,
      "imgs": imgs,
      "thumbnailImg": thumbnailImg,
      "thcPercentage": thcPercentage,
      "cbdPercentage": cbdPercentage,
      "category": category.toJson(),
      "published": published,
      "storeId": storeId,
      "storeName": storeName,
      "ratingReview": ratingReview!.map((e) => e.toJson()).toList(),
    };
  }

  // Map Json oriented document snapshot from Firesbase to CategoryModel
  factory NewProductModel.fromSnapshot(
      DocumentSnapshot<Map<String, dynamic>> json) {
    if (json.data() == null) return NewProductModel.empty();

    final data = json.data()!;

    return NewProductModel(
      id: json.id,
      name: data['name'] ?? "",
      price: data['price'] ?? 0.0,
      salePrice: data['salePrice'] ?? 0.0,
      description: data['description'] ?? "",
      availableQuantity: data['availableQuantity'] ?? 0,
      isFeatured: data['isFeatured'] ?? false,
      isPopular: data['isPopular'] ?? false,
      imgs: data['imgs'] ?? [],
      thumbnailImg: data['thumbnailImg'] ?? "",
      thcPercentage: data['thcPercentage'] ?? 0.0,
      cbdPercentage: data['cbdPercentage'] ?? 0.0,
      category: CategoryModel.fromJson(data['category']),
      // category:(data['category'] as List<dynamic>).map((e) => CategoryModel.fromJson(e)).toList(),
      published: data['published'] ?? false,
      storeId: data['storeId'] ?? "",
      storeName: data['storeName'] ?? "",
      ratingReview: (data['ratingReview'] as List)
              .map((item) => RatingReviewModel.fromJson(item))
              .toList() ??
          [],
    );
  }

  // from Json
  factory NewProductModel.fromJson(Map<String, dynamic> data) {
    return NewProductModel(
      id: data['id'] ?? '',
      name: data['name'] ?? '',
      price: data['price'] ?? 0.0,
      salePrice: data['salePrice'] ?? 0.0,
      description: data['description'] ?? '',
      availableQuantity: data['availableQuantity'] ?? 0,
      isFeatured: data['isFeatured'] ?? false,
      isPopular: data['isPopular'] ?? false,
      imgs: data['imgs'] ?? [],
      thumbnailImg: data['thumbnailImg'] ?? '',
      thcPercentage: data['thcPercentage'] ?? 0.0,
      cbdPercentage: data['cbdPercentage'] ?? 0.0,
      category: CategoryModel.fromJson(data['category']),
      published: data['published'] ?? false,
      storeId: data['storeId'] ?? '',
      storeName: data['storeName'] ?? '',
      ratingReview: (data['ratingReview'] as List)
              .map((item) => RatingReviewModel.fromJson(item))
              .toList() ??
          [],
    );
  }

  // toString Method
  @override
  String toString() {
    return 'NewProductModel{id: $id, name: $name, price: $price, salePrice: $salePrice, description: $description, availableQuantity: $availableQuantity, isFeatured: $isFeatured, isPopular: $isPopular, imgs: $imgs, thumbnailImg: $thumbnailImg, thcPercentage: $thcPercentage, cbdPercentage: $cbdPercentage, category: $category, storeId: $storeId, storeName: $storeName, ratingReview: $ratingReview}';
  }
}
