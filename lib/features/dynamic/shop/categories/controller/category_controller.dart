import 'package:carousel_slider/carousel_options.dart';
import 'package:get/get.dart';
import 'package:tree_blazz_01/data/models/categories_model.dart';
import 'package:tree_blazz_01/features/dynamic/shop/categories/repositories/categories_repositories.dart';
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

  // -- Getter
  int get activeIndex => _activeIndex.value;

  // -- Fetch Banner
  Future<void> fetchCatgory() async {
    try {
      // Show Loader while fetching data
      isLoading(true);

      // fetch banner
      final categoryRepo = Get.put(CategoryRepository());
      final categories = await categoryRepo.fetchCategories();

      // Log fetched data
      // categories.toString().log("Fetched Categories : Category Controller");

      // Assign data to variable
      this.categories.assignAll(categories);
    } catch (e) {
      MySnackBar.showError(title: "Oh Snap!", message: e.toString());
    } finally {
      isLoading(false);
    }
  }
}
