import 'package:flutter/material.dart';
import 'package:tree_blazz_01/res/comman/app_colors.dart';

import '../../../res/comman/app_images.dart';
import '../../../res/comman/my_text.dart';

class CartItemsCard extends StatelessWidget {
  const CartItemsCard({super.key});

  @override
  Widget build(BuildContext context) {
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
                        MyTextPoppines(
                          text: "\$50.00",
                          fontSize: width * 0.05,
                          fontWeight: FontWeight.w600,
                          color: AppColor.redColor,
                        ),
                        SizedBox(width: width * 0.015),
                        MyTextPoppines(
                          text: "g",
                          fontSize: width * 0.03,
                          color: AppColor.redColor,
                          fontWeight: FontWeight.w600,
                        ),
                      ],
                    ),
                    const CartIncDecButton(),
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

class CartIncDecButton extends StatefulWidget {
  const CartIncDecButton({super.key});

  @override
  State<CartIncDecButton> createState() => _CartIncDecButtonState();
}

class _CartIncDecButtonState extends State<CartIncDecButton> {
  int initialVal = 0;
  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    return Row(
      children: [
        InkWell(
          onTap: () => initialVal > 0 ? setState(() => --initialVal) : null,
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
        Padding(
          padding: EdgeInsets.symmetric(horizontal: width * 0.013),
          child: MyTextPoppines(
            text: initialVal.toString(),
            fontSize: width * 0.045,
            color: AppColor.redColor,
            fontWeight: FontWeight.w600,
          ),
        ),
        InkWell(
          onTap: () => setState(() => ++initialVal),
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
