import 'package:carousel_slider/carousel_options.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tree_blazz_01/data/models/promo_banners.dart';
import 'package:tree_blazz_01/features/shop/home/repositories.dart/banner_repositories.dart';
import 'package:tree_blazz_01/features/shop/product/controller/product_controller.dart';
import 'package:tree_blazz_01/features/shop/product/repositories/product_repositories.dart';
import 'package:tree_blazz_01/features/shop/product/view/screen/product_details_screen.dart';
import 'package:tree_blazz_01/features/shop/product/view/screen/products_collection_screen.dart';
import 'package:tree_blazz_01/utils/comman/app_snackbar.dart';
import 'package:tree_blazz_01/utils/extensions/extensions.dart';

class BannerController extends GetxController {
  static BannerController get instance => Get.find();
  final productController = ProductController.instance;
  final productRepo = ProductRepositories.instance;

  @override
  void onInit() {
    fetchBanner();
    super.onInit();
  }

  // -- Variables
  final isLoading = false.obs;
  RxBool isNavigating = false.obs;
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

      print("Fetched Banners : $banners");

      // Log fetched data
      // banners.toString().log("Fetched Banners : Banner Controller");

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

  // -- Navigate to Target Screen
  void navigateToTargetScreen(int index) async {
    try {
      isNavigating(true);
      final targetScreen = banners[index].targetScreen;
      final targetValue = banners[index].targetValue;

      if (targetScreen.isNotEmpty) {
        if (targetScreen == '/productDetail') {
          final product = await productRepo.fetchProductById(targetValue);
          productController.setSelectedProduct(product);
          Get.to(() => const ProductDetailsScreen());
        } else if (targetScreen == 'productByCategory') {
          final product =
              await productRepo.fetchProductsByCategory(targetValue);
          Get.to(
            () => ProductsCollectionScreen(
              products: product,
              categorieName: targetValue,
            ),
            transition: Transition.rightToLeftWithFade,
          );
        } else if (targetScreen == 'productByStore') {}
      }
    } catch (e) {
      MySnackBar.showError(title: "Oh Snap!", message: e.toString());
    } finally {
      isNavigating(false);
    }
  }
}
