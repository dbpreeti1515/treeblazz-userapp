import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:tree_blazz_01/utils/constant/app_colors.dart';

// ignore: must_be_immutable
class RiderRatingBar extends StatefulWidget {
  int ratingVal;
  final Function(double) onRatingUpdate;
  RiderRatingBar({
    super.key,
    required this.ratingVal,
    required this.onRatingUpdate,
  });

  @override
  State<RiderRatingBar> createState() => RiderRatingBarState();
}

class RiderRatingBarState extends State<RiderRatingBar> {
  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    return RatingBar.builder(
      initialRating: widget.ratingVal.toDouble(),
      minRating: 1,
      itemSize: width * 0.12,
      direction: Axis.horizontal,
      updateOnDrag: true,
      unratedColor: AppColor.greyColor,
      glowColor: AppColor.golden,
      itemBuilder: (context, _) => Padding(
        padding: EdgeInsets.only(right: width * 0.01),
        child: const Icon(
          Icons.star_rounded,
          color: AppColor.black,
        ),
      ),
      onRatingUpdate: widget.onRatingUpdate,
    );
  }
}
