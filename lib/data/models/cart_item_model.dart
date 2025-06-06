import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:tree_blazz_01/data/models/products.dart';
import 'package:tree_blazz_01/data/models/rating_review_model.dart';

// class CartItemModel {
//   final CartItemProduct product;
//   int quantity;
//   // final String productId;
//   // final String name;
//   // final String image;
//   // dynamic price;
//   // dynamic rating;
//   // final String storeName;
//   // final String storeId;

//   CartItemModel({
//     required this.productId,
//     required this.name,
//     required this.image,
//     required this.price,
//     required this.quantity,
//     this.rating,
//     required this.storeName,
//     required this.storeId,
//   });

//   // to json
//   Map<String, dynamic> toJson() {
//     return {
//       'productId': productId,
//       'name': name,
//       'image': image,
//       'price': price,
//       'quantity': quantity,
//       "rating": rating ?? 0.0,
//       'storeName': storeName,
//       'storeId': storeId,
//     };
//   }

//   // fromJson
//   factory CartItemModel.fromJson(Map<String, dynamic> data) {
//     return CartItemModel
//       productId: data['productId'] ?? '',
//       name: data['name'] ?? '',
//       image: data['image'] ?? '',
//       price: data['price'] ?? 0.0,
//       quantity: data['quantity'] ?? 0,
//       rating: data['rating'] ?? 0.0,
//       storeName: data['storeName'] ?? '',
//       storeId: data['storeId'] ?? '',
//     );
//   }

//   // toString
//   @override
//   String toString() {
//     return 'CartItemModel{productId: $productId, name: $name, image: $image, price: $price, quantity: $quantity, rating: $rating, storeName: $storeName, storeId: $storeId}';
//   }
// }

class CartItemModel {
  final CartItemProduct product;
  int quantity;
  dynamic rating;

  CartItemModel({
    required this.product,
    required this.quantity,
    this.rating,
  });

  // to json
  Map<String, dynamic> toJson() {
    return {
      'product': product.toJson(),
      'quantity': quantity,
      "rating": rating ?? 0.0,
    };
  }

  // fromJson
  factory CartItemModel.fromJson(Map<String, dynamic> data) {
    return CartItemModel(
      product: CartItemProduct.fromJson(data['product']),
      quantity: data['quantity'] ?? 0,
      rating: data['rating'] ?? 0.0,
    );
  }

  // toString
  @override
  String toString() {
    return 'CartItemModel{product: $product, quantity: $quantity, rating: $rating}';
  }
}

class CartItemProduct {
  final String id;
  final String name;
  final double price;
  int availableQuantity;
  final String thumbnailImg;
  final double thcPercentage;
  final double cbdPercentage;
  final String storeId;
  final String storeName;
  RatingReviewModel? ratingReview;

  CartItemProduct({
    required this.id,
    required this.name,
    required this.price,
    required this.availableQuantity,
    required this.thumbnailImg,
    required this.thcPercentage,
    required this.cbdPercentage,
    required this.storeId,
    required this.storeName,
    required this.ratingReview,
  });

  // Empty Helper Function
  static CartItemProduct empty() => CartItemProduct(
        id: "",
        name: "",
        price: 0.0,
        availableQuantity: 0,
        thumbnailImg: "",
        thcPercentage: 0.0,
        cbdPercentage: 0.0,
        storeId: "",
        storeName: "",
        ratingReview: RatingReviewModel.empty(),
      );

  // Conver Model to Json strucutre so that you can store data in Firestore
  Map<String, dynamic> toJson() {
    return {
      "id": id,
      "name": name,
      "price": price,
      "availableQuantity": availableQuantity,
      "thumbnailImg": thumbnailImg,
      "thcPercentage": thcPercentage,
      "cbdPercentage": cbdPercentage,
      "storeId": storeId,
      "storeName": storeName,
      "ratingReview": ratingReview!.toJson(),
    };
  }

  // Map Json oriented document snapshot from Firesbase to CategoryModel
  factory CartItemProduct.fromSnapshot(DocumentSnapshot<Map<String, dynamic>> json) {
    if (json.data() == null) return CartItemProduct.empty();

    final data = json.data()!;

    return CartItemProduct(
      id: json.id,
      name: data['name'] ?? "",
      price: (data['price'] as num?)?.toDouble() ?? 0.0,
      availableQuantity: data['availableQuantity'] ?? 0,
      thumbnailImg: data['thumbnailImg'] ?? "",
      thcPercentage: (data['thcPercentage'] as num?)?.toDouble() ?? 0.0,
      cbdPercentage: (data['cbdPercentage'] as num?)?.toDouble() ?? 0.0,
      storeId: data['storeId'] ?? "",
      storeName: data['storeName'] ?? "",
      ratingReview: data['ratingReview'] != null
          ? RatingReviewModel.fromJson(data['ratingReview'])
          : RatingReviewModel.empty(),
    );
  }


  // from Json
  factory CartItemProduct.fromJson(Map<String, dynamic> data) {
    return CartItemProduct(
      id: data['id'] ?? '',
      name: data['name'] ?? '',
      price: (data['price'] as num?)?.toDouble() ?? 0.0,
      availableQuantity: data['availableQuantity'] ?? 0,
      thumbnailImg: data['thumbnailImg'] ?? '',
      thcPercentage: (data['thcPercentage'] as num?)?.toDouble() ?? 0.0,
      cbdPercentage: (data['cbdPercentage'] as num?)?.toDouble() ?? 0.0,
      storeId: data['storeId'] ?? '',
      storeName: data['storeName'] ?? '',
      ratingReview: data['ratingReview'] != null
          ? RatingReviewModel.fromJson(data['ratingReview'])
          : RatingReviewModel.empty(),
    );
  }


  // toString Method
  @override
  String toString() {
    return 'CartItemProduct{id: $id, name: $name, price: $price, availableQuantity: $availableQuantity, thumbnailImg: $thumbnailImg, thcPercentage: $thcPercentage, cbdPercentage: $cbdPercentage, storeId: $storeId, storeName: $storeName, ratingReview: $ratingReview}';
  }
}
