import 'package:carousel_slider/carousel_options.dart';
import 'package:get/get.dart';
import 'package:tree_blazz_01/data/models/promo_banners.dart';
import 'package:tree_blazz_01/features/dynamic/shop/home/repositories.dart/banner_repositories.dart';
import 'package:tree_blazz_01/utils/comman/app_snackbar.dart';
import 'package:tree_blazz_01/utils/extensions/extensions.dart';

class BannerController extends GetxController {
  static BannerController get instance => Get.find();

  @override
  void onInit() {
    fetchBanner();
    super.onInit();
  }

  // -- Variables
  final isLoading = false.obs;
  final Rx<int> _activeIndex = 0.obs;
  final RxList<BannerModel> banners = <BannerModel>[].obs;

  // -- Getter
  int get activeIndex => _activeIndex.value;

  // -- Fetch Banner
  Future<void> fetchBanner() async {
    try {
      // Show Loader while fetching data
      isLoading(true);

      // fetch banner
      final bannerRepo = Get.put(BannerReposistory());
      final banners = await bannerRepo.fetchBanners();

      // Log fetched data
      banners.toString().log("Fetched Banners : Banner Controller");

      // Assign data to variable
      this.banners.assignAll(banners);
    } catch (e) {
      MySnackBar.showError(title: "Oh Snap!", message: e.toString());
    } finally {
      isLoading(false);
    }
  }

  // On Page Change
  void onPageChange(int index, CarouselPageChangedReason reason) {
    _activeIndex.value = index;
    _activeIndex.refresh();
  }
}
