import 'package:flutter/material.dart';
import 'package:tree_blazz_01/utils/constant/app_colors.dart';
import 'package:tree_blazz_01/utils/comman/my_appbar.dart';

import '../widget/product_collections_product_card_widget.dart';

class ProductsCollectionScreen extends StatelessWidget {
  static const String routeName = '/products';
  final String categorieName;
  final String categorieImg;
  const ProductsCollectionScreen({
    super.key,
    required this.categorieName,
    required this.categorieImg,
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
            Expanded(
              child: GridView.builder(
                padding: EdgeInsets.zero,
                physics: const BouncingScrollPhysics(),
                itemCount: 20,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: width * 0.04,
                  mainAxisSpacing: height * 0.015,
                  childAspectRatio: height * 0.001,
                ),
                itemBuilder: (context, index) {
                  return ProductsCollectionProductCard(
                    img: categorieImg,
                  );
                },
              ),
            )
          ],
        ),
      ),
    );
  }
}
