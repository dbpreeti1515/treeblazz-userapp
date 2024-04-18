import 'package:flutter/material.dart';
import 'package:tree_blazz_01/data/models/products.dart';
import 'package:tree_blazz_01/features/dynamic/shop/favorite/view/widgets/app_favorite_icon.dart';
import 'package:tree_blazz_01/features/dynamic/shop/product/controller/product_controller.dart';
import 'package:tree_blazz_01/utils/comman/my_button.dart';
import 'package:tree_blazz_01/utils/comman/widgets/app_box_image.dart';
import 'package:tree_blazz_01/utils/constant/app_colors.dart';
import 'package:tree_blazz_01/utils/extensions/extensions.dart';

import '../../../../../../utils/comman/app_toastbar.dart';
import '../../../../../../utils/comman/my_text.dart';

class FavoriteItemCard extends StatelessWidget {
  final NewProductModel product;
  const FavoriteItemCard({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    final productController = ProductController.instance;
    return GestureDetector(
      onTap: () => productController.goToProductDetail(product),
      child: Container(
        margin: EdgeInsets.symmetric(vertical: height * 0.01),
        padding: EdgeInsets.symmetric(
          vertical: height * 0.015,
          horizontal: width * 0.04,
        ),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(width * 0.02),
          color: AppColor.containerGreyBg,
        ),
        child: Row(
          children: [
            // Product Img
            ClipRRect(
              borderRadius: BorderRadius.circular(width * 0.02),
              child: AppCacheImage(
                image: product.thumbnailImg,
                width: width * 0.3,
                height: height * 0.15,
                isNetworkImage: true,
              ),
            ),
            SizedBox(width: width * 0.07),
            // Product Details
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      MyTextPoppines(
                        text: product.category.name,
                        fontSize: width * 0.035,
                        fontWeight: FontWeight.w600,
                        color: AppColor.redColor,
                      ),
                    ],
                  ),
                  SizedBox(height: height * 0.01),
                  SizedBox(
                    width: width * 0.4,
                    child: MyTextPoppines(
                      text: product.name,
                      fontSize: width * 0.032,
                      fontWeight: FontWeight.w500,
                      maxLines: 2,
                    ),
                  ),
                  SizedBox(height: height * 0.018),
                  // Product Details -> Price/Rating
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          product.price.toString().priceRow(width * 0.05),
                          SizedBox(width: width * 0.015),
                          MyTextPoppines(
                            text: "g",
                            fontSize: width * 0.03,
                            color: AppColor.redColor,
                            fontWeight: FontWeight.w600,
                          ),
                        ],
                      ),
                    ],
                  ),
                  SizedBox(height: height * 0.01),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      CustomButton(
                        text: "Add to Cart",
                        fontSize: width * 0.04,
                        vspacing: height * 0.01,
                        hspacing: width * 0.06,
                        onTap: () {
                          ToastBar.show(
                              context, "Product Successfully added to Card");
                          Navigator.of(context).pop();
                        },
                      ),
                      AppFavoriteIcon(
                        iconSize: width * 0.08,
                        productId: product.id,
                      ),
                    ],
                  )
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
