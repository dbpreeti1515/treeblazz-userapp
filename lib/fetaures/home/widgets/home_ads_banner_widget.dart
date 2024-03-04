import 'package:flutter/material.dart';
import 'package:tree_blazz_01/res/comman/app_images.dart';

import '../../../res/comman/app_colors.dart';

class HomeAdsBanner extends StatelessWidget {
  const HomeAdsBanner({super.key});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    return Container(
      width: width,
      height: height * 0.2,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(width * 0.07),
        color: AppColor.lightPink,
        image: const DecorationImage(
          image: AssetImage(AppImages.grapeFruitBanner),
          filterQuality: FilterQuality.high,
        ),
      ),
    );
  }
}
