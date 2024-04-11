import 'cart_item_model.dart';

class CartModel {
  final String id;
  final String userId;
  final List<CartItemModel> items;
  final double tax;
  final double discount;
  final double total;

  CartModel({
    required this.id,
    required this.userId,
    required this.items,
    required this.tax,
    required this.discount,
    required this.total,
  });

  // to json
  Map<String, dynamic> toJson() {
    return {
      'userId': userId,
      'items': items.map((item) => item.toJson()).toList(),
      'tax': tax,
      'discount': discount,
      'total': total,
    };
  }

  // static function to create an empty cart model
  static CartModel empty() => CartModel(
        id: '',
        userId: '',
        items: [],
        tax: 0,
        discount: 0,
        total: 0,
      );

  // fromJson
  factory CartModel.fromJson(Map<String, dynamic> data) {
    return CartModel(
      id: data['id'] ?? '',
      userId: data['userId'] ?? '',
      items: (data['items'] as List)
          .map((item) => CartItemModel.fromJson(item))
          .toList(),
      tax: data['tax'] ?? 0,
      discount: data['discount'] ?? 0,
      total: data['total'] ?? 0,
    );
  }
}
