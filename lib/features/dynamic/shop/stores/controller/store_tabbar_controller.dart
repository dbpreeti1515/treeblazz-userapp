import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tree_blazz_01/data/models/categories_model.dart';
import 'package:tree_blazz_01/data/models/products.dart';
import 'package:tree_blazz_01/features/dynamic/shop/categories/controller/category_controller.dart';
import 'package:tree_blazz_01/features/dynamic/shop/product/controller/product_controller.dart';
import 'package:tree_blazz_01/features/dynamic/shop/stores/controller/store_controller.dart';
import 'package:tree_blazz_01/utils/comman/app_snackbar.dart';

class StoreTabBarController extends GetxController {
  static StoreTabBarController get instance => Get.find();
  final categoryController = CategoryController.instance;
  final productController = ProductController.instance;
  final storeController = StoreController.instance;

  @override
  void onInit() {
    fetchCategories();
    fetchProducts();
    super.onInit();
  }

  // -- Variables
  final RxInt tabIndex = 0.obs;
  final RxBool isProductLoading = false.obs;
  final pageController = PageController();
  RxList<CategoryModel> categories = <CategoryModel>[].obs;
  final RxList<NewProductModel> _products = <NewProductModel>[].obs;
  final RxList<NewProductModel> _filteredproducts = <NewProductModel>[].obs;

  // -- Getters
  List<NewProductModel> get products => _products;
  List<NewProductModel> get filteredProducts => _filteredproducts;

  // -- Change Tab Index
  void changeTabIndex(int index) {
    tabIndex.value = index;
    if (_products.isNotEmpty) {
      pageController.animateToPage(
        tabIndex.value,
        duration: const Duration(milliseconds: 200),
        curve: Curves.ease,
      );
    }
    filterProductsByCategory(categories[tabIndex.value].name);
  }

  // -- Fetch Categories at Start And Add All Category
  void fetchCategories() {
    categories.assignAll(categoryController.categories);
    categories.insert(0, CategoryModel(name: "All"));
    categories.refresh();
  }

  // -- Fetch Products
  Future<void> fetchProducts() async {
    try {
      isProductLoading.value = true;
      final products = await storeController.fetchStoreProducts();
      _products.assignAll(products);
      filterProductsByCategory(categories[0].name);
    } catch (e) {
      MySnackBar.showError(title: "Oh Snap!", message: e.toString());
    } finally {
      isProductLoading.value = false;
    }
  }

  // -- Filter Products Based on Category
  void filterProductsByCategory(String category) {
    if (category == "All") {
      _filteredproducts.assignAll(_products);
      _filteredproducts.refresh();
    } else {
      final filtered = _products
          .where((product) => product.category.name == category)
          .toList();
      _filteredproducts.assignAll(filtered);
      _filteredproducts.refresh();
    }
  }
}
