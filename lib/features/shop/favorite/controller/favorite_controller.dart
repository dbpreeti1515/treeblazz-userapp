import 'dart:convert';

import 'package:get/get.dart';
import 'package:tree_blazz_01/data/datasources/local/storage_utility.dart';
import 'package:tree_blazz_01/data/models/products.dart';
import 'package:tree_blazz_01/features/shop/product/repositories/product_repositories.dart';
import 'package:tree_blazz_01/utils/comman/app_snackbar.dart';
import 'package:tree_blazz_01/utils/helper/debouncing.dart';

class FavoriteController extends GetxController {
  static FavoriteController get instance => Get.find();

  // -- Variables
  final favorites = <String, bool>{}.obs;
  // Debounce duration
  final _debouncer = AppDebouncer(milliseconds: 1000);

  @override
  void onInit() {
    initFavorites();
    super.onInit();
  }

  // Check is product is in favorites
  bool isFavorites(String productId) {
    return favorites[productId] ?? false;
  }

  // Method to initialize favorites by reading from storage
  void initFavorites() {
    final json = AppLocalStorage.instance().readData('favorites');
    if (json != null) {
      final storedFavorites = jsonDecode(json) as Map<String, dynamic>;
      favorites.assignAll(
          storedFavorites.map((key, value) => MapEntry(key, value as bool)));
    }
  }

  // Toggle Wishlisted product
  void toggleFavoriteProduct(String productId) {
    if (favorites.containsKey(productId)) {
      AppLocalStorage.instance().removeData(productId);
      favorites.remove(productId);
      _debouncer.run(() {
        MySnackBar.customToast(
          message: "Product has been removed from the Wishlist.",
        );
      });
    } else {
      favorites[productId] = true;
      _debouncer.run(() {
        MySnackBar.customToast(
            message: "Product has been added to the Wishlist.");
      });
    }
    saveFavorites();
    favorites.refresh();
  }

  // Method to save favorites to storage
  void saveFavorites() {
    final json = jsonEncode(favorites);
    AppLocalStorage.instance().saveData('favorites', json);
  }

  // Fetch products
  Future<List<NewProductModel>> fetchProducts() async {
    return await ProductRepositories.instance.getFavouriteProducts(
      favorites.keys.toList(),
    );
  }
}
