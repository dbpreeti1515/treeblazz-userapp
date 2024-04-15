import 'package:flutter/material.dart';
import 'package:tree_blazz_01/utils/constant/app_images.dart';
import 'package:tree_blazz_01/utils/extensions/extensions.dart';

import '../../../../../../utils/constant/app_colors.dart';
import '../../../product/view/screen/products_collection_screen.dart';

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
