class CartItemModel {
  final String productId;
  final String name;
  final String image;
  final String price;
  final int quantity;
  final String storeName;

  CartItemModel({
    required this.productId,
    required this.name,
    required this.image,
    required this.price,
    required this.quantity,
    required this.storeName,
  });

  // to json
  Map<String, dynamic> toJson() {
    return {
      'productId': productId,
      'name': name,
      'image': image,
      'price': price,
      'quantity': quantity,
      'storeName': storeName,
    };
  }

  // fromJson
  factory CartItemModel.fromJson(Map<String, dynamic> data) {
    return CartItemModel(
      productId: data['productId'] ?? '',
      name: data['name'] ?? '',
      image: data['image'] ?? '',
      price: data['price'] ?? '',
      quantity: data['quantity'] ?? 0,
      storeName: data['storeName'] ?? '',
    );
  }
}
