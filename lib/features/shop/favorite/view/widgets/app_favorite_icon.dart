import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tree_blazz_01/features/shop/favorite/controller/favorite_controller.dart';

import '../../../../../utils/constant/app_colors.dart';

class AppFavoriteIcon extends StatelessWidget {
  final String productId;
  final double? iconSize;
  final Color? backgorundColor;

  const AppFavoriteIcon({
    super.key,
    required this.productId,
    this.iconSize,
    this.backgorundColor,
  });

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(FavoriteController());
    final width = MediaQuery.sizeOf(context).width;
    return Obx(
      () => GestureDetector(
        onTap: () => controller.toggleFavoriteProduct(productId),
        child: Container(
          padding: EdgeInsets.all(width * 0.02),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: backgorundColor ?? Colors.white.withValues(alpha: 0.8),
          ),
          child: Icon(
            controller.isFavorites(productId)
                ? CupertinoIcons.heart_fill
                : CupertinoIcons.heart,
            size: iconSize ?? width * 0.06,
            color: controller.isFavorites(productId)
                ? AppColor.redColor
                : AppColor.black,
          ),
        ),
      ),
    );
  }
}
