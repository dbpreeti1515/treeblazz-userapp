import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:tree_blazz_01/data/models/products.dart';
import 'package:tree_blazz_01/features/dynamic/shop/favorite/view/widgets/app_favorite_icon.dart';
import 'package:tree_blazz_01/features/dynamic/shop/product/controller/product_controller.dart';
import 'package:tree_blazz_01/utils/comman/my_button.dart';
import 'package:tree_blazz_01/utils/comman/widgets/app_cache_image.dart';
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
        // padding: EdgeInsets.symmetric(
        //   vertical: height * 0.015,
        //   horizontal: width * 0.04,
        // ),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(width * 0.01),
          color: AppColor.containerGreyBg,
        ),
        child: Row(
          children: [
            // Product Img
            Stack(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(width * 0.02),
                    bottomLeft: Radius.circular(width * 0.02),
                  ),
                  child: AppCacheImage(
                    image: product.thumbnailImg,
                    width: width * 0.3,
                    height: height * 0.12,
                    isNetworkImage: true,
                  ),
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
            // Product Details
            Expanded(
              child: Padding(
                padding: EdgeInsets.symmetric(
                  vertical: height * 0.01,
                  horizontal: width * 0.05,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(height: height * 0.01),
                    // MyTextPoppines(
                    //   text: product.category.name,
                    //   fontSize: width * 0.036,
                    //   fontWeight: FontWeight.w600,
                    //   color: AppColor.redColor,
                    // ),
                    // SizedBox(height: height * 0.008),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        SizedBox(
                          width: width * 0.4,
                          child: MyTextPoppines(
                            text: product.storeName,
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
                    SizedBox(height: height * 0.008),
                    SizedBox(
                      width: width * 0.4,
                      child: MyTextPoppines(
                        text: product.name,
                        fontSize: width * 0.032,
                        fontWeight: FontWeight.w500,
                        maxLines: 2,
                      ),
                    ),
                    SizedBox(height: height * 0.01),
                    // Product Details -> Price/Rating
                    MyTextPoppines(
                      text: "\$ ${product.price.toStringAsFixed(2)}",
                      fontSize: width * 0.04,
                      fontWeight: FontWeight.w600,
                    ),
                    SizedBox(height: height * 0.01),

                    // Row(
                    //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    //   children: [
                    //     // CustomButton(
                    //     //   text: "Add to Cart",
                    //     //   fontSize: width * 0.04,
                    //     //   vspacing: height * 0.01,
                    //     //   hspacing: width * 0.06,
                    //     //   onTap: () {
                    //     //     ToastBar.show(
                    //     //         context, "Product Successfully added to Card");
                    //     //     Navigator.of(context).pop();
                    //     //   },
                    //     // ),
                    //   ],
                    // )
                  ],
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
