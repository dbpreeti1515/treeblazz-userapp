import 'package:flutter/material.dart';
import 'package:tree_blazz_01/data/models/products.dart';
import 'package:tree_blazz_01/utils/comman/my_appbar.dart';
import 'package:tree_blazz_01/utils/comman/product%20card/horizontal_product_card.dart';
import 'package:tree_blazz_01/utils/comman/widgets/no_item_found.dart';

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
                  )
                : const NoItemsFound(),
          ],
        ),
      ),
    );
  }
}
