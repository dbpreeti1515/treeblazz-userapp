import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:get/get.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:tree_blazz_01/data/models/order_model.dart';
import 'package:tree_blazz_01/data/models/rating_review_model.dart';
import 'package:tree_blazz_01/features/dynamic/personalization/edit%20profile/view/screen/edit_profile_screen.dart';
import 'package:tree_blazz_01/features/dynamic/shop/checkout/view/widgets/order_detail_price_detail_card.dart';
import 'package:tree_blazz_01/features/dynamic/shop/order/controller/rating_review_controller.dart';
import 'package:tree_blazz_01/features/dynamic/shop/order/view/widget/order_detail_address_card.dart';
import 'package:tree_blazz_01/features/dynamic/shop/order/view/widget/order_detail_products_card.dart';
import 'package:tree_blazz_01/features/dynamic/shop/order/view/widget/order_details_order_info_card.dart';
import 'package:tree_blazz_01/utils/comman/app_snackbar.dart';
import 'package:tree_blazz_01/utils/comman/app_toastbar.dart';
import 'package:tree_blazz_01/utils/comman/my_appbar.dart';
import 'package:tree_blazz_01/utils/comman/my_button.dart';
import 'package:tree_blazz_01/utils/comman/my_text.dart';
import 'package:tree_blazz_01/utils/comman/my_textfeild.dart';
import 'package:tree_blazz_01/utils/constant/app_colors.dart';
import 'package:tree_blazz_01/utils/utils.dart';

class OrderDetailScreen extends StatelessWidget {
  static const String routeName = '/orderDetail';
  final OrderModel order;
  const OrderDetailScreen({super.key, required this.order});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    final spacing = Container(
      height: height * 0.02,
      color: AppColor.scaffoldBg,
    );
    return Scaffold(
      appBar: const MyAppBar(text: "Order Details"),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Order Details
            OrderDetailsOrderInfoCard(order: order),
            spacing,
            // Order Review
            OrderReviewCard(order: order),
            spacing,
            // Delivery Address
            OrderDetailAddressCard(deliveryAddress: order.deliveryAddress),
            // Shopping list
            spacing,
            OrderDetaileProductsList(products: order.cart.items),
            // Delivery option
            spacing,
            // const CheckoutDeliveryDeliveryOptionsCard(),
            //spacing,
            // Payment Mode
            // const CheckoutPaymentMethodCard(),
            // spacing,
            OrderDetailPriceDetailsCard(cart: order.cart),
            spacing,
            Padding(
              padding: EdgeInsets.symmetric(
                horizontal: width * 0.045,
              ),
              child: CustomButton(
                text: "Track Order",
                onTap: () {},
              ),
            ),
            spacing,
          ],
        ),
      ),
      // bottomNavigationBar: Padding(
      //   padding: EdgeInsets.symmetric(
      //     horizontal: width * 0.05,
      //     vertical: height * 0.01,
      //   ),
      //   child: SizedBox(
      //     height: height * 0.065,
      //     child: CustomButton(
      //       text: "Track Order",
      //       onTap: () {},
      //     ),
      //   ),
      // ),
    );
  }
}

class OrderReviewCard extends StatelessWidget {
  final OrderModel order;
  const OrderReviewCard({
    super.key,
    required this.order,
  });

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    final controller = Get.put(RatingReviewController());

    // bool allItemsRated(OrderModel order) {
    //   // Iterate through each item in the order's cart
    //   for (var item in order.cart.items) {
    //     print(order.cart.items.length);
    //     // Check if the item's rating review list is empty
    //     // or if there is no rating review with a matching orderId
    //     if (item.product.ratingReview == null ||
    //         item.product.ratingReview!.isEmpty ||
    //         !item.product.ratingReview!
    //             .any((review) => review.orderId == order.id)) {
    //       // print(item.product.ratingReview!.isEmpty);
    //       print("Order ID: ${order.id}");
    //       print(item.product.ratingReview!.map((e) => e.orderId));
    //       print(false);
    //       return false; // If any item is not rated, return false
    //     }
    //   }
    //   //  print(true);
    //   return true; // If all items are rated, return true
    // }

    return Padding(
      padding: EdgeInsets.symmetric(
        vertical: height * 0.01,
        horizontal: width * 0.045,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: height * 0.01),
          // MyTextPoppines(
          //   // Check the Condition By Matching the rating of the product by order id
          //   text:
          //       !allItemsRated(order) ? "Review Your Order" : "Order Reviewed",
          //   fontSize: width * 0.04,
          //   fontWeight: FontWeight.w600,
          // ),
          SizedBox(height: height * 0.02),
          //      if (order.cart.items.any((element) => element.rating == 0))
          // Subheading for review your order
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              MyTextPoppines(
                text: "Review your ordered Products and Delivery Partner",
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
                            print(order.cart.items[index].rating);
                          },
                        ),
                      ),
                    ],
                  );
                },
              ),
              // Review Text Field
              MyTextFeild(
                controller: controller.reviewController,
                headingText: "Tell us about your experience",
                maxLines: 3,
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
            ],
          ),
        ],
      ),
    );
  }
}
