import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:tree_blazz_01/data/models/products.dart';
import 'package:tree_blazz_01/features/shop/cart/controller/cart_controller.dart';
import 'package:tree_blazz_01/features/shop/stores/view/widgets/store_rating_bar.dart';
import 'package:tree_blazz_01/features/static/navigation%20menu/controller/navigation_menu_controller.dart';
import 'package:tree_blazz_01/features/static/navigation%20menu/view/navigation_menu.dart';
import 'package:tree_blazz_01/utils/comman/my_button.dart';
import 'package:tree_blazz_01/utils/comman/image/app_cache_image.dart';
import 'package:tree_blazz_01/utils/constant/app_colors.dart';
import 'package:tree_blazz_01/utils/utils.dart';

import '../../../../../utils/comman/my_text.dart';

class AddToCartBottomSheet extends StatelessWidget {
  final NewProductModel product;
  final bool? isSinglePop;
  const AddToCartBottomSheet({
    super.key,
    required this.product,
    this.isSinglePop = false,
  });

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(CartController());
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    return Container(
      width: width,
      padding: EdgeInsets.symmetric(horizontal: width * 0.06),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(width * 0.1),
          topRight: Radius.circular(width * 0.1),
        ),
      ),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            SizedBox(height: height * 0.035),
            // -- Heading with close button
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                SizedBox(width: width * 0.05),
                MyTextPoppines(
                  text: "Choose Amount",
                  fontSize: width * 0.05,
                  fontWeight: FontWeight.w600,
                ),
                InkWell(
                  onTap: () => Navigator.of(context).pop(),
                  child: CircleAvatar(
                    radius: width * 0.035,
                    backgroundColor: AppColor.redColor.withValues(alpha: 0.1),
                    child: Icon(
                      CupertinoIcons.xmark,
                      size: width * 0.04,
                      color: AppColor.redColor,
                    ),
                  ),
                )
              ],
            ),
            SizedBox(height: height * 0.020),
            // Product Details Card
            _ProductCard(product: product),
            SizedBox(height: height * 0.03),
            // Total Amount for the product
            Container(
              padding: EdgeInsets.symmetric(
                horizontal: width * 0.06,
                vertical: height * 0.015,
              ),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(width * 0.006),
                color: AppColor.greyColor.withValues(alpha: 0.35),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  MyTextPoppines(
                    text: " Amount",
                    fontSize: width * 0.045,
                    fontWeight: FontWeight.w500,
                  ),
                  Obx(() {
                    final productQuantityInCart =
                        controller.getProductQuantityInCart(product.id);
                    return MyTextPoppines(
                      text: "\$ ${(product.price * productQuantityInCart)}",
                      fontSize: width * 0.045,
                      fontWeight: FontWeight.w600,
                      color: AppColor.redColor,
                    );
                  })
                ],
              ),
            ),
            SizedBox(height: height * 0.015),
            // Add to Cart button
            Obx(
              () {
                final productQuantityInCart =
                    controller.getProductQuantityInCart(product.id);
                final isProductInCart = productQuantityInCart == 0;
                return CustomButton(
                    text: isProductInCart ? "Add to Cart" : "Go to Cart",
                    fontSize: width * 0.045,
                    vspacing: height * 0.018,
                    buttonColor:
                        isProductInCart ? AppColor.redColor : AppColor.green,
                    onTap: isProductInCart
                        ? () {
                            controller.addOneToCart(controller
                                .convertProductToCartItem(product, 1));
                          }
                        : () {
                            Get.delete<NavigationMenuController>();
                            Get.to(
                                () => const NavigationMenu(selectedIndex: 3));
                            // // check if there is any screen in stack
                            // // if no then pop the bottom sheet and navigate to cart screen
                            // if (isSinglePop!) {
                            //   Get.back();
                            //   NavigationMenuController.instance.onItemTapped(3);
                            //   return;
                            // }
                            // // if yes then delete the NavigationMenuController
                            // else {
                            //   Get.delete<NavigationMenuController>();
                            //   Get.to(
                            //       () => const NavigationMenu(selectedIndex: 3));
                            //   return;
                            // }
                          });
              },
            ),
            SizedBox(height: height * 0.035),
          ],
        ),
      ),
    );
  }
}

