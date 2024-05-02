import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tree_blazz_01/features/shop/home/view/widgets/home_featured_deals_widget.dart';
import 'package:tree_blazz_01/features/shop/product/controller/product_controller.dart';
import 'package:tree_blazz_01/utils/comman/my_text.dart';
import 'package:tree_blazz_01/utils/comman/product%20card/vertical_product_card.dart';

class SearchFeaturedProducts extends StatelessWidget {
  const SearchFeaturedProducts({super.key});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    final controller = ProductController.instance;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(height: height * 0.02),
        MyTextPoppines(
          text: "Featured Products",
          fontSize: width * 0.04,
          fontWeight: FontWeight.w600,
        ),
        SizedBox(height: height * 0.020),
        Obx(
          () {
            return SizedBox(
              height: height * 0.38,
              child: ListView.builder(
                shrinkWrap: true,
                itemCount: controller.fetauredProduct.length,
                scrollDirection: Axis.horizontal,
                itemBuilder: (context, index) {
                  final product = controller.fetauredProduct[index];
                  return VerticalProductCard(product: product);
                },
              ),
            );
          },
        )
      ],
    );
  }
}
