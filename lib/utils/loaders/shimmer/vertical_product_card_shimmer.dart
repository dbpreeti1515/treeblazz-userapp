import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

class VerticalProductCardShimmer extends StatelessWidget {
  const VerticalProductCardShimmer({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    return Container(
      width: width * 0.42,
      margin: EdgeInsets.only(right: width * 0.05),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // -- Image + Favorite Icon
          SizedBox(
            height: height * 0.26,
            child: Stack(
              children: [
                Shimmer.fromColors(
                  baseColor: Colors.grey[300]!,
                  highlightColor: Colors.grey[100]!,
                  child: Container(
                    width: double.infinity,
                    height: double.infinity,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(width * 0.03),
                      color: Colors.white,
                    ),
                  ),
                ),
                Positioned(
                  right: width * 0.02,
                  top: height * 0.01,
                  child: Shimmer.fromColors(
                    baseColor: Colors.grey[300]!,
                    highlightColor: Colors.grey[100]!,
                    child: Container(
                      width: width * 0.044,
                      height: width * 0.044,
                      color: Colors.white,
                    ),
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: height * 0.01),
          // -- Rating
          Row(
            children: [
              Shimmer.fromColors(
                baseColor: Colors.grey[300]!,
                highlightColor: Colors.grey[100]!,
                child: Container(
                  width: width * 0.15,
                  height: width * 0.03,
                  color: Colors.white,
                ),
              ),
              SizedBox(width: width * 0.005),
              Shimmer.fromColors(
                baseColor: Colors.grey[300]!,
                highlightColor: Colors.grey[100]!,
                child: Container(
                  width: width * 0.1,
                  height: width * 0.024,
                  color: Colors.white,
                ),
              ),
            ],
          ),
          SizedBox(height: height * 0.01),
          // -- Store Name
          Row(
            children: [
              Shimmer.fromColors(
                baseColor: Colors.grey[300]!,
                highlightColor: Colors.grey[100]!,
                child: Container(
                  width: width * 0.2,
                  height: width * 0.03,
                  color: Colors.white,
                ),
              ),
              SizedBox(width: width * 0.02),
              Shimmer.fromColors(
                baseColor: Colors.grey[300]!,
                highlightColor: Colors.grey[100]!,
                child: Container(
                  width: width * 0.034,
                  height: width * 0.034,
                  color: Colors.white,
                ),
              ),
            ],
          ),
          SizedBox(height: height * 0.008),
          // -- Product Name
          Shimmer.fromColors(
            baseColor: Colors.grey[300]!,
            highlightColor: Colors.grey[100]!,
            child: Container(
              width: width * 0.3,
              height: width * 0.034,
              color: Colors.white,
            ),
          ),
          SizedBox(height: height * 0.01),
          // -- Price
          Row(
            children: [
              Shimmer.fromColors(
                baseColor: Colors.grey[300]!,
                highlightColor: Colors.grey[100]!,
                child: Container(
                  width: width * 0.1,
                  height: width * 0.032,
                  color: Colors.white,
                ),
              ),
              SizedBox(width: width * 0.03),
              Shimmer.fromColors(
                baseColor: Colors.grey[300]!,
                highlightColor: Colors.grey[100]!,
                child: Container(
                  width: width * 0.1,
                  height: width * 0.036,
                  color: Colors.white,
                ),
              ),
            ],
          )
        ],
      ),
    );
  }
}
