import 'package:carousel_slider/carousel_controller.dart';
import 'package:carousel_slider/carousel_options.dart';
import 'package:get/get.dart';
import 'package:tree_blazz_01/data/models/products.dart';
import 'package:tree_blazz_01/features/dynamic/shop/product/repositories/product_repositories.dart';
import 'package:tree_blazz_01/features/dynamic/shop/product/view/screen/product_details_screen.dart';
import 'package:tree_blazz_01/utils/comman/app_snackbar.dart';
import 'package:tree_blazz_01/utils/extensions/extensions.dart';

class ProductController extends GetxController {
  static ProductController get instance => Get.find();

  @override
  void onInit() {
    super.onInit();
    // fetchProducts();
    fetchFeaturedProducts();
    fetchPopularProducts();
    // fetchProductsBasedOnCategory("other");
  }

  // controllers
  CarouselController carouselController = CarouselController();

  // variables
  final Rx<int> _currentProductPhotoIndex = 0.obs;
  final Rx<int> _productInitialQuantity = 1.obs;
  Rx<bool> isLoading = false.obs;
  final RxList<NewProductModel> _product = <NewProductModel>[].obs;
  final RxList<NewProductModel> _fetauredProduct = <NewProductModel>[].obs;
  final RxList<NewProductModel> _popularProduct = <NewProductModel>[].obs;
  final Rx<NewProductModel> _productDetail = NewProductModel.empty().obs;

  // getters
  int get currentProductPhotoIndex => _currentProductPhotoIndex.value;
  int get productInitialQuantity => _productInitialQuantity.value;
  List<NewProductModel> get product => _product;
  List<NewProductModel> get fetauredProduct => _fetauredProduct;
  List<NewProductModel> get popularProduct => _popularProduct;
  NewProductModel get productDetail => _productDetail.value;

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
      products.toString().log("Fetched Products : Product Controller");

      // Assign data to variable
      _product.assignAll(products);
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
      isLoading(true);

      // fetch products
      final productRepo = Get.put(ProductRepositories());
      final products = await productRepo.fetchFeaturedProducts();

      // Log fetched data
      products.toString().log("Fetched Featured Products : Product Controller");

      // Assign data to variable
      _fetauredProduct.assignAll(products);
    } catch (e) {
      MySnackBar.showError(title: "Oh Snap!", message: e.toString());
    } finally {
      isLoading(false);
    }
  }

  // Get Popular Products
  Future<void> fetchPopularProducts() async {
    try {
      // Show Loader while fetching data
      isLoading(true);

      // fetch products
      final productRepo = Get.put(ProductRepositories());
      final products = await productRepo.fetchPopularProducts();

      // Log fetched data
      products.toString().log("Fetched Popular Products : Product Controller");

      // Assign data to variable
      _popularProduct.assignAll(products);
    } catch (e) {
      MySnackBar.showError(title: "Oh Snap!", message: e.toString());
    } finally {
      isLoading(false);
    }
  }

  // Get Product Based on Category
  Future<void> fetchProductsBasedOnCategory(String category) async {
    try {
      // Show Loader while fetching data
      isLoading(true);

      // fetch products
      final productRepo = Get.put(ProductRepositories());
      final products = await productRepo.fetchProductsByCategory(category);

      // Log fetched data
      products
          .toString()
          .log("Fetched Products Based on Category : Product Controller");

      // Assign data to variable
    } catch (e) {
      MySnackBar.showError(title: "Oh Snap!", message: e.toString());
    } finally {
      isLoading(false);
    }
  }

  // -- Fetch Product By ID
}
