import 'package:flutter/material.dart';
import 'package:tree_blazz_01/res/comman/app_colors.dart';

import '../widgets/home_ads_banner_widget.dart';
import '../widgets/home_appbar.dart';
import '../widgets/home_carousel_img_widget.dart';
import '../widgets/home_categories.dart';
import '../widgets/home_featured_deals_widget.dart';
import '../widgets/home_popular_product_widget.dart';
import '../widgets/home_search_textfeild.dart';

class HomeScreen extends StatelessWidget {
  static const String routeName = '/home';
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    TextEditingController controller = TextEditingController();
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    final spacing = SizedBox(height: height * 0.035);
    return Scaffold(
      backgroundColor: AppColor.white,
      appBar: const HomeAppBar(),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(
            vertical: height * 0.03,
            horizontal: width * 0.045,
          ),
          child: Column(
            children: [
              HomeTextFeild(controller: controller),
              spacing,
              const HomeCarouselImgs(),
              spacing,
              const HomeFeaturedDeals(),
              spacing,
              const HomeCategories(),
              spacing,
              const HomeAdsBanner(),
              spacing,
              const HomePopularProducts(),
            ],
          ),
        ),
      ),
    );
  }
}
