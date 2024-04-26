import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';
import 'package:tree_blazz_01/utils/constant/app_colors.dart';

class AppShimerEffect extends StatelessWidget {
  final double width, height, radius;
  final Color? color;
  const AppShimerEffect({
    super.key,
    required this.width,
    required this.height,
    this.radius = 15.0,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: Colors.grey[200]!,
      highlightColor: Colors.grey[100]!,
      child: Container(
        width: width,
        height: height,
        decoration: BoxDecoration(
          color: color ?? AppColor.white,
          borderRadius: BorderRadius.circular(radius),
        ),
      ),
    );
  }
}
