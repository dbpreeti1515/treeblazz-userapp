import 'package:flutter/material.dart';
import 'package:carousel_slider/carousel_controller.dart';
import 'package:carousel_slider/carousel_options.dart';
import 'package:get/get.dart';
import 'package:tree_blazz_01/data/models/products.dart';
import 'package:tree_blazz_01/features/shop/product/repositories/product_repositories.dart';
import 'package:tree_blazz_01/features/shop/product/view/screen/product_details_screen.dart';
import 'package:tree_blazz_01/utils/comman/app_snackbar.dart';

class ProductController extends GetxController {
  static ProductController get instance => Get.find();

  @override
  void onInit() {
    super.onInit();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      fetchFeaturedProducts();
      fetchPopularProducts();
    });
  }

  // controllers
  CarouselSliderController carouselController = CarouselSliderController();

  // variables
  final Rx<int> _currentProductPhotoIndex = 0.obs;
  final Rx<int> _productInitialQuantity = 1.obs;
  Rx<bool> isLoading = false.obs;
  final Rx<bool> _isFeatureProductLoading = false.obs;
  final Rx<bool> _isPopularProductLoading = false.obs;

  final RxList<NewProductModel> _products = <NewProductModel>[].obs;
  final RxList<NewProductModel> _fetauredProduct = <NewProductModel>[].obs;
  final RxList<NewProductModel> _popularProduct = <NewProductModel>[].obs;
  final Rx<NewProductModel> _productDetail = NewProductModel.empty().obs;

  // getters
  int get currentProductPhotoIndex => _currentProductPhotoIndex.value;
  int get productInitialQuantity => _productInitialQuantity.value;
  List<NewProductModel> get products => _products;
  List<NewProductModel> get fetauredProduct => _fetauredProduct;
  List<NewProductModel> get popularProduct => _popularProduct;
  NewProductModel get productDetail => _productDetail.value;
  bool get isFeatureProductLoading => _isFeatureProductLoading.value;
  bool get isPopularProductLoading => _isPopularProductLoading.value;

  // methods
  void onPhotoChanged(int index, CarouselPageChangedReason reason) {
    _currentProductPhotoIndex.value = index;
  }

  void onPhotoDotClicked(int index) {
    carouselController.animateToPage(index);
  }

  void cartQuantityDec() {
    _productInitialQuantity > 1 ? --_productInitialQuantity.value : null;
  }

  void cartQuantityInc() {
    ++_productInitialQuantity.value;
  }

  void setSelectedProduct(NewProductModel product) {
    _productDetail.value = product;
  }

  void goToProductDetail(NewProductModel product) {
    setSelectedProduct(product);
    Get.to(() => const ProductDetailsScreen());
  }

  // Fetch All Products
  Future<void> fetchProducts() async {
    try {
      // Show Loader while fetching data
      isLoading(true);

      // fetch products
      final productRepo = Get.put(ProductRepositories());
      final products = await productRepo.fetchAllProducts();

      // Log fetched data
      // products.toString().log("Fetched Products : Product Controller");

      // Assign data to variable
      _products.assignAll(products);
    } catch (e) {
      MySnackBar.showError(title: "Oh Snap!", message: e.toString());
    } finally {
      isLoading(false);
    }
  }

  // Get Featured Products
  Future<void> fetchFeaturedProducts() async {
    try {
      // Show Loader while fetching data
      _isFeatureProductLoading(true);

      // fetch products
      final productRepo = Get.put(ProductRepositories());
      final products = await productRepo.fetchFeaturedProducts();

      // Log fetched data
      // products.toString().log("Fetched Featured Products : Product Controller");

      // Assign data to variable
      _fetauredProduct.assignAll(products);
    } catch (e) {
      MySnackBar.showError(title: "Oh Snap!", message: e.toString());
    } finally {
      _isFeatureProductLoading(false);
    }
  }

  // Get Popular Products
  Future<void> fetchPopularProducts() async {
    try {
      // Show Loader while fetching data
      _isPopularProductLoading(true);

      // fetch products
      final productRepo = Get.put(ProductRepositories());
      final products = await productRepo.fetchPopularProducts();

      // Log fetched data
      // products.toString().log("Fetched Popular Products : Product Controller");

      // Assign data to variable
      _popularProduct.assignAll(products);
    } catch (e) {
      MySnackBar.showError(title: "Oh Snap!", message: e.toString());
    } finally {
      _isPopularProductLoading(false);
    }
  }

  // -- Fetch Product By ID
  Future<NewProductModel> fetchProductById(String productId) async {
    try {
      // Show Loader while fetching data
      isLoading(true);

      // fetch products
      final productRepo = Get.put(ProductRepositories());
      final product = await productRepo.fetchProductById(productId);

      // Log fetched data
      // product.toString().log("Fetched Product By ID : Product Controller");

      return product;
    } catch (e) {
      MySnackBar.showError(title: "Oh Snap!", message: e.toString());
      return NewProductModel.empty();
    } finally {
      isLoading(false);
    }
  }
}
