import 'package:get/get.dart';

class WishListController extends GetxController {
  static WishListController get instance => Get.find();

  // variables
  final Rx<bool> _favorites = false.obs;

  // getters
  bool get favarites => _favorites.value;

  // check is wishlisted
  void isFavorites() {}

  // toggle wishlisted product
  void toggleFavoriteProduct() {}
}
