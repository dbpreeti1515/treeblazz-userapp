import 'package:carousel_slider/carousel_options.dart';
import 'package:get/get.dart';
import 'package:tree_blazz_01/data/models/categories_model.dart';
import 'package:tree_blazz_01/data/models/products.dart';
import 'package:tree_blazz_01/features/shop/categories/repositories/categories_repositories.dart';
import 'package:tree_blazz_01/features/shop/categories/view/screen/categories_products_screen.dart';
import 'package:tree_blazz_01/features/shop/product/repositories/product_repositories.dart';
import 'package:tree_blazz_01/features/shop/product/view/screen/products_collection_screen.dart';
import 'package:tree_blazz_01/utils/comman/app_snackbar.dart';
import 'package:tree_blazz_01/utils/extensions/extensions.dart';

class CategoryController extends GetxController {
  static CategoryController get instance => Get.find();

  @override
  void onInit() {
    fetchCatgory();
    super.onInit();
  }

  // -- Variables
  final isLoading = false.obs;
  final Rx<int> _activeIndex = 0.obs;
  final RxList<CategoryModel> categories = <CategoryModel>[].obs;
  final RxList<NewProductModel> products = <NewProductModel>[].obs;
  final RxList<NewProductModel> categoryProducts = <NewProductModel>[].obs;

  // -- Getter
  int get activeIndex => _activeIndex.value;

  // -- Show Products Based on Category
  void showProductsBasedOnCategory(int index) async {
    try {
      _activeIndex.value = index;
      final category = categories[index];
      Get.to(
          () => CategoryProductCollectionScreen(categorieName: category.name));
      await fetchProductsBasedOnCategory(category.name);
    } catch (e) {
      MySnackBar.showError(title: "Oh Snap!", message: e.toString());
    }
  }

  // -- Fetch Product Based on Category
  // Get Product Based on Category
  Future<void> fetchProductsBasedOnCategory(
    String category,
  ) async {
    try {
      // Show Loader while fetching data
      isLoading(true);
      // fetch products
      final productRepo = ProductRepositories.instance;
      final products = await productRepo.fetchProductsByCategory(category);
      categoryProducts.assignAll(products);
      categoryProducts.refresh();

      // Log fetched data
      // print(products);
    } catch (e) {
      MySnackBar.showError(title: "Oh Snap!", message: e.toString());
    } finally {
      isLoading(false);
    }
  }

  // -- Fetch Banner
  Future<void> fetchCatgory() async {
    try {
      // Show Loader while fetching data
      isLoading(true);

      // fetch banner
      final categoryRepo = Get.put(CategoryRepository());
      final categories = await categoryRepo.fetchCategories();

      // Log fetched data
      categories.toString().log("Fetched Categories : Category Controller");

      // Assign data to variable
      this.categories.assignAll(categories);
    } catch (e) {
      MySnackBar.showError(title: "Oh Snap!", message: e.toString());
    } finally {
      isLoading(false);
    }
  }
}
