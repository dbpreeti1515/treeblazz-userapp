import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tree_blazz_01/features/shop/product/controller/product_controller.dart';
import 'package:tree_blazz_01/features/shop/product/view/screen/products_collection_screen.dart';
import 'package:tree_blazz_01/utils/comman/my_text.dart';
import 'package:tree_blazz_01/utils/comman/product%20card/vertical_product_card.dart';
import 'package:tree_blazz_01/utils/comman/image/app_cache_image.dart';
import 'package:tree_blazz_01/utils/comman/widgets/no_item_found.dart';
import 'package:tree_blazz_01/utils/constant/app_colors.dart';
import 'package:tree_blazz_01/utils/extensions/extensions.dart';
import 'package:tree_blazz_01/utils/helper/fading_listview.dart';
import 'package:tree_blazz_01/utils/loaders/shimmer/vertical_product_card_shimmer.dart';

import '../../../../../data/models/products.dart';

class HomeFeaturedDeals extends StatelessWidget {
  const HomeFeaturedDeals({super.key});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    final controller = ProductController.instance;

    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            MyTextSansPro(
              text: "Featured Deals",
              fontSize: width * 0.045,
              fontWeight: FontWeight.w600,
            ),
            InkWell(
              onTap: () {
                Navigator.of(context).pushScreen(
                  ProductsCollectionScreen(
                    categorieName: "Featured Deals",
                    products: controller.fetauredProduct,
                  ),
                );
              },
              child: MyTextPoppines(
                text: "See All",
                fontSize: width * 0.03,
              ),
            ),
          ],
        ),
        SizedBox(height: height * 0.02),
        Obx(
          () {
            if (controller.isFeatureProductLoading) {
              return SizedBox(
                height: height * 0.38,
                child: ListView.builder(
                  itemCount: 2,
                  scrollDirection: Axis.horizontal,
                  physics: const NeverScrollableScrollPhysics(),
                  itemBuilder: (context, index) {
                    return const VerticalProductCardShimmer();
                  },
                ),
              );
            } else if (controller.fetauredProduct.isEmpty) {
              return NoItemsFound(
                spacing: height * 0.02,
                imgSize: width * 0.2,
                spacingBWItems: height * 0.02,
                title: "No Featured Deals Found",
                subTitle: "",
                onTap: () => controller.fetchFeaturedProducts(),
              );
            } else {
              return SizedBox(
                height: height * 0.38,
                child: FadingListView(
                  child: ListView.builder(
                    shrinkWrap: true,
                    itemCount: controller.fetauredProduct.length,
                    scrollDirection: Axis.horizontal,
                    itemBuilder: (context, index) {
                      final product = controller.fetauredProduct[index];
                      return VerticalProductCard(product: product);
                    },
                  ),
                ),
              );
            }
          },
        )
      ],
    );
  }
}

class FeaturedDealsContainer extends StatelessWidget {
  final NewProductModel products;
  const FeaturedDealsContainer({
    super.key,
    required this.products,
  });

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    final controller = ProductController.instance;

    return GestureDetector(
      onTap: () => controller.goToProductDetail(products),
      child: Container(
        width: width * 0.6,
        margin: EdgeInsets.only(right: width * 0.05),
        padding: EdgeInsets.symmetric(
          vertical: height * 0.01,
          horizontal: width * 0.03,
        ),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(width * 0.015),
          border: Border.all(color: AppColor.greyColor.withValues(alpha: 0.3)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AppCacheImage(
              width: width,
              height: height * 0.15,
              image: products.thumbnailImg,
              isNetworkImage: products.thumbnailImg.isNotEmpty,
              fit: BoxFit.contain,
            ),
            SizedBox(height: height * 0.015),
            MyTextSansPro(
              text: products.category.name,
              fontSize: width * 0.038,
              fontWeight: FontWeight.w500,
              color: AppColor.redColor,
            ),
            SizedBox(height: height * 0.008),
            SizedBox(
              height: height * 0.06,
              width: width * 0.4,
              child: MyTextSansPro(
                text: products.description,
                fontSize: width * 0.042,
                fontWeight: FontWeight.w500,
                maxLines: 2,
              ),
            ),
            SizedBox(height: height * 0.008),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    products.price.toString().priceRow(width * 0.055),
                    SizedBox(width: width * 0.01),
                    // MyTextPoppines(
                    //   text: "20g",
                    //   fontSize: width * 0.03,
                    //   fontWeight: FontWeight.w600,
                    // ),
                    SizedBox(width: width * 0.02),
                    MyTextPoppines(
                      text: products.salePrice.toString(),
                      fontSize: width * 0.04,
                      fontWeight: FontWeight.w500,
                      color: AppColor.greyColor,
                      textDecoration: TextDecoration.lineThrough,
                    ),
                  ],
                ),
                Row(
                  children: [
                    Icon(
                      CupertinoIcons.star_fill,
                      color: AppColor.golden,
                      size: width * 0.035,
                    ),
                    SizedBox(width: width * 0.01),
                    MyTextPoppines(
                      text: "5",
                      fontSize: width * 0.038,
                      fontWeight: FontWeight.w500,
                    ),
                  ],
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}
