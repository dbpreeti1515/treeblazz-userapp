import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tree_blazz_01/utils/comman/inc_dec_button.dart';
import 'package:tree_blazz_01/utils/constant/app_colors.dart';
import 'package:tree_blazz_01/utils/extensions/extensions.dart';

import '../../../../../../provider/notifiers/cart_notifier.dart';
import '../../../../../../utils/constant/app_images.dart';
import '../../../../../../utils/comman/my_text.dart';

class CartItemsCard extends StatelessWidget {
  const CartItemsCard({super.key});

  @override
  Widget build(BuildContext context) {
    final notifer = context.watch<CartNotifier>();

    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    return Container(
      margin: EdgeInsets.symmetric(
        // horizontal: width * 0.05,
        vertical: height * 0.006,
      ),
      padding: EdgeInsets.symmetric(vertical: height * 0.01),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(width * 0.02),
        color: Colors.white,
      ),
      child: Row(
        children: [
          // Product Img
          SizedBox(
            width: width * 0.3,
            child: Image.asset(
              AppImages.organicCBDFlower,
              fit: BoxFit.fitHeight,
            ),
          ),
          SizedBox(width: width * 0.07),
          // Product Details
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    MyTextPoppines(
                      text: "Flowers",
                      fontSize: width * 0.035,
                      fontWeight: FontWeight.w600,
                      color: AppColor.redColor,
                    ),
                    Row(
                      children: [
                        Icon(
                          Icons.star,
                          color: AppColor.golden,
                          size: width * 0.04,
                        ),
                        SizedBox(width: width * 0.01),
                        MyTextPoppines(
                          text: "5.0",
                          fontSize: width * 0.038,
                          fontWeight: FontWeight.w500,
                        ),
                        SizedBox(width: width * 0.05),
                      ],
                    ),
                  ],
                ),
                SizedBox(height: height * 0.01),
                SizedBox(
                  width: width * 0.4,
                  child: MyTextPoppines(
                    text: "Organic CBD Flower Cured with Terpenes",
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
                    Row(
                      children: [
                        "${notifer.initialQuantity * 50}"
                            .priceRow(width * 0.05),
                        SizedBox(width: width * 0.015),
                        MyTextPoppines(
                          text: "g",
                          fontSize: width * 0.03,
                          color: AppColor.redColor,
                          fontWeight: FontWeight.w600,
                        ),
                      ],
                    ),
                    const CartIncDecButtonStyle2(),
                  ],
                )
              ],
            ),
          )
        ],
      ),
    );
  }
}
