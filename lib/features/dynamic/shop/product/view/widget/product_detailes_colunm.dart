// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tree_blazz_01/data/models/products.dart';
import 'package:tree_blazz_01/features/dynamic/shop/cart/view/widgets/add_to_cart_bottom_sheet.dart';
import 'package:tree_blazz_01/features/dynamic/shop/product/controller/product_controller.dart';
import 'package:tree_blazz_01/provider/notifiers/cart_notifier.dart';
import 'package:tree_blazz_01/utils/constant/app_colors.dart';
import 'package:tree_blazz_01/utils/comman/my_text.dart';
import 'package:tree_blazz_01/utils/utils.dart';

class ProductDetaileColumn extends StatelessWidget {
  final NewProductModel product;

  const ProductDetaileColumn({
    super.key,
    required this.product,
  });

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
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
                  .toString(),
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
        SizedBox(height: height * 0.02),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            // Price of Product
            MyTextPoppines(
              text: "\$${product.price}",
              fontSize: width * 0.1,
              color: AppColor.redColor,
              fontWeight: FontWeight.w600,
            ),
            // Qunatity Inc Dec Button
            // const ProductQuantityIncDecButton()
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
