import 'dart:ffi';
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:get/get.dart';
import 'package:tree_blazz_01/data/models/order_model.dart';
import 'package:tree_blazz_01/data/models/products.dart';
import 'package:tree_blazz_01/features/dynamic/shop/order/controller/order_controller.dart';
import 'package:tree_blazz_01/features/dynamic/shop/order/controller/rating_review_controller.dart';
import 'package:tree_blazz_01/utils/comman/my_button.dart';
import 'package:tree_blazz_01/utils/comman/my_text.dart';
import 'package:tree_blazz_01/utils/comman/my_textfeild.dart';
import 'package:tree_blazz_01/utils/constant/app_colors.dart';
import 'package:tree_blazz_01/utils/validators/validators.dart';

class OrderReviewCard extends StatelessWidget {
  const OrderReviewCard({super.key});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    Get.put(RatingReviewController());
    final orderController = OrderController.instance;
    final order = orderController.selectedOrder.value;

    bool allItemsRated(OrderModel order) {
      for (var item in order.cart.items) {
        if (item.product.ratingReview!.orderId != order.id) return false;
      }
      return true; // If all items are rated, return true
    }

    return Padding(
      padding: EdgeInsets.symmetric(
        vertical: height * 0.01,
        horizontal: width * 0.045,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: height * 0.01),
          Obx(
            () => MyTextPoppines(
              text: orderController.selectedOrder.value.cart.items.any(
                (element) => element.product.ratingReview!.orderId == order.id,
              )
                  ? "Order Reviewed"
                  : "Review Your Order",
              fontSize: width * 0.04,
              fontWeight: FontWeight.w600,
            ),
          ),
          SizedBox(height: height * 0.02),
          Obx(
            () {
              if (orderController.selectedOrder.value.cart.items.any(
                (element) => element.product.ratingReview!.orderId != order.id,
              )) {
                return PostReviewOrderCard();
              } else {
                return ShowOrderReviewCard();
              }
            },
          ),
        ],
      ),
    );
  }
}

class PostReviewOrderCard extends StatelessWidget {
  const PostReviewOrderCard({super.key});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    final controller = RatingReviewController.instance;
    final orderController = OrderController.instance;
    final order = orderController.selectedOrder.value;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Subheading for review your order
        MyTextPoppines(
          text: "Review your ordered Products",
          fontSize: width * 0.028,
          color: AppColor.greyColor,
          fontWeight: FontWeight.w500,
        ),
        SizedBox(height: height * 0.015),
        // Rating Review
        ListView.builder(
          shrinkWrap: true,
          itemCount: order.cart.items.length,
          itemBuilder: (context, index) {
            return Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                SizedBox(width: width * 0.02),
                // Product Name
                Expanded(
                  flex: 2,
                  child: MyTextPoppines(
                    text:
                        "${order.cart.items[index].quantity} X ${order.cart.items[index].product.name}",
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
                    onRatingUpdate: (rating) {
                      order.cart.items[index].rating = rating;
                    },
                  ),
                ),
              ],
            );
          },
        ),
        // Review Text Field
        Form(
          key: controller.formKey,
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
          onTap: () => controller.postReviews(order),
        ),
        SizedBox(height: height * 0.01),
      ],
    );
  }
}

class ShowOrderReviewCard extends StatelessWidget {
  const ShowOrderReviewCard({super.key});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    final orderController = OrderController.instance;
    final order = orderController.selectedOrder.value;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        MyTextPoppines(
          text: "You have already reviewed this order",
          fontSize: width * 0.028,
          color: AppColor.greyColor,
          fontWeight: FontWeight.w500,
        ),
        SizedBox(height: height * 0.015),
        // Rating Review
        ListView.builder(
          shrinkWrap: true,
          itemCount: order.cart.items.length,
          itemBuilder: (context, index) {
            return Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // Product Name
                Expanded(
                  flex: 2,
                  child: MyTextPoppines(
                    text:
                        "${order.cart.items[index].quantity} X ${order.cart.items[index].product.name}",
                    fontSize: width * 0.032,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                // Rating Bar
                Expanded(
                  child: RatingBarIndicator(
                    rating: order.cart.items[index].rating,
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
            );
          },
        ),
        SizedBox(height: height * 0.01),
        // Review Text
        MyTextPoppines(
          text: order.cart.items.isNotEmpty
              ? order.cart.items[0].product.ratingReview!.review.toUpperCase()
              : "Something went wrong",
          fontSize: width * 0.032,
          fontWeight: FontWeight.w500,
        ),
        SizedBox(height: height * 0.015),
      ],
    );
  }
}
