import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:tree_blazz_01/res/comman/app_colors.dart';

import '../../../res/comman/app_images.dart';
import '../../../res/comman/my_text.dart';

class HomePopularProducts extends StatelessWidget {
  const HomePopularProducts({super.key});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    List<String> productImage = [
      AppImages.cbdImg,
      AppImages.conical,
      AppImages.glassRocker,
    ];
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            MyTextPoppines(
              text: "Popular Products",
              fontSize: width * 0.045,
              fontWeight: FontWeight.w600,
            ),
            MyTextPoppines(
              text: "See All",
              fontSize: width * 0.04,
            ),
          ],
        ),
        SizedBox(height: height * 0.02),
        SizedBox(
          width: double.infinity,
          height: height * 0.58,
          child: ListView.builder(
            physics: const NeverScrollableScrollPhysics(),
            itemCount: 3,
            itemBuilder: (context, index) {
              return PopularProductsCard(
                img: productImage[index],
              );
            },
          ),
        )
      ],
    );
  }
}

class PopularProductsCard extends StatelessWidget {
  final String img;
  const PopularProductsCard({super.key, required this.img});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    return Container(
      width: width * 0.65,
      margin: EdgeInsets.symmetric(
        vertical: height * 0.008,
        horizontal: width * 0.015,
      ),
      padding: EdgeInsets.symmetric(
        vertical: height * 0.007,
        horizontal: width * 0.02,
      ),
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(width * 0.015),
          border: Border.all(
            width: 0.6,
            color: AppColor.greyColor.withOpacity(0.3),
          ),
          color: AppColor.white),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Product Img
          SizedBox(
            width: width * 0.3,
            height: height * 0.15,
            child: Image.asset(img),
          ),
          SizedBox(height: height * 0.015),
          // Product Deatails
          Expanded(
            child: Column(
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
                    fontSize: width * 0.035,
                    fontWeight: FontWeight.w500,
                    maxLines: 2,
                  ),
                ),
                SizedBox(height: height * 0.012),
                // Product Deatails -> Price/Rating
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        MyTextPoppines(
                          text: "\$250.00",
                          fontSize: width * 0.05,
                          fontWeight: FontWeight.w600,
                        ),
                        SizedBox(width: width * 0.02),
                        MyTextPoppines(
                          text: "20g",
                          fontSize: width * 0.03,
                          fontWeight: FontWeight.w600,
                        ),
                      ],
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
                        SizedBox(width: width * 0.03),
                      ],
                    ),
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
