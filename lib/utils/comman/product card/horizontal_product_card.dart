import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:get/get.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:tree_blazz_01/data/models/products.dart';
import 'package:tree_blazz_01/features/shop/cart/controller/cart_controller.dart';
import 'package:tree_blazz_01/features/shop/cart/view/widgets/add_to_cart_bottom_sheet.dart';
import 'package:tree_blazz_01/features/shop/favorite/view/widgets/app_favorite_icon.dart';
import 'package:tree_blazz_01/features/shop/product/controller/product_controller.dart';
import 'package:tree_blazz_01/utils/comman/image/app_cache_image.dart';
import 'package:tree_blazz_01/utils/constant/app_colors.dart';

import '../my_text.dart';

class HorizontalProductCard extends StatelessWidget {
  final NewProductModel product;
  final Color? backgorundColor;
  const HorizontalProductCard({
    super.key,
    required this.product,
    this.backgorundColor,
  });

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    final controller = ProductController.instance;
    final cartController = CartController.instance;

    return GestureDetector(
      onTap: () => controller.goToProductDetail(product),
      child: Container(
        margin: EdgeInsets.symmetric(vertical: height * 0.01),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(width * 0.02),
          color: backgorundColor ?? AppColor.scaffoldBg,
        ),
        child: Row(
          children: [
            // Product Img
            ClipRRect(
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(width * 0.02),
                bottomLeft: Radius.circular(width * 0.02),
              ),
              child: Stack(
                children: [
                  AppCacheImage(
                    image: product.thumbnailImg,
                    height: height * 0.15,
                    width: width * 0.32,
                    isNetworkImage: true,
                  ),
                  Positioned(
                    top: height * 0.01,
                    left: width * 0.02,
                    child: AppFavoriteIcon(
                      productId: product.id,
                      iconSize: width * 0.04,
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(width: width * 0.02),
            // Product Details
            Expanded(
              child: Padding(
                padding: EdgeInsets.symmetric(vertical: height * 0.01),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // -- Product Store Name
                    Row(
                      children: [
                        MyTextPoppines(
                          text: product.storeName.split(" ")[0],
                          fontSize: width * 0.032,
                          fontWeight: FontWeight.w500,
                          color: AppColor.greyColor,
                          maxLines: 1,
                        ),
                        SizedBox(width: width * 0.02),
                        Icon(
                          Iconsax.verify,
                          color: Colors.blue,
                          size: width * 0.032,
                        )
                      ],
                    ),
                    SizedBox(height: height * 0.01),
                    // -- Product Name
                    SizedBox(
                      width: width * 0.7,
                      child: MyTextPoppines(
                        text: product.name,
                        fontSize: width * 0.035,
                        fontWeight: FontWeight.w600,
                        maxLines: 1,
                      ),
                    ),
                    SizedBox(height: height * 0.01),
                    // -- Rating
                    Row(
                      children: [
                        RatingBarIndicator(
                          itemCount: 5,
                          itemSize: width * 0.03,
                          rating: 5,
                          itemPadding: EdgeInsets.only(right: width * 0.004),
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
                    // -- Price
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Row(
                            children: [
                              MyTextPoppines(
                                text: "\$${product.price.toStringAsFixed(0)}",
                                fontSize: width * 0.031,
                                fontWeight: FontWeight.w400,
                                color: AppColor.greyColor.withValues(alpha: 0.6),
                                textDecoration: TextDecoration.lineThrough,
                              ),
                              SizedBox(width: width * 0.015),
                              MyTextPoppines(
                                text: "\$${product.salePrice.toStringAsFixed(0)}",
                                fontSize: width * 0.036,
                                fontWeight: FontWeight.w600,
                                color: AppColor.redColor,
                              ),
                            ],
                          ),
                        ),
                        Obx(
                          () {
                            final productQuantityInCart = cartController
                                .getProductQuantityInCart(product.id);
                            if (product.availableQuantity == 0) {
                              return Container(
                                padding: EdgeInsets.symmetric(
                                  horizontal: width * 0.02,
                                  vertical: height * 0.01,
                                ),
                                color: const Color.fromARGB(255, 22, 22, 22),
                                child: Center(
                                  child: MyTextPoppines(
                                    fontSize: width * 0.024,
                                    fontWeight: FontWeight.w600,
                                    text: "OUT OF STOCK",
                                    color: AppColor.white,
                                  ),
                                ),
                              );
                            }
                            if (productQuantityInCart == 0) {
                              return InkWell(
                                onTap: () {
                                  final cartItem = cartController
                                      .convertProductToCartItem(product, 1);
                                  cartController.addOneToCart(cartItem);
                                },
                                child: Container(
                                  height: height * 0.04,
                                  width: width * 0.2,
                                  decoration: BoxDecoration(
                                    borderRadius:
                                        BorderRadius.circular(width * 0.02),
                                    color: const Color.fromARGB(
                                        255, 253, 238, 240),
                                    border: Border.all(
                                      color: const Color.fromARGB(
                                              255, 255, 86, 105)
                                          .withValues(alpha: 0.5),
                                      width: 1.5,
                                    ),
                                  ),
                                  child: Center(
                                    child: MyTextPoppines(
                                      fontSize: width * 0.03,
                                      fontWeight: FontWeight.w600,
                                      text: "ADD",
                                      color: AppColor.redColor,
                                    ),
                                  ),
                                ),
                              );
                            } else {
                              return IncDecButton(product: product);
                            }
                          },
                        ),
                      ],
                    )
                  ],
                ),
              ),
            ),
            SizedBox(width: width * 0.03),
          ],
        ),
      ),
    );
  }
}


// class IncDecProductButton extends StatelessWidget {
//   const IncDecProductButton({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return ;
//   }
// }