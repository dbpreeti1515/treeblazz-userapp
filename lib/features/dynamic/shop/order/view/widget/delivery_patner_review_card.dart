import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:get/get.dart';
import 'package:tree_blazz_01/data/models/order_model.dart';
import 'package:tree_blazz_01/features/dynamic/shop/order/controller/rating_review_controller.dart';
import 'package:tree_blazz_01/utils/comman/app_snackbar.dart';
import 'package:tree_blazz_01/utils/comman/my_button.dart';
import 'package:tree_blazz_01/utils/comman/my_text.dart';
import 'package:tree_blazz_01/utils/comman/my_textfeild.dart';
import 'package:tree_blazz_01/utils/constant/app_colors.dart';
import 'package:tree_blazz_01/utils/validators/validators.dart';

class DeliveryPatnerReviewCard extends StatelessWidget {
  final OrderModel order;
  const DeliveryPatnerReviewCard({
    super.key,
    required this.order,
  });

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    final controller = Get.put(RatingReviewController());

    return Padding(
      padding: EdgeInsets.symmetric(
        vertical: height * 0.01,
        horizontal: width * 0.045,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: height * 0.01),
          MyTextPoppines(
            text: order.driverReview!.review.isNotEmpty
                ? "Delivery Partner Reviewed"
                : "Review Your Delivery Partner",
            fontSize: width * 0.04,
            fontWeight: FontWeight.w600,
          ),
          SizedBox(height: height * 0.02),
          if (order.driverReview!.review.isEmpty)
            // Subheading for review your order
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                MyTextPoppines(
                  text:
                      "Rate the delivery experience by rating the delivery partner",
                  fontSize: width * 0.028,
                  color: AppColor.greyColor,
                  fontWeight: FontWeight.w500,
                ),
                SizedBox(height: height * 0.015),
                // Rating Review
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    SizedBox(width: width * 0.02),
                    // Product Name
                    Expanded(
                      flex: 2,
                      child: MyTextPoppines(
                        text: order.driverReview!.review,
                        fontSize: width * 0.032,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    // Rating Bar
                    Expanded(
                      child: RatingBar.builder(
                        initialRating: 0,
                        minRating: 1,
                        itemSize: width * 0.05,
                        direction: Axis.horizontal,
                        updateOnDrag: true,
                        unratedColor: AppColor.greyColor,
                        glow: false,
                        allowHalfRating: true,
                        itemBuilder: (context, _) => Padding(
                          padding: EdgeInsets.only(right: width * 0.01),
                          child: const Icon(
                            Icons.star_rounded,
                            color: AppColor.golden,
                          ),
                        ),
                        onRatingUpdate: (rating) {},
                      ),
                    ),
                  ],
                ),

                // Review Text Field
                Form(
                  child: MyTextFeild(
                    controller: controller.reviewController,
                    headingText: "Tell us about your experience",
                    maxLines: 3,
                    validator: Validator.nullValidator,
                  ),
                ),
                SizedBox(height: height * 0.02),
                // Submit Button
                CustomBorderButton(
                  fontSize: width * 0.032,
                  vspacing: height * 0.014,
                  fontWeight: FontWeight.w500,
                  text: "Submit",
                  borderColor: AppColor.redColor,
                  onTap: () => MySnackBar.customToast(
                      message: "This Feature is under development"),
                ),
                SizedBox(height: height * 0.01),
              ],
            )
          else
            // If all items are rated
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                MyTextPoppines(
                  text: "You have already reviewed delivery partner",
                  fontSize: width * 0.028,
                  color: AppColor.greyColor,
                  fontWeight: FontWeight.w500,
                ),
                SizedBox(height: height * 0.015),
                // Rating Review
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    // Product Name
                    Expanded(
                      flex: 2,
                      child: MyTextPoppines(
                        text: order.driverReview!.review,
                        fontSize: width * 0.032,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    // Rating Bar
                    Expanded(
                      child: RatingBarIndicator(
                        rating: double.parse(order.driverReview!.rating),
                        itemSize: width * 0.05,
                        unratedColor: AppColor.greyColor,
                        itemBuilder: (context, _) => Padding(
                          padding: EdgeInsets.only(right: width * 0.01),
                          child: const Icon(
                            Icons.star_rounded,
                            color: AppColor.golden,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: height * 0.01),
                // Review Text
                MyTextPoppines(
                  text: order.cart.items[0].product.ratingReview!.review
                      .toUpperCase(),
                  fontSize: width * 0.032,
                  fontWeight: FontWeight.w500,
                ),
                SizedBox(height: height * 0.015),
              ],
            ),
        ],
      ),
    );
  }
}
