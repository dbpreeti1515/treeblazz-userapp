import 'package:flutter/material.dart';
import 'package:tree_blazz_01/res/comman/app_images.dart';
import 'package:tree_blazz_01/utils/extensions/extensions.dart';

import '../../../res/comman/app_colors.dart';
import '../../products collection/screens/products_collection_screen.dart';

class HomeAdsBanner extends StatelessWidget {
  const HomeAdsBanner({super.key});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    return InkWell(
      onTap: () {
        Navigator.of(context).pushScreen(
          const ProductsCollectionScreen(
            categorieName: "GrapeFruit",
            categorieImg: AppImages.gelato,
          ),
        );
      },
      child: Container(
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
      ),
    );
  }
}
