import 'package:flutter/material.dart';
import 'package:tree_blazz_01/res/comman/app_colors.dart';

import '../../../res/comman/app_images.dart';
import '../../../res/comman/my_text.dart';

class StoreProductCard extends StatelessWidget {
  const StoreProductCard({super.key});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    return Container(
      width: width * 0.65,
      margin: EdgeInsets.only(bottom: height * 0.02),
      padding: EdgeInsets.symmetric(
        vertical: height * 0.02,
        horizontal: width * 0.02,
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
          SizedBox(
            width: width * 0.3,
            height: height * 0.15,
            child: Image.asset(
              AppImages.cbdImg,
              fit: BoxFit.cover,
            ),
          ),
          SizedBox(height: height * 0.015),
          // Product Deatails
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: height * 0.01),
              MyTextPoppines(
                text: "Flowers",
                fontSize: width * 0.035,
                fontWeight: FontWeight.w600,
                color: AppColor.redColor,
              ),
              SizedBox(height: height * 0.01),
              SizedBox(
                width: width * 0.5,
                child: MyTextPoppines(
                  text: "Organic CBD Flower Cured with Terpenes",
                  fontSize: width * 0.04,
                  fontWeight: FontWeight.w500,
                  maxLines: 2,
                ),
              ),
              SizedBox(height: height * 0.012),
              // Product Deatails -> Price/Rating
              Row(
                children: [
                  MyTextPoppines(
                    text: "\$250.00",
                    fontSize: width * 0.05,
                    fontWeight: FontWeight.w600,
                    color: AppColor.redColor,
                  ),
                  SizedBox(width: width * 0.035),
                  MyTextPoppines(
                    text: "20g",
                    fontSize: width * 0.03,
                    color: AppColor.redColor,
                    fontWeight: FontWeight.w600,
                  ),
                  SizedBox(width: width * 0.055),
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
                ],
              )
            ],
          )
        ],
      ),
    );
  }
}
