import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tree_blazz_01/data/models/products.dart';
import 'package:tree_blazz_01/features/shop/cart/controller/cart_controller.dart';
import 'package:tree_blazz_01/features/static/navigation%20menu/controller/navigation_menu_controller.dart';
import 'package:tree_blazz_01/features/static/navigation%20menu/view/navigation_menu.dart';
import 'package:tree_blazz_01/utils/comman/buttons/circular_icon_button.dart';
import 'package:tree_blazz_01/utils/comman/my_text.dart';

import '../../../../../utils/comman/my_button.dart';
import '../../../../../utils/constant/app_colors.dart';

class ProductDetaileBottomBar extends StatelessWidget {
  final NewProductModel product;
  const ProductDetaileBottomBar({
    super.key,
    required this.product,
  });

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    final controller = CartController.instance;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      controller.updateAlreadtAddedProductCount(product);
    });

    return Container(
      width: width,
      height: height * 0.09,
      color: AppColor.containerGreyBg,
      padding: EdgeInsets.symmetric(
        horizontal: width * 0.045,
        vertical: height * 0.012,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              AppCircularIcon(
                iconSize: width * 0.055,
                backgroundColor: AppColor.black.withValues(alpha: 0.2),
                iconColor: AppColor.white,
                icon: Icons.remove,
                onTap: () {
                  controller.productQuantityInCart.value < 1
                      ? null
                      : controller.productQuantityInCart.value -= 1;
                  final cartItem =
                      controller.convertProductToCartItem(product, 1);
                  controller.removeOneFromCart(cartItem);
                },
              ),
              SizedBox(width: width * 0.018),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: width * 0.024),
                child: Obx(
                  () => MyTextPoppines(
                    text: controller.productQuantityInCart.value.toString(),
                    fontSize: width * 0.04,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              SizedBox(width: width * 0.018),
              AppCircularIcon(
                iconSize: width * 0.055,
                backgroundColor: AppColor.redColor,
                iconColor: AppColor.white,
                icon: Icons.add,
                onTap: () {
                  controller.productQuantityInCart.value += 1;
                  final cartItem =
                      controller.convertProductToCartItem(product, 1);
                  controller.addOneToCart(cartItem);
                },
              ),
            ],
          ),
          Obx(
            () => CustomButton(
              text: controller.isProductInCart(product.id)
                  ? "Go to Cart"
                  : "Add to Cart",
              buttonColor: controller.productQuantityInCart.value < 1
                  ? AppColor.greyColor.withValues(alpha: 0.5)
                  : controller.isProductInCart(product.id)
                      ? AppColor.green
                      : AppColor.redColor,
              fontSize: width * 0.038,
              vspacing: height * 0.01,
              hspacing: width * 0.1,
              onTap: controller.isProductInCart(product.id)
                  ? () {
                      Get.delete<NavigationMenuController>();
                      Get.to(() => const NavigationMenu(selectedIndex: 3));
                    }
                  : controller.productQuantityInCart.value < 1
                      ? () {}
                      : () => controller.addToCart(product),
            ),
          )
        ],
      ),
    );
  }
}
