import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:tree_blazz_01/data/models/products.dart';
import 'package:tree_blazz_01/features/dynamic/shop/cart/controller/cart_controller.dart';
import 'package:tree_blazz_01/features/dynamic/shop/product/controller/product_controller.dart';
import 'package:tree_blazz_01/features/dynamic/shop/favorite/view/widgets/app_favorite_icon.dart';
import 'package:tree_blazz_01/utils/comman/widgets/app_cache_image.dart';
import 'package:tree_blazz_01/utils/constant/app_colors.dart';
import 'package:tree_blazz_01/utils/extensions/extensions.dart';

import '../../../../../../utils/comman/my_text.dart';
import '../../../cart/view/widgets/add_to_cart_bottom_sheet.dart';

class ProductsCollectionProductCard extends StatelessWidget {
  final NewProductModel product;
  const ProductsCollectionProductCard({
    super.key,
    required this.product,
  });

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    final productController = ProductController.instance;
    return Container(
      width: width * 0.4,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(width * 0.02),
        color: AppColor.white,
      ),
      // padding: EdgeInsets.symmetric(
      //   horizontal: width * 0.02,
      //   vertical: height * 0.01,
      // ),
      child: Column(
        children: [
          Stack(
            children: [
              GestureDetector(
                onTap: () => productController.goToProductDetail(product),
                child: ClipRRect(
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(width * 0.02),
                    topRight: Radius.circular(width * 0.02),
                  ),
                  child: AppCacheImage(
                    width: width,
                    height: height * 0.17,
                    image: product.thumbnailImg,
                    isNetworkImage: true,
                  ),
                ),
              ),
              Positioned(
                right: width * 0.02,
                top: height * 0.01,
                child: AppFavoriteIcon(
                  iconSize: width * 0.05,
                  productId: product.id,
                ),
              ),
            ],
          ),
          SizedBox(height: height * 0.01),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: width * 0.02),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  width: width * 0.3,
                  child: MyTextPoppines(
                    text: product.name,
                    fontSize: width * 0.032,
                    fontWeight: FontWeight.w600,
                    maxLines: 1,
                  ),
                ),
                // SizedBox(height: height * 0.006),
                // MyTextPoppines(
                //   text:
                //       "THC : ${product.thcPercentage} % | CBD : ${product.cbdPercentage} %",
                //   fontSize: width * 0.027,
                //   fontWeight: FontWeight.w500,
                //   color: const Color.fromARGB(255, 136, 134, 134),
                // ),
                SizedBox(height: height * 0.006),
                Row(
                  children: [
                    SizedBox(
                      width: width * 0.2,
                      child: MyTextPoppines(
                        text: product.storeName,
                        fontSize: width * 0.027,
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
                SizedBox(height: height * 0.018),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    MyTextPoppines(
                      text: "\$${product.price}",
                      fontSize: width * 0.042,
                      fontWeight: FontWeight.w600,
                      color: AppColor.redColor,
                    ),
                    // -- Product Add To Cart Button
                    ProductAddToCartButton(product: product),
                  ],
                ),
              ],
            ),
          )
        ],
      ),
    );
  }
}

class ProductAddToCartButton extends StatelessWidget {
  final NewProductModel product;
  const ProductAddToCartButton({
    super.key,
    required this.product,
  });

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    final controller = CartController.instance;

    return InkWell(
      onTap: () {
        showModalBottomSheet(
          context: context,
          builder: (BuildContext context) {
            return AddToCartBottomSheet(product: product);
          },
        );
      },
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(width * 0.005),
          color: AppColor.greyColor.withOpacity(0.25),
        ),
        padding: EdgeInsets.symmetric(
          vertical: height * 0.007,
          horizontal: width * 0.03,
        ),
        child: Row(
          children: [
            Icon(
              Icons.add_shopping_cart_rounded,
              color: AppColor.redColor,
              size: width * 0.04,
            ),
            SizedBox(width: width * 0.01),
            Obx(
              () {
                final productQuantityInCart =
                    controller.getProductQuantityInCart(product.id);
                return MyTextPoppines(
                  text: productQuantityInCart == 0
                      ? "Add"
                      : productQuantityInCart.toString(),
                  fontSize: width * 0.028,
                  fontWeight: FontWeight.w600,
                  color: AppColor.redColor,
                );
              },
            )
          ],
        ),
      ),
    );
  }
}
