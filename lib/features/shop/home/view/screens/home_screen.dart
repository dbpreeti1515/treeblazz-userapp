import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tree_blazz_01/features/shop/product/controller/product_controller.dart';
import 'package:tree_blazz_01/features/shop/stores/controller/store_controller.dart';
import 'package:tree_blazz_01/utils/comman/my_text.dart';
import 'package:tree_blazz_01/utils/constant/app_colors.dart';
import 'package:tree_blazz_01/utils/extensions/extensions.dart';

import '../widgets/home_appbar.dart';
import '../widgets/home_categories.dart';
import '../widgets/home_featured_deals_widget.dart';
import '../widgets/home_popular_store_widget.dart';
import '../widgets/home_promo_banners.dart';
import '../widgets/home_popular_product_widget.dart';

class HomeScreen extends StatelessWidget {
  static const String routeName = '/home';
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    final spacing = SizedBox(height: height * 0.035);
    final controller = Get.find<ProductController>();
    final storeController = Get.put(StoreController());

    return Scaffold(
      body: RefreshIndicator(
        color: Colors.black,
        backgroundColor: AppColor.white,
        onRefresh: () async {
          controller.fetchFeaturedProducts();
          controller.fetchPopularProducts();
          storeController.fetchStores();
        },
        child: NestedScrollView(
          floatHeaderSlivers: true,
          headerSliverBuilder: (_, bool i) =>
              [HomeAppBar(innerBoxIsScrolled: i)],
          body: Padding(
            padding: EdgeInsets.symmetric(
              vertical: height * 0.01,
              horizontal: width * 0.045,
            ),
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  SizedBox(height: height * 0.02),
                  // search bar
                  InkWell(
                    onTap: () => context.pushNamedRoute("/search"),
                    child: Container(
                      padding: EdgeInsets.symmetric(
                        vertical: height * 0.02,
                        horizontal: width * 0.02,
                      ),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(width * 0.04),
                        color: const Color.fromARGB(255, 244, 245, 247),
                      ),
                      child: Row(
                        children: [
                          Icon(
                            CupertinoIcons.search,
                            size: width * 0.06,
                            color: AppColor.greyColor,
                          ),
                          SizedBox(width: width * 0.02),
                          MyTextSansPro(
                            text: "Search for products and stores",
                            fontSize: width * 0.038,
                            fontWeight: FontWeight.w600,
                            color: AppColor.greyColor,
                          )
                        ],
                      ),
                    ),
                  ),
                  spacing,
                  const HomePromoBanners(),
                  spacing,
                  const HomeFeaturedDeals(),
                  spacing,
                  const HomeCategories(),
                  // spacing,
                  // const HomeAdsBanner(),
                  spacing,
                  const HomePopularStore(),
                  // spacing,
                  // const HomePopularProducts(),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
