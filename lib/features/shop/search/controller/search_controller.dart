import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tree_blazz_01/data/models/products.dart';
import 'package:tree_blazz_01/data/models/store_model.dart';
import 'package:tree_blazz_01/features/shop/product/controller/product_controller.dart';
import 'package:tree_blazz_01/features/shop/stores/controller/store_controller.dart';

class SearchBarController extends GetxController {
  static SearchBarController instance = Get.find();
  final productController = ProductController.instance;
  final storeController = Get.put(StoreController());

  final searchController = TextEditingController();
  var searchList = [].obs;
  final RxList<NewProductModel> _products = <NewProductModel>[].obs;
  final RxList<StoreModel> _stores = <StoreModel>[].obs;
  final RxList<NewProductModel> _searchProducts = <NewProductModel>[].obs;
  final RxList<StoreModel> _searchStores = <StoreModel>[].obs;
  var isLoading = false.obs;
  var searchQuery = "".obs;

  @override
  void onInit() {
    setProducts();
    setStores();
    searchController.addListener(() {
      _onSeachChanged();
      searchQuery.value = searchController.text;
    });
    super.onInit();
  }

  @override
  void onClose() {
    searchController.dispose();
    searchController.removeListener(_onSeachChanged);
    super.onClose();
  }

  // -- Getters
  List<NewProductModel> get searchProducts => _searchProducts;
  List<StoreModel> get searchStores => _searchStores;

  Future<void> setProducts() async {
    await productController.fetchProducts();
    final products = productController.products;
    _products.assignAll(products);
  }

  Future<void> setStores() async {
    await storeController.fetchStores();
    final stores = storeController.stores;
    _stores.assignAll(stores);
  }

  void _onSeachChanged() {
    _searchProducts.clear();
    _searchStores.clear();
    if (searchController.text.isEmpty) {
      _searchProducts.clear();
      _searchStores.clear();
      return;
    }
    isLoading.value = true;
    for (var product in _products) {
      if (product.name.toLowerCase().contains(
                searchQuery.value.toLowerCase(),
              ) ||
          product.category.name.toLowerCase().contains(
                searchQuery.value.toLowerCase(),
              )) {
        _searchProducts.add(product);
      }
    }
    for (var store in _stores) {
      if (store.storeName
          .toLowerCase()
          .contains(searchQuery.value.toLowerCase())) {
        _searchStores.add(store);
      }
    }
    isLoading.value = false;
  }

  // -- Store value of Search in searchList[] for recent search only 5
  void storeSearchValue(String value) {
    if (searchList.contains(value)) {
      searchList.remove(value);
      searchList.insert(0, value);
    } else {
      searchList.insert(0, value);
    }
    if (searchList.length > 5) {
      searchList.removeLast();
    }
  }
}
