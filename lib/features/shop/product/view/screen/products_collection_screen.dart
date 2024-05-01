import 'package:flutter/material.dart';
import 'package:tree_blazz_01/data/models/products.dart';
import 'package:tree_blazz_01/features/shop/product/view/widget/product_horizontal_card.dart';
import 'package:tree_blazz_01/utils/comman/widgets/no_item_found.dart';
import 'package:tree_blazz_01/utils/constant/app_colors.dart';
import 'package:tree_blazz_01/utils/comman/my_appbar.dart';
import 'package:tree_blazz_01/utils/constant/app_images.dart';

import '../../../../../utils/comman/my_text.dart';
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
      //backgroundColor: AppColor.scaffoldBg,
      appBar: MyAppBar(text: categorieName),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: width * 0.065),
        child: Column(
          children: [
            products != null
                ? Expanded(
                    child: ListView.builder(
                      shrinkWrap: true,
                      physics: const BouncingScrollPhysics(),
                      itemCount: products!.length,
                      itemBuilder: (context, index) {
                        return HorizontalProductCard(
                          product: products![index],
                        );
                      },
                    ),

                    //  GridView.builder(
                    //   padding: EdgeInsets.zero,
                    //   physics: const BouncingScrollPhysics(),
                    //   itemCount: products!.length,
                    //   gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    //     crossAxisCount: 2,
                    //     crossAxisSpacing: width * 0.04,
                    //     mainAxisSpacing: height * 0.015,
                    //     mainAxisExtent: width * 0.58,
                    //     //   childAspectRatio: width * 0.38 / 210,
                    //   ),
                    //   itemBuilder: (context, index) {
                    //     width * 0.4;
                    //     return ProductsCollectionProductCard(
                    //       product: products![index],
                    //     );
                    //   },
                    // ),
                  )
                : const NoItemsFound(),
          ],
        ),
      ),
    );
  }
}
