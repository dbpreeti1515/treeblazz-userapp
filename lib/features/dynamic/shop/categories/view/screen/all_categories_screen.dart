import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:tree_blazz_01/features/dynamic/personalization/edit%20profile/controller/edit_username_controller.dart';
import 'package:tree_blazz_01/features/dynamic/shop/categories/controller/category_controller.dart';
import 'package:tree_blazz_01/features/dynamic/shop/categories/view/widget/category_card_widget.dart';
import 'package:tree_blazz_01/features/dynamic/shop/product/view/screen/products_collection_screen.dart';
import 'package:tree_blazz_01/utils/comman/my_appbar.dart';
import 'package:tree_blazz_01/utils/comman/my_button.dart';
import 'package:tree_blazz_01/utils/comman/my_text.dart';
import 'package:tree_blazz_01/utils/comman/my_textfeild.dart';
import 'package:tree_blazz_01/utils/constant/app_colors.dart';
import 'package:tree_blazz_01/utils/constant/app_text.dart';
import 'package:tree_blazz_01/utils/extensions/extensions.dart';
import 'package:tree_blazz_01/utils/validators/validators.dart';

class AllCategoriesScreen extends StatelessWidget {
  const AllCategoriesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    final controller = CategoryController.instance;
    return Scaffold(
      appBar: const MyAppBar(text: "All Categories"),
      body: Padding(
        padding: EdgeInsets.symmetric(
          vertical: height * 0.01,
          horizontal: width * 0.045,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: height * 0.01),
            // Heading
            MyTextPoppines(
              text: "View All Categories",
              fontSize: width * 0.03,
              fontWeight: FontWeight.w500,
              color: AppColor.greyColor,
            ),
            SizedBox(height: height * 0.02),
            Obx(
              () {
                return SizedBox(
                  width: width,
                  height: height * 0.29,
                  child: GridView.builder(
                    padding: EdgeInsets.zero,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: controller.categories.length,
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 4,
                      mainAxisSpacing: height * 0.01,
                      childAspectRatio: 0.8,
                    ),
                    itemBuilder: (context, index) {
                      final category = controller.categories[index];
                      return CategoryCard(
                        categoriesName: category.name,
                        image: category.image,
                        onTap: () {
                          Navigator.of(context).pushScreen(
                            ProductsCollectionScreen(
                              categorieName: category.name,
                              categorieImg: category.image,
                            ),
                          );
                        },
                      );
                    },
                  ),
                );
              },
            )
          ],
        ),
      ),
    );
  }
}
