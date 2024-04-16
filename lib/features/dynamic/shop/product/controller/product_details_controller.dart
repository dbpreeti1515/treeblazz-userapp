import 'package:get/get.dart';
import 'package:tree_blazz_01/data/models/products.dart';
import 'package:tree_blazz_01/features/dynamic/shop/product/repositories/product_repositories.dart';
import 'package:tree_blazz_01/utils/comman/app_snackbar.dart';

class ProductDetailController extends GetxController {
  static ProductDetailController get instance => Get.find();

  @override
  void onInit() {
    super.onInit();
  }

  // -- Variables
  final Rx<bool> _isLoading = false.obs;
  final Rx<NewProductModel> _product = NewProductModel.empty().obs;

  // -- Getters
  bool get isLoading => _isLoading.value;
  NewProductModel get product => _product.value;

  // -- Fetch Product By ID
  Future<void> fetchProductById(String id) async {
    try {
      // Show Loader while fetching data
      _isLoading(true);

      // fetch products
      final productRepo = Get.put(ProductRepositories());
      final product = await productRepo.fetchProductById(id);

      // Log fetched data
      print("$product, name: Fetched Product By ID : Product Controller");

      // Assign data to variable
    } catch (e) {
      MySnackBar.showError(title: "Oh Snap!", message: e.toString());
    } finally {
      _isLoading(false);
    }
  }
}
