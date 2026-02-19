import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:tree_blazz_01/utils/constant/app_colors.dart';
import 'package:tree_blazz_01/utils/comman/my_button.dart';

import '../../../../utils/constant/app_images.dart';
import '../../../../utils/comman/my_text.dart';

class NearByProductCard extends StatelessWidget {
  const NearByProductCard({super.key});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    return Container(
      width: width * 0.91,
      margin: EdgeInsets.symmetric(horizontal: width * 0.03),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(width * 0.03),
        border: Border.all(
          color: AppColor.greyColor.withValues(alpha: 0.4),
        ),
        color: AppColor.white,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Align(
            alignment: Alignment.center,
            child: Image.asset(
              AppImages.organicCBDFlower,
              fit: BoxFit.cover,
              width: width * 0.5,
              height: height * 0.16,
            ),
          ),
          Container(
            width: width,
            padding: EdgeInsets.symmetric(vertical: height * 0.01),
            color: AppColor.white,
            child: Center(
              child: SizedBox(
                width: width * 0.6,
                child: MyTextSansPro(
                  text: "Orgainc CBD Flower Cured With Terpenes",
                  fontSize: width * 0.045,
                  fontWeight: FontWeight.w600,
                  textAlign: TextAlign.center,
                ),
              ),
            ),
          ),
          SizedBox(height: height * 0.01),
          Stack(
            children: [
              Container(
                width: width,
                height: height * 0.18,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(width * 0.02),
                  color: AppColor.white,
                ),
              ),
              Positioned(
                left: 10,
                top: 0,
                child: SizedBox(
                  width: width * 0.23,
                  child: CustomButton(
                    text: "20 Min",
                    onTap: () {},
                    buttonColor: AppColor.black,
                    fontSize: width * 0.035,
                    vspacing: height * 0.009,
                  ),
                ),
              ),
              Positioned(
                bottom: 0,
                child: Container(
                  width: width * 0.905,
                  padding: EdgeInsets.symmetric(
                    vertical: height * 0.015,
                    horizontal: width * 0.04,
                  ),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(width * 0.02),
                    color: AppColor.redColor,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      MyTextSansPro(
                        text: "Madbrains Veg Store",
                        fontSize: width * 0.05,
                        fontWeight: FontWeight.w500,
                        color: AppColor.white,
                      ),
                      SizedBox(height: height * 0.005),
                      MyTextSansPro(
                        text: "Vegetables and Fruits",
                        fontSize: width * 0.035,
                        fontWeight: FontWeight.w500,
                        color: AppColor.white,
                      ),
                      SizedBox(height: height * 0.01),
                      Row(
                        children: [
                          RatingBar.builder(
                            itemSize: width * 0.06,
                            initialRating: 4.5,
                            minRating: 1,
                            direction: Axis.horizontal,
                            allowHalfRating: true,
                            itemCount: 5,
                            unratedColor: AppColor.white,
                            itemPadding: const EdgeInsets.only(right: 4.0),
                            itemBuilder: (context, _) => const Icon(
                              Icons.star,
                              color: Colors.amber,
                            ),
                            onRatingUpdate: (rating) {},
                          ),
                          MyTextSansPro(
                            text: "4.5 Rating",
                            fontSize: width * 0.035,
                            fontWeight: FontWeight.w500,
                            color: AppColor.white,
                          ),
                        ],
                      )
                    ],
                  ),
                ),
              ),
              Positioned(
                top: -30,
                right: 20,
                child: Container(
                  width: width * 0.2,
                  height: height * 0.2,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: AppColor.redColor,
                    ),
                    image: const DecorationImage(
                      image: AssetImage(
                        AppImages.edibles,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          )
        ],
      ),
    );
  }
}
