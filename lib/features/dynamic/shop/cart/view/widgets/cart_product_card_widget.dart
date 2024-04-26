import 'package:flutter/material.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:tree_blazz_01/data/models/cart_item_model.dart';
import 'package:tree_blazz_01/features/dynamic/shop/cart/controller/cart_controller.dart';
import 'package:tree_blazz_01/features/dynamic/shop/favorite/view/widgets/app_favorite_icon.dart';
import 'package:tree_blazz_01/utils/comman/widgets/app_cache_image.dart';
import 'package:tree_blazz_01/utils/constant/app_colors.dart';

import '../../../../../../utils/comman/my_text.dart';

class CartItemsCard extends StatelessWidget {
  final CartItemModel cartItem;
  const CartItemsCard({
    super.key,
    required this.cartItem,
  });

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    final controller = CartController.instance;
    return GestureDetector(
      onTap: () => controller.goToProductDetailePage(cartItem.product.id),
      child: Container(
        margin: EdgeInsets.symmetric(vertical: height * 0.006),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(width * 0.02),
          color: AppColor.scaffoldBg,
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
                    image: cartItem.product.thumbnailImg,
                    height: height * 0.15,
                    width: width * 0.32,
                    isNetworkImage: true,
                  ),
                  Positioned(
                    top: height * 0.01,
                    left: width * 0.02,
                    child: AppFavoriteIcon(
                      productId: cartItem.product.id,
                      iconSize: width * 0.04,
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(width: width * 0.04),
            // Product Details
            Expanded(
              child: Padding(
                padding: EdgeInsets.symmetric(vertical: height * 0.01),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        SizedBox(
                          width: width * 0.4,
                          child: MyTextPoppines(
                            text: cartItem.product.storeName,
                            fontSize: width * 0.036,
                            fontWeight: FontWeight.w500,
                            color: const Color.fromARGB(255, 136, 134, 134),
                            maxLines: 1,
                          ),
                        ),
                        Icon(
                          Iconsax.verify,
                          color: Colors.blue,
                          size: width * 0.035,
                        )
                      ],
                    ),
                    SizedBox(height: height * 0.01),
                    SizedBox(
                      width: width * 0.4,
                      height: height * 0.04,
                      child: MyTextPoppines(
                        text: cartItem.product.name,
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
                        CartProductQuanitiyWithIncAndDecButton(
                          item: cartItem,
                          add: () => controller.addOneToCart(cartItem),
                          remove: () => controller.removeOneFromCart(cartItem),
                        ),
                        MyTextPoppines(
                          text:
                              "\$ ${(cartItem.quantity * cartItem.product.price).toStringAsFixed(1)}",
                          fontSize: width * 0.04,
                          fontWeight: FontWeight.w600,
                        )
                      ],
                    )
                  ],
                ),
              ),
            ),
            SizedBox(width: width * 0.04),
          ],
        ),
      ),
    );
  }
}

class CartProductQuanitiyWithIncAndDecButton extends StatelessWidget {
  final CartItemModel item;
  final VoidCallback add, remove;
  const CartProductQuanitiyWithIncAndDecButton({
    super.key,
    required this.item,
    required this.add,
    required this.remove,
  });

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    return Row(
      children: [
        InkWell(
          onTap: remove,
          child: CircleAvatar(
            radius: width * 0.035,
            backgroundColor: AppColor.transparent,
            child: CircleAvatar(
              radius: width * 0.022,
              backgroundColor: AppColor.redColor.withOpacity(0.1),
              child: Icon(
                Icons.remove,
                size: width * 0.032,
                color: AppColor.redColor,
              ),
            ),
          ),
        ),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: width * 0.01),
          child: MyTextPoppines(
            text: item.quantity.toString(),
            fontSize: width * 0.045,
            color: AppColor.redColor,
            fontWeight: FontWeight.w600,
          ),
        ),
        InkWell(
          onTap: add,
          child: CircleAvatar(
            radius: width * 0.035,
            backgroundColor: AppColor.transparent,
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
        ),
        SizedBox(width: width * 0.05),
      ],
    );
  }
}
