import 'package:flutter/material.dart';
import 'package:tree_blazz_01/utils/comman/my_button.dart';
import 'package:tree_blazz_01/utils/constant/app_colors.dart';
import 'package:tree_blazz_01/utils/constant/app_images.dart';

import '../../../../../../utils/comman/my_text.dart';

class NoItemsFound extends StatelessWidget {
  final String? title, subTitle, image;
  final double? spacing, imgSize, spacingBWItems;
  final VoidCallback? onTap;
  const NoItemsFound({
    super.key,
    this.title,
    this.subTitle,
    this.image,
    this.spacing,
    this.imgSize,
    this.spacingBWItems,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    return Column(
      children: [
        SizedBox(height: spacing ?? height * 0.16),
        Image.asset(
          image ?? AppImages.emptyBox,
          height: imgSize ?? height * 0.4,
          width: width,
        ),
        SizedBox(height: spacingBWItems ?? height * 0.005),
        MyTextPoppines(
          text: title ?? "No Product Found!",
          fontSize: width * 0.032,
          fontWeight: FontWeight.w600,
          color: AppColor.black,
        ),
        SizedBox(height: height * 0.005),
        MyTextPoppines(
          text: subTitle ??
              "At the moment there are no products found. Please check back later.",
          fontSize: width * 0.028,
          fontWeight: FontWeight.w500,
          color: AppColor.black.withValues(alpha: 0.6),
          textAlign: TextAlign.center,
          height: 1.5,
        ),
        onTap != null
            ? SizedBox(
                width: width * 0.3,
                child: CustomButton(
                  borderRadiuss: 200,
                  vspacing: height * 0.01,
                  fontSize: width * 0.03,
                  text: "Try Again",
                  onTap: onTap ?? () {},
                ),
              )
            : const SizedBox()
      ],
    );
  }
}
