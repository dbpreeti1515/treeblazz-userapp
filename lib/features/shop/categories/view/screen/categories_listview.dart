import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tree_blazz_01/features/shop/categories/controller/category_controller.dart';
import 'package:tree_blazz_01/utils/comman/my_text.dart';
import 'package:tree_blazz_01/utils/comman/image/app_cache_image.dart';
import 'package:tree_blazz_01/utils/constant/app_colors.dart';

class CategoriesListView extends StatelessWidget {
  const CategoriesListView({super.key});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    final controller = Get.put(CategoryController());
    final categories = controller.categories;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(Icons.search, size: width * 0.06, color: AppColor.black),
            SizedBox(width: width * 0.02),
            MyTextPoppines(
              text: "Browse Categories",
              fontSize: width * 0.04,
              fontWeight: FontWeight.w600,
            ),
          ],
        ),
        SizedBox(height: height * 0.025),
        Obx(
          () {
            return SizedBox(
              width: width,
              child: ListView.builder(
                shrinkWrap: true,
                padding: EdgeInsets.zero,
                physics: const BouncingScrollPhysics(),
                itemCount: categories.length,
                itemBuilder: (context, index) {
                  final category = categories[index];
                  final isLoading = controller.activeIndex == index &&
                      controller.isLoading.value;
                  return Padding(
                    padding: EdgeInsets.only(right: width * 0.03),
                    child: ListViewCategorieCard(
                      categoriesName: !isLoading ? category.name : "Loading...",
                      image: category.image,
                      onTap: () =>
                          controller.showProductsBasedOnCategory(index),
                    ),
                  );
                },
              ),
            );
          },
        )
      ],
    );
  }
}

class ListViewCategorieCard extends StatelessWidget {
  final String categoriesName;
  final String image;
  final VoidCallback onTap;
  const ListViewCategorieCard({
    super.key,
    required this.categoriesName,
    required this.image,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    return GestureDetector(
      onTap: onTap,
      child: Padding(
        padding: EdgeInsets.only(bottom: height * 0.02),
        child: Row(
          children: [
            Container(
              width: width * 0.14,
              height: height * 0.07,
              padding: EdgeInsets.all(width * 0.025),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(width * 0.02),
                border: Border.all(
                  width: 0.1,
                  color: AppColor.black.withValues(alpha: 0.8),
                ),
              ),
              child: AppCacheImage(
                image: image,
                isNetworkImage: true,
              ),
            ),
            SizedBox(width: width * 0.04),
            SizedBox(
              width: width * 0.6,
              child: MyTextPoppines(
                text: categoriesName,
                fontSize: width * 0.03,
                fontWeight: FontWeight.w700,
                maxLines: 1,
              ),
            )
          ],
        ),
      ),
    );
  }
}
