import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tree_blazz_01/features/shop/categories/view/screen/categories_listview.dart';
import 'package:tree_blazz_01/features/shop/search/controller/search_controller.dart';
import 'package:tree_blazz_01/features/shop/search/widget/seached_store.dart';
import 'package:tree_blazz_01/features/shop/search/widget/search_featured_products.dart';
import 'package:tree_blazz_01/features/shop/search/widget/search_headline_widget.dart';
import 'package:tree_blazz_01/features/shop/search/widget/search_textfeild.dart';
import 'package:tree_blazz_01/features/shop/search/widget/searched_products.dart';
import 'package:tree_blazz_01/features/shop/stores/view/widgets/featured_store.dart';
import 'package:tree_blazz_01/utils/comman/my_appbar.dart';
import 'package:tree_blazz_01/utils/constant/app_colors.dart';

class SearchScreen extends StatelessWidget {
  static const String routeName = '/search';
  const SearchScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    final controller = Get.put(SearchBarController());
    final spacing = Container(
      height: height * 0.02,
      color: AppColor.scaffoldBg,
    );
    return Scaffold(
      appBar: const MyAppBar(text: "Search"),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(
            vertical: height * 0.01,
            horizontal: width * 0.035,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SearchTextFeild(
                controller: controller.searchController,
                borderColor: AppColor.transparent,
                heading: "Search By Products, Stores And Categories",
                onChanged: (query) => controller.searchQuery.value = query,
              ),
              const SearchHeadline(),
              const ShowSearchProducts(),
              const ShowSearchStores(),
              spacing,
              const SearchFeaturedProducts(),
              spacing,
              const FeaturedStoreListView(),
              SizedBox(height: height * 0.02),
              spacing,
              SizedBox(height: height * 0.02),
              const CategoriesListView(),
              SizedBox(height: height * 0.02),
              spacing,
              SizedBox(height: height * 0.02),
            ],
          ),
        ),
      ),
    );
  }
}
