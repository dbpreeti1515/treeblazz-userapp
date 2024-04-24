import 'package:flutter/material.dart';
import 'package:tree_blazz_01/data/models/products.dart';
import 'package:tree_blazz_01/features/dynamic/shop/product/controller/product_controller.dart';
import 'package:tree_blazz_01/utils/comman/widgets/app_cache_image.dart';
import 'package:tree_blazz_01/utils/constant/app_colors.dart';
import 'package:tree_blazz_01/utils/extensions/extensions.dart';

import '../../../../../../utils/comman/my_text.dart';

class StoreProductCard extends StatelessWidget {
  final NewProductModel product;
  const StoreProductCard({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    final productController = ProductController.instance;
    return GestureDetector(
      onTap: () => productController.goToProductDetail(product),
      child: Container(
        width: width * 0.65,
        margin: EdgeInsets.all(width * 0.02),
        padding: EdgeInsets.symmetric(
          vertical: height * 0.02,
          horizontal: width * 0.03,
        ),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(width * 0.02),
          color: Colors.white,
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            // Product Img
            AppCacheImage(
              image: product.thumbnailImg,
              width: width * 0.3,
              height: height * 0.12,
              isNetworkImage: true,
            ),
            SizedBox(width: width * 0.03),
            // Product Deatails
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: height * 0.01),
                  MyTextSansPro(
                    text: product.category.name,
                    fontSize: width * 0.038,
                    fontWeight: FontWeight.w500,
                    color: AppColor.redColor,
                  ),
                  SizedBox(height: height * 0.01),
                  SizedBox(
                    width: width * 0.5,
                    //height: height * 0.06,
                    child: MyTextSansPro(
                      text: product.name,
                      fontSize: width * 0.042,
                      fontWeight: FontWeight.w500,
                      maxLines: 1,
                    ),
                  ),
                  SizedBox(height: height * 0.012),
                  // Product Deatails -> Price/Rating
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          product.price.toString().priceRow(width * 0.055),
                          SizedBox(width: width * 0.035),
                          MyTextPoppines(
                            text: "20g",
                            fontSize: width * 0.03,
                            color: AppColor.redColor,
                            fontWeight: FontWeight.w600,
                          ),
                        ],
                      ),
                      Row(
                        children: [
                          Icon(
                            Icons.star,
                            color: Colors.amber,
                            size: width * 0.04,
                          ),
                          SizedBox(width: width * 0.01),
                          MyTextPoppines(
                            text: "5.0",
                            fontSize: width * 0.038,
                            fontWeight: FontWeight.w500,
                          ),
                          SizedBox(width: width * 0.01),
                        ],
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
