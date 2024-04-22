import 'package:carousel_slider/carousel_options.dart';
import 'package:get/get.dart';
import 'package:tree_blazz_01/data/models/categories_model.dart';
import 'package:tree_blazz_01/data/models/products.dart';
import 'package:tree_blazz_01/data/models/store_model.dart';
import 'package:tree_blazz_01/features/dynamic/shop/categories/repositories/categories_repositories.dart';
import 'package:tree_blazz_01/features/dynamic/shop/product/repositories/product_repositories.dart';
import 'package:tree_blazz_01/features/dynamic/shop/stores/repositories/store_repositories.dart';
import 'package:tree_blazz_01/features/dynamic/shop/stores/view/screens/store_screen.dart';
import 'package:tree_blazz_01/utils/comman/app_snackbar.dart';
import 'package:tree_blazz_01/utils/extensions/extensions.dart';

class StoreController extends GetxController {
  static StoreController get instance => Get.find();

  @override
  void onInit() {
    fetchStores();
    super.onInit();
  }

  // -- Variables
  final isLoading = false.obs;
  final RxList<StoreModel> stores = <StoreModel>[].obs;
  final Rx<StoreModel> _selectedStore = StoreModel.empty().obs;
  final RxList<StoreModel> _filteredStores = <StoreModel>[].obs;

  RxBool productLoading = false.obs;

  // -- Getter
  StoreModel get selectedStore => _selectedStore.value;
  List<StoreModel> get filteredStores => _filteredStores;

  // -- Show Store Details
  void showStoreDetails(StoreModel store) {
    _selectedStore.value = store;
    Get.to(() => StoreDetailScreen(store: _selectedStore.value));
  }

  // -- Fetch Banner
  Future<void> fetchStores() async {
    try {
      // Show Loader while fetching data
      isLoading(true);
      // fetch banner
      final storeRepo = Get.put(StoreRepositories());
      final stores = await storeRepo.fetchStores();
      // Log fetched data
      stores.toString().log("Fetched Stores : Stores Controller");
      // Assign data to variable
      this.stores.assignAll(stores);
      _filteredStores.assignAll(stores);
    } catch (e) {
      MySnackBar.showError(title: "Oh Snap!", message: e.toString());
    } finally {
      isLoading(false);
    }
  }

  // -- Fetch Store By Id
  Future<StoreModel> fetchStoreById(String id) async {
    try {
      final storeRepo = Get.put(StoreRepositories());
      final store = await storeRepo.fetchStoreById(id);
      return store;
    } catch (e) {
      MySnackBar.showError(title: "Oh Snap!", message: e.toString());
      return StoreModel.empty();
    }
  }

  // -- Fetch Store Products
  Future<List<NewProductModel>> fetchStoreProducts() async {
    try {
      final id = _selectedStore.value.id;
      productLoading(true);
      final productRepo = ProductRepositories.instance;
      final products = await productRepo.fetchProductsByStoreId(id);
      return products;
    } catch (e) {
      MySnackBar.showError(title: "Oh Snap!", message: e.toString());
      return [];
    } finally {
      productLoading(false);
    }
  }

  // Search Products based on query and assign to _filteredProducts
  // void searchProducts(String query) {
  //   if (query.isEmpty) {
  //     _filteredProducts.assignAll(_products);
  //   } else {
  //     _filteredProducts.assignAll(_products.where((product) {
  //       return product.name.toLowerCase().contains(query.toLowerCase()) ||
  //           product.category.name.toLowerCase().contains(query.toLowerCase());
  //     }).toList());
  //   }
  // }

  // -- Search Stores by Name
  void searchStoresByName(String keyword) {
    if (keyword.isEmpty) {
      _filteredStores.assignAll(stores);
    } else {
      _filteredStores.assignAll(stores.where((store) {
        return store.storeName.toLowerCase().contains(keyword.toLowerCase());
      }).toList());
    }
  }
}
