import 'package:flutter/material.dart';
import 'package:tree_blazz_01/utils/constant/app_colors.dart';
import 'package:tree_blazz_01/utils/constant/app_images.dart';

import '../../../../../../utils/comman/my_text.dart';

class NoItemsFound extends StatelessWidget {
  final String? title, subTitle, image;
  final double? spacing, imgSize, spacingBWItems;
  const NoItemsFound({
    super.key,
    this.title,
    this.subTitle,
    this.image,
    this.spacing,
    this.imgSize,
    this.spacingBWItems,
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
          color: AppColor.black.withOpacity(0.6),
          textAlign: TextAlign.center,
          height: 1.5,
        ),
      ],
    );
  }
}
