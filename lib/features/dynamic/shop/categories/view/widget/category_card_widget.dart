import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:tree_blazz_01/features/dynamic/shop/categories/controller/category_controller.dart';
import 'package:tree_blazz_01/features/dynamic/shop/product/view/screen/products_collection_screen.dart';
import 'package:tree_blazz_01/utils/comman/widgets/app_cache_image.dart';
import 'package:tree_blazz_01/utils/constant/app_colors.dart';
import 'package:tree_blazz_01/utils/constant/app_images.dart';
import 'package:tree_blazz_01/utils/comman/my_text.dart';
import 'package:tree_blazz_01/utils/extensions/extensions.dart';

class CategoryCard extends StatelessWidget {
  final String categoriesName;
  final String image;
  final VoidCallback onTap;
  const CategoryCard(
      {super.key,
      required this.categoriesName,
      required this.image,
      required this.onTap});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Container(
            width: width * 0.18,
            height: height * 0.085,
            padding: EdgeInsets.all(width * 0.045),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(width * 0.02),
              border: Border.all(
                width: 0.1,
                color: AppColor.black.withOpacity(0.8),
              ),
            ),
            child: AppCacheImage(
              image: image,
              isNetworkImage: true,
            ),
          ),
          SizedBox(height: height * 0.01),
          SizedBox(
            width: width * 0.2,
            child: MyTextSansPro(
              text: categoriesName,
              fontSize: width * 0.035,
              fontWeight: FontWeight.w700,
              maxLines: 1,
              textAlign: TextAlign.center,
            ),
          )
        ],
      ),
    );
  }
}
