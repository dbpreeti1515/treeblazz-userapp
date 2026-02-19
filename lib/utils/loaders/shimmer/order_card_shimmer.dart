import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

class NewOrderCardShimmer extends StatelessWidget {
  const NewOrderCardShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    return GestureDetector(
      onTap: () {}, // No onTap functionality for shimmer effect
      child: Container(
        margin: EdgeInsets.symmetric(vertical: height * 0.02),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          border: Border.all(
            color: Colors.grey[300]!, // Simulated border color
            width: 1,
          ),
        ),
        child: Column(
          children: [
            // -- Order Image and Details Shimmer
            Container(
              width: width,
              decoration: BoxDecoration(
                color: Colors.grey[300]!, // Simulated status color
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(10),
                  topRight: Radius.circular(10),
                ),
              ),
              padding: EdgeInsets.symmetric(
                vertical: height * 0.016,
                horizontal: width * 0.035,
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Order Image Shimmer
                      Shimmer.fromColors(
                        baseColor: Colors.grey[300]!,
                        highlightColor: Colors.grey[100]!,
                        child: Container(
                          width: width * 0.15,
                          height: height * 0.08,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                      ),
                      SizedBox(width: width * 0.03),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Store Name Shimmer
                          Shimmer.fromColors(
                            baseColor: Colors.grey[300]!,
                            highlightColor: Colors.grey[100]!,
                            child: Container(
                              width: width * 0.4,
                              height: height * 0.02,
                              color: Colors.white,
                            ),
                          ),
                          SizedBox(height: height * 0.005),
                          // Location Shimmer
                          Shimmer.fromColors(
                            baseColor: Colors.grey[300]!,
                            highlightColor: Colors.grey[100]!,
                            child: Container(
                              width: width * 0.4,
                              height: height * 0.02,
                              color: Colors.white,
                            ),
                          ),
                          SizedBox(height: height * 0.005),
                          // Order Id Shimmer
                          Shimmer.fromColors(
                            baseColor: Colors.grey[300]!,
                            highlightColor: Colors.grey[100]!,
                            child: Container(
                              width: width * 0.4,
                              height: height * 0.02,
                              color: Colors.white,
                            ),
                          ),
                          SizedBox(height: height * 0.005),
                        ],
                      ),
                    ],
                  ),
                  // Order Status Shimmer
                  Container(
                    padding: EdgeInsets.symmetric(
                      vertical: height * 0.006,
                      horizontal: width * 0.03,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.grey[300]!.withValues(alpha: 0.2),
                      borderRadius: BorderRadius.circular(width * 0.02),
                    ),
                    child: Shimmer.fromColors(
                      baseColor: Colors.grey[300]!,
                      highlightColor: Colors.grey[100]!,
                      child: Container(
                        width: width * 0.1,
                        height: height * 0.02,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Divider(
              thickness: 1,
              color: Colors.grey[300]!, // Simulated divider color
              height: 0,
            ),
            // -- Items Shimmer
            ListView.builder(
              shrinkWrap: true,
              padding: EdgeInsets.symmetric(
                vertical: height * 0.02,
                horizontal: width * 0.04,
              ),
              itemCount: 2, // Simulated number of items
              itemBuilder: (context, index) {
                return Row(
                  children: [
                    // Quantity Shimmer
                    Shimmer.fromColors(
                      baseColor: Colors.grey[300]!,
                      highlightColor: Colors.grey[100]!,
                      child: Container(
                        width: width * 0.1,
                        height: height * 0.01,
                        color: Colors.white,
                      ),
                    ),
                    SizedBox(width: width * 0.02),
                    // Product Name Shimmer
                    Expanded(
                      child: Shimmer.fromColors(
                        baseColor: Colors.grey[300]!,
                        highlightColor: Colors.grey[100]!,
                        child: Container(
                          height: height * 0.01,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ],
                );
              },
            ),
            Divider(
              thickness: 1,
              color: Colors.grey[300]!, // Simulated divider color
              height: 0,
            ),
            // -- Time and Date of Order + Price Shimmer
            Padding(
              padding: EdgeInsets.symmetric(
                vertical: height * 0.015,
                horizontal: width * 0.04,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // Time Shimmer
                  Shimmer.fromColors(
                    baseColor: Colors.grey[300]!,
                    highlightColor: Colors.grey[100]!,
                    child: Container(
                      width: width * 0.3,
                      height: height * 0.02,
                      color: Colors.white,
                    ),
                  ),
                  // Total Price Shimmer
                  Shimmer.fromColors(
                    baseColor: Colors.grey[300]!,
                    highlightColor: Colors.grey[100]!,
                    child: Container(
                      width: width * 0.3,
                      height: height * 0.02,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
