import 'package:flutter/material.dart';
import 'package:tree_blazz_01/res/comman/app_colors.dart';
import 'package:tree_blazz_01/res/comman/my_redbutton.dart';
import 'package:tree_blazz_01/res/comman/my_text.dart';

class MyAddressAddressCard extends StatelessWidget {
  final bool isAddSelected;
  final VoidCallback onTap;
  const MyAddressAddressCard(
      {super.key, required this.isAddSelected, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    return Container(
      padding: EdgeInsets.symmetric(
        vertical: height * 0.025,
        horizontal: width * 0.04,
      ),
      margin: EdgeInsets.symmetric(vertical: height * 0.01),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(width * 0.02),
        color: AppColor.white,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          InkWell(
            onTap: onTap,
            child: Container(
              width: width * 0.05,
              height: height * 0.03,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: isAddSelected
                      ? AppColor.redColor
                      : AppColor.greyColor.withOpacity(0.5),
                ),
              ),
              child: isAddSelected
                  ? Center(
                      child: CircleAvatar(
                        radius: width * 0.015,
                        backgroundColor: AppColor.redColor,
                      ),
                    )
                  : null,
            ),
          ),
          SizedBox(width: width * 0.04),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                MyTextSansPro(
                  text: "Banglore-45300",
                  fontSize: width * 0.045,
                  fontWeight: FontWeight.w600,
                ),
                SizedBox(height: height * 0.02),
                SizedBox(
                  width: width * 0.6,
                  child: MyTextSansPro(
                    text:
                        "13, 13th Cross 4th Main, Opp S R Nagar Telephone Exchange, Sampangirama Nagar",
                    fontSize: width * 0.035,
                    color: AppColor.greyColor,
                    fontWeight: FontWeight.w500,
                    maxLines: 10,
                  ),
                ),
                SizedBox(height: height * 0.02),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    CustomButton(
                      text: "Edit",
                      onTap: () {},
                      vspacing: height * 0.008,
                      hspacing: width * 0.07,
                      fontSize: width * 0.04,
                      buttonColor: AppColor.scaffoldBg,
                      fontColor: AppColor.redColor,
                      borderRadiuss: width * 0.004,
                    ),
                    CustomButton(
                      text: "Delete",
                      onTap: () {},
                      vspacing: height * 0.008,
                      hspacing: width * 0.06,
                      fontSize: width * 0.04,
                      buttonColor: AppColor.scaffoldBg,
                      fontColor: AppColor.black,
                      borderRadiuss: width * 0.004,
                    )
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
