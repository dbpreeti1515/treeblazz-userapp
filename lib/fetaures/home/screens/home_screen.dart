import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:tree_blazz_01/res/comman/app_colors.dart';
import 'package:tree_blazz_01/res/comman/my_text.dart';
import 'package:tree_blazz_01/utils/extensions/extensions.dart';

import '../widgets/home_ads_banner_widget.dart';
import '../widgets/home_appbar.dart';
import '../widgets/home_carousel_img_widget.dart';
import '../widgets/home_categories.dart';
import '../widgets/home_featured_deals_widget.dart';
import '../widgets/home_popular_product_widget.dart';
import '../../search/widget/search_textfeild.dart';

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
              InkWell(
                onTap: () => context.pushNamedRoute("/search"),
                child: Container(
                  padding: EdgeInsets.symmetric(
                      vertical: height * 0.02, horizontal: width * 0.02),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(width * 0.04),
                    color: const Color.fromARGB(255, 244, 245, 247),
                  ),
                  child: Row(
                    children: [
                      Icon(
                        CupertinoIcons.search,
                        size: width * 0.055,
                        color: AppColor.greyColor,
                      ),
                      SizedBox(width: width * 0.03),
                      MyTextPoppines(
                        text: "Search for popular products and stores",
                        fontSize: width * 0.035,
                        fontWeight: FontWeight.w600,
                        color: AppColor.greyColor,
                      )
                    ],
                  ),
                ),
              ),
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
