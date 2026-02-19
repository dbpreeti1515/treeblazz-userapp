import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:tree_blazz_01/features/shop/favorite/view/widgets/app_favorite_icon.dart';
import 'package:tree_blazz_01/features/shop/product/controller/product_controller.dart';
import 'package:tree_blazz_01/utils/comman/my_text.dart';
import 'package:tree_blazz_01/utils/comman/image/app_cache_image.dart';
import 'package:tree_blazz_01/utils/constant/app_colors.dart';

import '../../../data/models/products.dart';

class VerticalProductCard extends StatelessWidget {
  final NewProductModel product;
  const VerticalProductCard({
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
              height: height * 0.25,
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
                  color: AppColor.black.withValues(alpha: 0.45),
                ),
              ],
            ),
            SizedBox(height: height * 0.01),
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
                  text: "\$${product.price.toStringAsFixed(0)}",
                  fontSize: width * 0.032,
                  fontWeight: FontWeight.w500,
                  color: AppColor.greyColor.withValues(alpha: 0.6),
                  textDecoration: TextDecoration.lineThrough,
                ),
                SizedBox(width: width * 0.03),
                MyTextPoppines(
                  text: "\$${product.salePrice.toStringAsFixed(0)}",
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