class _ProductCard extends StatelessWidget {
  final NewProductModel product;
  const _ProductCard({required this.product});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    final rating = Utils.calculateAverageRating(product.ratingReview!);
    return Container(
      width: width * 0.9,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(width * 0.01),
        color: AppColor.scaffoldBg,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Product Image
          ClipRRect(
            borderRadius: BorderRadius.circular(width * 0.01),
            child: AppCacheImage(
              image: product.thumbnailImg,
              height: height * 0.15,
              width: width * 0.3,
              isNetworkImage: true,
            ),
          ),
          SizedBox(width: width * 0.03),

          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: height * 0.006),
              // Product Name
              SizedBox(
                width: width * 0.5,
                child: MyTextPoppines(
                  text: product.name,
                  fontSize: width * 0.04,
                  fontWeight: FontWeight.w500,
                  maxLines: 1,
                ),
              ),
              SizedBox(height: height * 0.006),
              // Store Name
              Row(
                children: [
                  SizedBox(
                    width: width * 0.4,
                    child: MyTextPoppines(
                      text: product.storeName,
                      fontSize: width * 0.032,
                      fontWeight: FontWeight.w500,
                      color: const Color.fromARGB(255, 136, 134, 134),
                      maxLines: 1,
                    ),
                  ),
                  Icon(
                    Iconsax.verify,
                    color: Colors.blue,
                    size: width * 0.03,
                  )
                ],
              ),
              SizedBox(height: height * 0.01),
              // Product Rating
              ShowRatingBar(
                ratingVal: rating.toInt(),
                title: "$rating Rating",
                fontSize: width * 0.03,
                iconSize: width * 0.04,
                fontColor: AppColor.black.withValues(alpha: 0.6),
              ),
              SizedBox(height: height * 0.015),
              Row(
                children: [
                  MyTextPoppines(
                    text: "\$ ${product.price}",
                    fontSize: width * 0.045,
                    fontWeight: FontWeight.w600,
                    color: AppColor.redColor,
                  ),
                  SizedBox(width: width * 0.18),
                  IncDecButton(product: product),
                ],
              ),
            ],
          )
        ],
      ),
    );
  }
}

class IncDecButton extends StatelessWidget {
  final NewProductModel product;
  const IncDecButton({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final controller = CartController.instance;

    return Row(
      children: [
        InkWell(
          onTap: () {
            final cartItem = controller.convertProductToCartItem(product, 1);
            controller.removeOneFromCart(cartItem);
          },
          child: CircleAvatar(
            radius: width * 0.022,
            backgroundColor: AppColor.redColor.withValues(alpha: 0.1),
            child: Icon(
              Icons.remove,
              size: width * 0.032,
              color: AppColor.redColor,
            ),
          ),
        ),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: width * 0.024),
          child: Obx(
            () {
              final productQuantityInCart =
                  controller.getProductQuantityInCart(product.id);
              return MyTextPoppines(
                text: productQuantityInCart.toString(),
                fontSize: width * 0.045,
                color: AppColor.redColor,
                fontWeight: FontWeight.w600,
              );
            },
          ),
        ),
        InkWell(
          onTap: () {
            final cartItem = controller.convertProductToCartItem(product, 1);
            controller.addOneToCart(cartItem);
          },
          child: CircleAvatar(
            radius: width * 0.022,
            backgroundColor: AppColor.redColor,
            child: Icon(
              Icons.add,
              size: width * 0.032,
              color: AppColor.white,
            ),
          ),
        ),
        SizedBox(width: width * 0.05),
      ],
    );
  }
}
