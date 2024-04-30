import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:get/get.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:tree_blazz_01/features/shop/favorite/view/widgets/app_favorite_icon.dart';
import 'package:tree_blazz_01/features/shop/product/controller/product_controller.dart';
import 'package:tree_blazz_01/features/shop/product/view/screen/products_collection_screen.dart';
import 'package:tree_blazz_01/utils/comman/my_text.dart';
import 'package:tree_blazz_01/utils/comman/widgets/app_cache_image.dart';
import 'package:tree_blazz_01/utils/constant/app_colors.dart';
import 'package:tree_blazz_01/utils/constant/app_images.dart';
import 'package:tree_blazz_01/utils/extensions/extensions.dart';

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
              fontSize: width * 0.052,
              fontWeight: FontWeight.w600,
            ),
            InkWell(
              onTap: () {
                Navigator.of(context).pushScreen(
                  ProductsCollectionScreen(
                    categorieName: "Flowers",
                    products: controller.fetauredProduct,
                  ),
                );
              },
              child: MyTextPoppines(
                text: "See All",
                fontSize: width * 0.04,
              ),
            ),
          ],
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
                  return FeatureDealProductCard(product: product);
                },
              ),
            );
          },
        )
      ],
    );
  }
}

class FeatureDealProductCard extends StatelessWidget {
  final NewProductModel product;
  const FeatureDealProductCard({
    super.key,
    required this.product,
  });

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    final controller = ProductController.instance;

    return GestureDetector(
      onTap: () => controller.goToProductDetail(product),
      child: Container(
        width: width * 0.42,
        margin: EdgeInsets.only(right: width * 0.05),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // -- Image + Favorite Icon
            SizedBox(
              height: height * 0.26,
              child: Stack(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(width * 0.03),
                    child: AppCacheImage(
                      width: width,
                      height: height * 0.24,
                      image: product.thumbnailImg,
                      isNetworkImage: product.thumbnailImg.isNotEmpty,
                    ),
                  ),
                  Positioned(
                    right: width * 0.02,
                    top: height * 0.01,
                    child: AppFavoriteIcon(
                      backgorundColor: AppColor.white,
                      iconSize: width * 0.044,
                      productId: product.id,
                    ),
                  ),
                ],
              ),
            ),
            // -- Rating
            Row(
              children: [
                RatingBarIndicator(
                  itemCount: 5,
                  itemSize: width * 0.03,
                  rating: 5,
                  itemPadding: EdgeInsets.only(right: width * 0.012),
                  itemBuilder: (context, _) {
                    return const Icon(
                      CupertinoIcons.star_fill,
                      color: Color.fromARGB(255, 255, 167, 34),
                    );
                  },
                ),
                SizedBox(width: width * 0.005),
                MyTextPoppines(
                  text: "(${product.ratingReview!.length})",
                  fontSize: width * 0.024,
                  fontWeight: FontWeight.w500,
                  color: AppColor.black.withOpacity(0.45),
                ),
              ],
            ),
            SizedBox(height: height * 0.005),
            // -- Store Name
            Row(
              children: [
                SizedBox(
                  child: MyTextPoppines(
                    text: product.storeName.split(" ")[0],
                    fontSize: width * 0.03,
                    fontWeight: FontWeight.w500,
                    color: AppColor.greyColor,
                    maxLines: 1,
                  ),
                ),
                SizedBox(width: width * 0.02),
                Icon(
                  Iconsax.verify,
                  color: Colors.blue,
                  size: width * 0.034,
                )
              ],
            ),
            SizedBox(height: height * 0.008),
            // -- Product Name
            SizedBox(
              width: width * 0.3,
              child: MyTextPoppines(
                text: product.name,
                fontSize: width * 0.034,
                fontWeight: FontWeight.w600,
                maxLines: 1,
              ),
            ),
            SizedBox(height: height * 0.01),
            // -- Price
            Row(
              children: [
                MyTextPoppines(
                  text: "\$${product.salePrice.toStringAsFixed(0)}",
                  fontSize: width * 0.032,
                  fontWeight: FontWeight.w500,
                  color: AppColor.greyColor.withOpacity(0.6),
                  textDecoration: TextDecoration.lineThrough,
                ),
                SizedBox(width: width * 0.03),
                MyTextPoppines(
                  text: "\$${product.price.toStringAsFixed(0)}",
                  fontSize: width * 0.036,
                  fontWeight: FontWeight.w600,
                  color: AppColor.redColor,
                ),
              ],
            )
          ],
        ),
      ),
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
          border: Border.all(color: AppColor.greyColor.withOpacity(0.3)),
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
