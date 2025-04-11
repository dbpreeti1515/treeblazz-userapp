import 'cart_item_model.dart';

// class CartModel {
//   final String userId;
//   final String storeId;
//   final List<CartItemModel> items;
//   final String? promoCode;
//   final dynamic subTotal;
//   final dynamic tax;
//   final dynamic discount;
//   final dynamic shipping;
//   final dynamic total;
//
//   CartModel({
//     required this.userId,
//     required this.storeId,
//     required this.items,
//     this.promoCode,
//     required this.subTotal,
//     required this.tax,
//     required this.discount,
//     required this.shipping,
//     required this.total,
//   });
//
//   // to json
//   Map<String, dynamic> toJson() {
//     return {
//       'userId': userId,
//       'storeId': storeId,
//       'items': items.map((item) => item.toJson()).toList(),
//       'promoCode': promoCode,
//       'subTotal': subTotal,
//       'tax': tax,
//       'discount': discount,
//       'shipping': shipping,
//       'total': total,
//     };
//   }
//
//   // static function to create an empty cart model
//   static CartModel empty() => CartModel(
//         userId: '',
//         storeId: '',
//         items: [],
//         promoCode: '',
//         subTotal: 0,
//         tax: 0,
//         discount: 0,
//         shipping: 0,
//         total: 0,
//       );
//
//   // fromJson
//   factory CartModel.fromJson(Map<String, dynamic> data) {
//     return CartModel(
//       userId: data['userId'],
//       storeId: data['storeId'],
//       items: (data['items'] as List)
//           .map((item) => CartItemModel.fromJson(item))
//           .toList(),
//       promoCode: data['promoCode'],
//       subTotal: data['subTotal'],
//       tax: data['tax'],
//       discount: data['discount'],
//       shipping: data['shipping'],
//       total: data['total'],
//     );
//   }
//
//   // toString Method
//   @override
//   String toString() {
//     return 'CartModel{userId: $userId, storeId: $storeId, items: $items, promoCode: $promoCode, subTotal: $subTotal, tax: $tax, discount: $discount, shipping: $shipping, total: $total}';
//   }
// }
class CartModel {
  final String userId;
  final List<String> storeId;
  final List<CartItemModel> items;
  final String? promoCode;
  final dynamic subTotal;
  final dynamic tax;
  final dynamic discount;
  final dynamic shipping;
  final dynamic total;

  CartModel({
    required this.userId,
    required this.storeId,
    required this.items,
    this.promoCode,
    required this.subTotal,
    required this.tax,
    required this.discount,
    required this.shipping,
    required this.total,
  });

  Map<String, dynamic> toJson() {
    return {
      'userId': userId,
      'storeId': storeId,
      'items': items.map((item) => item.toJson()).toList(),
      'promoCode': promoCode,
      'subTotal': subTotal,
      'tax': tax,
      'discount': discount,
      'shipping': shipping,
      'total': total,
    };
  }

  static CartModel empty() => CartModel(
    userId: '',
    storeId: [],
    items: [],
    promoCode: '',
    subTotal: 0,
    tax: 0,
    discount: 0,
    shipping: 0,
    total: 0,
  );

  factory CartModel.fromJson(Map<String, dynamic> data) {
    return CartModel(
      userId: data['userId'],
      storeId: data['storeId'] is String
          ? [data['storeId']]
          : List<String>.from(data['storeId'] ?? []),
      items: (data['items'] as List)
          .map((item) => CartItemModel.fromJson(item))
          .toList(),
      promoCode: data['promoCode'],
      subTotal: data['subTotal'],
      tax: data['tax'],
      discount: data['discount'],
      shipping: data['shipping'],
      total: data['total'],
    );
  }



  @override
  String toString() {
    return 'CartModel{userId: $userId, storeId: $storeId, items: $items, promoCode: $promoCode, subTotal: $subTotal, tax: $tax, discount: $discount, shipping: $shipping, total: $total}';
  }
}