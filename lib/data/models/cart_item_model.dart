class CartItemModel {
  final String productId;
  final String name;
  final String image;
  double price;
  int quantity;
  final String storeName;
  final String storeId;

  CartItemModel({
    required this.productId,
    required this.name,
    required this.image,
    required this.price,
    required this.quantity,
    required this.storeName,
    required this.storeId,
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
      'storeId': storeId,
    };
  }

  // fromJson
  factory CartItemModel.fromJson(Map<String, dynamic> data) {
    return CartItemModel(
      productId: data['productId'] ?? '',
      name: data['name'] ?? '',
      image: data['image'] ?? '',
      price: data['price'] ?? 0.0,
      quantity: data['quantity'] ?? 0,
      storeName: data['storeName'] ?? '',
      storeId: data['storeId'] ?? '',
    );
  }

  // toString
  @override
  String toString() {
    return 'CartItemModel(productId: $productId, name: $name, image: $image, price: $price, quantity: $quantity, storeName: $storeName, storeId: $storeId)';
  }
}
