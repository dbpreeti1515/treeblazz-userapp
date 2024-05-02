import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

class HorizontalProductCardShimmer extends StatelessWidget {
  const HorizontalProductCardShimmer({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    return Container(
      margin: EdgeInsets.symmetric(vertical: height * 0.01),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(width * 0.02),
        color: Colors.grey[300]!, // Simulated background color
      ),
      child: Row(
        children: [
          // Product Img Shimmer
          ClipRRect(
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(width * 0.02),
              bottomLeft: Radius.circular(width * 0.02),
            ),
            child: Shimmer.fromColors(
              baseColor: Colors.grey[300]!,
              highlightColor: Colors.grey[100]!,
              child: Container(
                width: width * 0.32,
                height: height * 0.15,
                color: Colors.white,
              ),
            ),
          ),
          SizedBox(width: width * 0.04),
          // Product Details Shimmer
          Expanded(
            child: Padding(
              padding: EdgeInsets.symmetric(vertical: height * 0.01),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Store Name Shimmer
                  Shimmer.fromColors(
                    baseColor: Colors.grey[300]!,
                    highlightColor: Colors.grey[100]!,
                    child: Container(
                      width: width * 0.3,
                      height: height * 0.02,
                      color: Colors.white,
                    ),
                  ),
                  SizedBox(height: height * 0.01),
                  // Product Name Shimmer
                  Shimmer.fromColors(
                    baseColor: Colors.grey[300]!,
                    highlightColor: Colors.grey[100]!,
                    child: Container(
                      width: width * 0.7,
                      height: height * 0.02,
                      color: Colors.white,
                    ),
                  ),
                  SizedBox(height: height * 0.01),
                  // Rating Shimmer
                  Row(
                    children: [
                      Shimmer.fromColors(
                        baseColor: Colors.grey[300]!,
                        highlightColor: Colors.grey[100]!,
                        child: Container(
                          width: width * 0.1,
                          height: height * 0.02,
                          color: Colors.white,
                        ),
                      ),
                      SizedBox(width: width * 0.005),
                      Shimmer.fromColors(
                        baseColor: Colors.grey[300]!,
                        highlightColor: Colors.grey[100]!,
                        child: Container(
                          width: width * 0.08,
                          height: height * 0.02,
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: height * 0.01),
                  // Price Shimmer
                  Row(
                    children: [
                      Shimmer.fromColors(
                        baseColor: Colors.grey[300]!,
                        highlightColor: Colors.grey[100]!,
                        child: Container(
                          width: width * 0.08,
                          height: height * 0.02,
                          color: Colors.white,
                        ),
                      ),
                      SizedBox(width: width * 0.02),
                      Shimmer.fromColors(
                        baseColor: Colors.grey[300]!,
                        highlightColor: Colors.grey[100]!,
                        child: Container(
                          width: width * 0.08,
                          height: height * 0.02,
                          color: Colors.white,
                        ),
                      ),
                    ],
                  )
                ],
              ),
            ),
          ),
          SizedBox(width: width * 0.04),
        ],
      ),
    );
  }
}
