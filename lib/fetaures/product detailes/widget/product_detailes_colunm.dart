// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:tree_blazz_01/fetaures/cart/widgets/add_to_cart_bottom_sheet.dart';
import 'package:tree_blazz_01/res/comman/app_colors.dart';
import 'package:tree_blazz_01/res/comman/my_text.dart';

class ProductDetaileColumn extends StatefulWidget {
  final String? productPrice;
  final double productId;
  final double avgRating;

  const ProductDetaileColumn({
    super.key,
    this.productPrice,
    required this.productId,
    required this.avgRating,
  });

  @override
  State<ProductDetaileColumn> createState() => _ProductDetaileColumnState();
}

class _ProductDetaileColumnState extends State<ProductDetaileColumn> {
  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Product Name
        MyTextPoppines(
          text: "GreenGrove Herbal Bliss",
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
              text: "4.5",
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
              text: "\$25",
              fontSize: width * 0.1,
              color: AppColor.redColor,
              fontWeight: FontWeight.w600,
            ),
            // Qunatity Inc Dec Button
            const CartIncDecButton()
          ],
        ),
      ],
    );
  }
}
