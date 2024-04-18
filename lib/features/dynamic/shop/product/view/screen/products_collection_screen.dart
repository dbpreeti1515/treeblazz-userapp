import 'package:flutter/material.dart';
import 'package:tree_blazz_01/data/models/products.dart';
import 'package:tree_blazz_01/utils/constant/app_colors.dart';
import 'package:tree_blazz_01/utils/comman/my_appbar.dart';
import 'package:tree_blazz_01/utils/constant/app_images.dart';

import '../../../../../../utils/comman/my_text.dart';
import '../widget/product_collections_product_card_widget.dart';

class ProductsCollectionScreen extends StatelessWidget {
  static const String routeName = '/products';
  final String categorieName;
  final List<NewProductModel>? products;
  const ProductsCollectionScreen({
    super.key,
    required this.categorieName,
    this.products,
  });

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    return Scaffold(
      backgroundColor: AppColor.scaffoldBg,
      appBar: MyAppBar(text: categorieName),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: width * 0.065),
        child: Column(
          children: [
            products != null
                ? Expanded(
                    child: GridView.builder(
                      padding: EdgeInsets.zero,
                      physics: const BouncingScrollPhysics(),
                      itemCount: products!.length,
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        crossAxisSpacing: width * 0.04,
                        mainAxisSpacing: height * 0.015,
                        childAspectRatio: height * 0.0009,
                      ),
                      itemBuilder: (context, index) {
                        return ProductsCollectionProductCard(
                          product: products![index],
                        );
                      },
                    ),
                  )
                : Column(
                    children: [
                      SizedBox(height: height * 0.16),
                      Image.asset(
                        AppImages.emptyBox,
                        height: height * 0.4,
                        width: width,
                      ),
                      SizedBox(height: height * 0.005),
                      MyTextPoppines(
                        text: "No Product Found!",
                        fontSize: width * 0.032,
                        fontWeight: FontWeight.w600,
                        color: AppColor.black,
                      ),
                      SizedBox(height: height * 0.005),
                      MyTextPoppines(
                        text:
                            "At the moment there are no products found. Please check back later.",
                        fontSize: width * 0.028,
                        fontWeight: FontWeight.w500,
                        color: AppColor.black.withOpacity(0.6),
                        textAlign: TextAlign.center,
                        height: 1.5,
                      ),
                    ],
                  ),
          ],
        ),
      ),
    );
  }
}
