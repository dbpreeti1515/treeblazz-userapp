import 'package:carousel_slider/carousel_options.dart';
import 'package:get/get.dart';
import 'package:tree_blazz_01/data/models/categories_model.dart';
import 'package:tree_blazz_01/data/models/store_model.dart';
import 'package:tree_blazz_01/features/dynamic/shop/categories/repositories/categories_repositories.dart';
import 'package:tree_blazz_01/features/dynamic/shop/stores/repositories/store_repositories.dart';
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
    } catch (e) {
      MySnackBar.showError(title: "Oh Snap!", message: e.toString());
    } finally {
      isLoading(false);
    }
  }
}
