import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:tree_blazz_01/utils/constant/app_colors.dart';

import '../../../../../../utils/comman/my_text.dart';

// ignore: must_be_immutable
class BuildRatingBar extends StatefulWidget {
  int ratingVal;
  final String title;
  final double? fontSize;
  final double? iconSize;
  final Color? fontColor;
  final Function(double) onRatingUpdate;
  BuildRatingBar({
    super.key,
    required this.ratingVal,
    required this.title,
    required this.onRatingUpdate,
    this.fontSize,
    this.iconSize,
    this.fontColor,
  });

  @override
  State<BuildRatingBar> createState() => BuildRatingBarState();
}

class BuildRatingBarState extends State<BuildRatingBar> {
  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        RatingBar.builder(
          initialRating: widget.ratingVal.toDouble(),
          minRating: 1,
          itemSize: widget.iconSize ?? width / 18,
          direction: Axis.horizontal,
          updateOnDrag: true,
          // unratedColor: AppColors.white,
          glowColor: AppColor.golden,
          itemBuilder: (context, _) => const Icon(
            Icons.star_rounded,
            color: AppColor.golden,
          ),
          onRatingUpdate: widget.onRatingUpdate,
        ),
        SizedBox(width: width * 0.02),
        MyTextPoppines(
          text: widget.title,
          fontSize: widget.fontSize ?? width / 28,
          fontWeight: FontWeight.w500,
          color: widget.fontColor ?? Colors.black,
        ),
      ],
    );
  }
}

class ShowRatingBar extends StatelessWidget {
  final int ratingVal;
  final String title;
  final double? fontSize;
  final double? iconSize;
  final Color? fontColor;
  const ShowRatingBar({
    super.key,
    required this.ratingVal,
    required this.title,
    this.fontSize,
    this.iconSize,
    this.fontColor,
  });

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        RatingBarIndicator(
          rating: ratingVal.toDouble(),
          itemBuilder: (context, _) => const Icon(
            Icons.star_rounded,
            color: AppColor.golden,
          ),
          itemCount: 5,
          itemSize: iconSize ?? width / 18,
          direction: Axis.horizontal,
        ),
        SizedBox(width: width * 0.02),
        MyTextPoppines(
          text: title,
          fontSize: fontSize ?? width / 28,
          fontWeight: FontWeight.w500,
          color: fontColor ?? Colors.black,
        ),
      ],
    );
  }
}
