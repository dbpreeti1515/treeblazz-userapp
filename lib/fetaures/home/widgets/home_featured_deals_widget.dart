import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:tree_blazz_01/res/comman/app_images.dart';
import 'package:tree_blazz_01/res/comman/app_colors.dart';
import 'package:tree_blazz_01/res/comman/my_text.dart';
import 'package:tree_blazz_01/utils/extensions/extensions.dart';

class HomeFeaturedDeals extends StatelessWidget {
  const HomeFeaturedDeals({super.key});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            MyTextSansPro(
              text: "Featured Deals",
              fontSize: width * 0.045,
              fontWeight: FontWeight.w600,
            ),
            MyTextPoppines(
              text: "See All",
              fontSize: width * 0.04,
            ),
          ],
        ),
        SizedBox(height: height * 0.020),
        SizedBox(
          width: width * 0.9,
          height: height * 0.32,
          child: ListView.builder(
            itemCount: 5,
            scrollDirection: Axis.horizontal,
            itemBuilder: (context, index) {
              return const FeaturedDealsContainer();
            },
          ),
        )
      ],
    );
  }
}

class FeaturedDealsContainer extends StatelessWidget {
  const FeaturedDealsContainer({super.key});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    return Container(
      width: width * 0.6,
      margin: EdgeInsets.only(right: width * 0.05),
      padding: EdgeInsets.symmetric(
        vertical: height * 0.01,
        horizontal: width * 0.03,
      ),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(width * 0.015),
        border: Border.all(color: AppColor.greyColor.withOpacity(0.3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: width,
            height: height * 0.15,
            child: Image.asset(
              AppImages.organicCBDFlower,
              fit: BoxFit.fitHeight,
            ),
          ),
          SizedBox(height: height * 0.015),
          MyTextSansPro(
            text: "Flowers",
            fontSize: width * 0.038,
            fontWeight: FontWeight.w500,
            color: AppColor.redColor,
          ),
          SizedBox(height: height * 0.008),
          SizedBox(
            width: width * 0.4,
            child: MyTextSansPro(
              text: "Organic CBD Flower Cured with Terpenes",
              fontSize: width * 0.042,
              fontWeight: FontWeight.w500,
              maxLines: 2,
            ),
          ),
          SizedBox(height: height * 0.008),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  MyTextSansPro(
                    text: "250".formatPrice(),
                    fontSize: width * 0.05,
                    fontWeight: FontWeight.w600,
                  ),
                  SizedBox(width: width * 0.03),
                  MyTextSansPro(
                    text: "20g",
                    fontSize: width * 0.03,
                    fontWeight: FontWeight.w600,
                  ),
                  SizedBox(width: width * 0.01),
                  MyTextSansPro(
                    text: "300",
                    fontSize: width * 0.04,
                    fontWeight: FontWeight.w500,
                    color: AppColor.greyColor,
                    textDecoration: TextDecoration.lineThrough,
                  ),
                ],
              ),
              Row(
                children: [
                  Icon(
                    CupertinoIcons.star_fill,
                    color: AppColor.golden,
                    size: width * 0.04,
                  ),
                  SizedBox(width: width * 0.01),
                  MyTextSansPro(
                    text: "5.0",
                    fontSize: width * 0.038,
                    fontWeight: FontWeight.w600,
                  ),
                ],
              ),
            ],
          )
        ],
      ),
    );
  }
}
