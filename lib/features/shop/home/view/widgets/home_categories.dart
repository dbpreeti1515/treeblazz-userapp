import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:tree_blazz_01/features/shop/categories/controller/category_controller.dart';
import 'package:tree_blazz_01/features/shop/categories/view/screen/all_categories_screen.dart';
import 'package:tree_blazz_01/features/shop/categories/view/widget/category_card_widget.dart';
import 'package:tree_blazz_01/utils/comman/my_text.dart';
import 'package:tree_blazz_01/utils/comman/widgets/no_item_found.dart';
import 'package:tree_blazz_01/utils/loaders/shimmer/category_card_shimmer.dart';

class HomeCategories extends StatelessWidget {
  const HomeCategories({super.key});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    final controller = Get.put(CategoryController());
    final categories = controller.categories;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        MyTextSansPro(
          text: "Categories",
          fontSize: width * 0.045,
          fontWeight: FontWeight.w600,
        ),
        SizedBox(height: height * 0.02),
        Obx(
          () {
            if (controller.isLoading.value) {
              return SizedBox(
                width: width,
                height: height * 0.29,
                child: GridView.builder(
                  padding: EdgeInsets.zero,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: 8,
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 4,
                    mainAxisSpacing: height * 0.01,
                    childAspectRatio: 0.8,
                  ),
                  itemBuilder: (_, __) => const CategoryCardShimmer(),
                ),
              );
            } else if (controller.categories.isEmpty) {
              return NoItemsFound(
                spacing: height * 0.02,
                imgSize: width * 0.2,
                spacingBWItems: height * 0.02,
                title: "No Categories Found",
                subTitle: "",
                onTap: () => controller.fetchCatgory(),
              );
            } else {
              return SizedBox(
                width: width,
                height: height * 0.29,
                child: GridView.builder(
                  padding: EdgeInsets.zero,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: categories.length <= 8 ? categories.length : 8,
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 4,
                    mainAxisSpacing: height * 0.01,
                    childAspectRatio: 0.8,
                  ),
                  itemBuilder: (context, index) {
                    final category = categories[index];
                    final isLoading = controller.activeIndex == index &&
                        controller.isLoading.value;
                    if (index == 7) {
                      return CategoryCard(
                        categoriesName: "View All",
                        image: "",
                        onTap: () => Get.to(() => const AllCategoriesScreen()),
                      );
                    }
                    return CategoryCard(
                      categoriesName: !isLoading ? category.name : "Loading...",
                      image: category.image,
                      onTap: () =>
                          controller.showProductsBasedOnCategory(index),
                    );
                  },
                ),
              );
            }
          },
        )
      ],
    );
  }
}
