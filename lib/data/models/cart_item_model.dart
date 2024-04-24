import 'package:tree_blazz_01/data/models/products.dart';

// class CartItemModel {
//   final NewProductModel product;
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
//     return CartItemModel(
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
  final NewProductModel product;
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
      product: NewProductModel.fromJson(data['product']),
      quantity: data['quantity'] ?? 0,
      rating: data['rating'] ?? 0.0,
    );
  }

  // toString
  @override
  String toString() {
    return 'CartItemModel{product: $product, quantity: $quantity, rating: $rating}';
  }

  // copyWith
  CartItemModel copyWith({
    NewProductModel? product,
    int? quantity,
    dynamic rating,
  }) {
    return CartItemModel(
      product: product ?? this.product,
      quantity: quantity ?? this.quantity,
      rating: rating ?? this.rating,
    );
  }
}
