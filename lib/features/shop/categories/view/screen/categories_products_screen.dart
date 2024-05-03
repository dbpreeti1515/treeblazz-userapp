import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tree_blazz_01/features/shop/categories/controller/category_controller.dart';
import 'package:tree_blazz_01/utils/comman/my_appbar.dart';
import 'package:tree_blazz_01/utils/comman/product%20card/horizontal_product_card.dart';
import 'package:tree_blazz_01/utils/comman/widgets/no_item_found.dart';
import 'package:tree_blazz_01/utils/loaders/shimmer/horizontal_product_card_shimmer.dart';

class CategoryProductCollectionScreen extends StatelessWidget {
  final String categorieName;
  const CategoryProductCollectionScreen({
    super.key,
    required this.categorieName,
  });

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final controller = CategoryController.instance;

    return Scaffold(
      appBar: MyAppBar(text: categorieName),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: width * 0.065),
        child: Column(
          children: [
            Obx(() {
              final products = controller.categoryProducts;
              if (controller.isLoading.value) {
                return ListView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: 3,
                  itemBuilder: (context, index) {
                    return const HorizontalProductCardShimmer();
                  },
                );
              } else if (products.isEmpty) {
                return const NoItemsFound();
              } else {
                return Expanded(
                  child: ListView.builder(
                    shrinkWrap: true,
                    physics: const BouncingScrollPhysics(),
                    itemCount: products.length,
                    itemBuilder: (context, index) {
                      return HorizontalProductCard(
                        product: products[index],
                      );
                    },
                  ),
                );
              }
            }),
          ],
        ),
      ),
    );
  }
}
