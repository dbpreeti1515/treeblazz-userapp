class WishlistItem {
  final String productId;
  final DateTime addedAt;

  WishlistItem({
    required this.productId,
    required this.addedAt,
  });

  Map<String, dynamic> toJson() {
    return {
      'productId': productId,
      'addedAt': addedAt.toIso8601String(),
    };
  }

  factory WishlistItem.fromJson(Map<String, dynamic> json) {
    return WishlistItem(
      productId: json['productId'],
      addedAt: DateTime.parse(json['addedAt']),
    );
  }
}

class WishlistModel {
  final String userId;
  final List<WishlistItem> items;

  WishlistModel({
    required this.userId,
    required this.items,
  });

  Map<String, dynamic> toJson() {
    return {
      'userId': userId,
      'items': items.map((e) => e.toJson()).toList(),
    };
  }

  factory WishlistModel.fromJson(Map<String, dynamic> json) {
    return WishlistModel(
      userId: json['userId'],
      items: (json['items'] as List? ?? [])
          .map((item) => WishlistItem.fromJson(item))
          .toList(),
    );
  }
}