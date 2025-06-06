import 'dart:ffi';
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:get/get.dart';
import 'package:tree_blazz_01/data/models/order_model.dart';
import 'package:tree_blazz_01/data/models/products.dart';
import 'package:tree_blazz_01/features/shop/order/controller/order_controller.dart';
import 'package:tree_blazz_01/features/shop/order/controller/rating_review_controller.dart';
import 'package:tree_blazz_01/utils/comman/my_button.dart';
import 'package:tree_blazz_01/utils/comman/my_text.dart';
import 'package:tree_blazz_01/utils/comman/my_textfeild.dart';
import 'package:tree_blazz_01/utils/constant/app_colors.dart';
import 'package:tree_blazz_01/utils/validators/validators.dart';

import '../../../../../data/models/order_item_model.dart';
import '../../../../../data/models/rating_review_model.dart';

class OrderReviewCard extends StatelessWidget {
  const OrderReviewCard({super.key});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    final ratingController = Get.put(RatingReviewController());
    final orderController = OrderController.instance;
    final order = orderController.selectedOrder.value;

    // Flatten all items from sub-orders
    final allOrderItems = order.subOrders
        .expand((subOrder) => subOrder.items)
        .toList();

    // Check if all products are reviewed (ratingReview with matching orderId exists)
    bool allItemsReviewed() {
      return allOrderItems.every((item) =>
      item.product.ratingReview != null &&
          item.product.ratingReview!.orderId == order.id);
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
          Obx(() {
            return MyTextPoppines(
              text: allItemsReviewed() ? "Order Reviewed" : "Review Your Order",
              fontSize: width * 0.04,
              fontWeight: FontWeight.w600,
            );
          }),
          SizedBox(height: height * 0.02),
          Obx(() {
            return allItemsReviewed()
                ? ShowOrderReviewCard(orderItems: allOrderItems, orderId: order.id)
                : PostReviewOrderCard(orderItems: allOrderItems, orderId: order.id);
          }),
        ],
      ),
    );
  }
}

class PostReviewOrderCard extends StatelessWidget {
  final List<OrderItemModel> orderItems;
  final String orderId;

  const PostReviewOrderCard({
    super.key,
    required this.orderItems,
    required this.orderId,
  });

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    final controller = RatingReviewController.instance;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        MyTextPoppines(
          text: "Review your ordered Products",
          fontSize: width * 0.028,
          color: AppColor.greyColor,
          fontWeight: FontWeight.w500,
        ),
        SizedBox(height: height * 0.015),
        ListView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: orderItems.length,
          itemBuilder: (context, index) {
            final item = orderItems[index];
            return Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                SizedBox(width: width * 0.02),
                Expanded(
                  flex: 2,
                  child: MyTextPoppines(
                    text: "${item.quantity} X ${item.product.name}",
                    fontSize: width * 0.032,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                Expanded(
                  child: RatingBar.builder(
                    initialRating: item.product.ratingReview?.rating != null
                        ? double.tryParse(item.product.ratingReview!.rating) ?? 0
                        : 0,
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
                      item.product.ratingReview ??= RatingReviewModel.empty();
                      item.product.ratingReview =
                          item.product.ratingReview!.copyWith(
                            rating: rating.toString(),
                            orderId: orderId,
                          );
                      item.rating = rating;
                    },
                  ),
                ),
              ],
            );
          },
        ),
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
        CustomBorderButton(
          fontSize: width * 0.032,
          vspacing: height * 0.014,
          fontWeight: FontWeight.w500,
          text: "Submit",
          borderColor: AppColor.redColor,
          onTap: () => controller.postReviews(orderItems, orderId),
        ),
        SizedBox(height: height * 0.01),
      ],
    );
  }
}

class ShowOrderReviewCard extends StatelessWidget {
  final List<OrderItemModel> orderItems;
  final String orderId;

  const ShowOrderReviewCard({
    super.key,
    required this.orderItems,
    required this.orderId,
  });

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;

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
        ListView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: orderItems.length,
          itemBuilder: (context, index) {
            final item = orderItems[index];
            return Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  flex: 2,
                  child: MyTextPoppines(
                    text: "${item.quantity} X ${item.product.name}",
                    fontSize: width * 0.032,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                Expanded(
                  child: RatingBarIndicator(
                    rating: double.tryParse(item.product.ratingReview?.rating ?? '0') ?? 0,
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
        MyTextPoppines(
          text: orderItems.isNotEmpty
              ? orderItems[0].product.ratingReview?.review.toUpperCase() ?? "No review available"
              : "Something went wrong",
          fontSize: width * 0.032,
          fontWeight: FontWeight.w500,
        ),
        SizedBox(height: height * 0.015),
      ],
    );
  }
}



