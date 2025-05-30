// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tree_blazz_01/data/models/products.dart';
import 'package:tree_blazz_01/features/shop/product/controller/product_controller.dart';
import 'package:tree_blazz_01/utils/comman/my_text.dart';
import 'package:tree_blazz_01/utils/constant/app_colors.dart';
import 'package:tree_blazz_01/utils/utils.dart';

class ProductDetaileColumn extends StatelessWidget {
  const ProductDetaileColumn({super.key});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    final controller = ProductController.instance;
    final product = controller.productDetail;
    print(product.price);
    print(product.salePrice);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Product Name
        MyTextPoppines(
          text: product.name,
          fontSize: width * 0.05,
          color: AppColor.black,
          fontWeight: FontWeight.normal,
        ),
        SizedBox(height: height * 0.02),
        //Rate and Reviews
        Row(
          children: [
            SizedBox(width: width * 0.01),
            Icon(
              Icons.star,
              color: AppColor.golden,
              size: width * 0.05,
            ),
            SizedBox(width: width * 0.01),
            MyTextPoppines(
              text: Utils.calculateAverageRating(product.ratingReview!)
                  .toStringAsFixed(1),
              fontSize: width * 0.045,
              color: AppColor.black,
              fontWeight: FontWeight.w600,
            ),
            SizedBox(width: width * 0.01),
            MyTextPoppines(
              text: "(${product.ratingReview?.length})",
              fontSize: width * 0.045,
              color: AppColor.black,
              fontWeight: FontWeight.w600,
            ),
          ],
        ),
        SizedBox(height: height * 0.005),
        Row (
          children: [
            SizedBox(width: width * 0.01),
            MyTextPoppines(
              text: "CBD: ${product.cbdPercentage}%",
              fontSize: width * 0.041,
              color: AppColor.black,
              fontWeight: FontWeight.w500,
            ),
            SizedBox(width: width * 0.025),
            MyTextPoppines(
              text: "THC: ${product.thcPercentage}%",
              fontSize: width * 0.041,
              color: AppColor.black,
              fontWeight: FontWeight.w500,
            ),
          ],
        ),
        SizedBox(height: height * 0.008),

        Row(
          crossAxisAlignment: CrossAxisAlignment.baseline,
          textBaseline: TextBaseline.alphabetic,
          children: [
            // Sale Price
            Baseline(
              baseline: width * 0.1, // match font size of MyTextPoppines
              baselineType: TextBaseline.alphabetic,
              child: MyTextPoppines(
                text: "\$${product.salePrice.toStringAsFixed(1)}",
                fontSize: width * 0.1,
                color: AppColor.redColor,
                fontWeight: FontWeight.w600,
              ),
            ),
            SizedBox(width: width * 0.02),
            // Original Price
            Baseline(
              baseline: width * 0.041,
              baselineType: TextBaseline.alphabetic,
              child: Text(
                "\$${product.price.toStringAsFixed(1)}",
                style: TextStyle(
                  fontSize: width * 0.041,
                  color: AppColor.greyColor,
                  fontWeight: FontWeight.w600,
                  decoration: TextDecoration.lineThrough,
                ),
              ),
            ),
          ],
        ),

      ],
    );
  }
}

class ProductQuantityIncDecButton extends StatelessWidget {
  const ProductQuantityIncDecButton({super.key});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    final productController = ProductController.instance;
    return Container(
      width: width * 0.35,
      height: height * 0.06,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(width * 0.016),
        color: AppColor.white,
        border: Border.all(
          width: 0.9,
          color: AppColor.greyColor,
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          InkWell(
            onTap: () => productController.cartQuantityDec(),
            child: Icon(
              Icons.remove,
              size: width * 0.05,
            ),
          ),
          Container(
            width: width * 0.1,
            height: height * 0.06,
            decoration: BoxDecoration(
              border: Border.all(
                width: 0.9,
                color: AppColor.greyColor.withOpacity(0.4),
              ),
            ),
            child: Center(
                child: Obx(
              () => MyTextPoppines(
                text: productController.productInitialQuantity.toString(),
                fontSize: width * 0.04,
                fontWeight: FontWeight.w500,
              ),
            )),
          ),
          InkWell(
              onTap: () => productController.cartQuantityInc(),
              child: Icon(
                Icons.add,
                size: width * 0.05,
              )),
        ],
      ),
    );
  }
}
