import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tree_blazz_01/data/models/order_model.dart';
import 'package:tree_blazz_01/features/shop/order/controller/order_controller.dart';
import 'package:tree_blazz_01/features/shop/order/view/screens/order_detail_screen.dart';
import 'package:tree_blazz_01/utils/comman/my_text.dart';
import 'package:tree_blazz_01/utils/comman/widgets/app_cache_image.dart';
import 'package:tree_blazz_01/utils/constant/app_colors.dart';
import 'package:tree_blazz_01/utils/constant/enum.dart';
import 'package:tree_blazz_01/utils/utils.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tree_blazz_01/data/models/order_model.dart';
import 'package:tree_blazz_01/features/shop/order/controller/order_controller.dart';
import 'package:tree_blazz_01/features/shop/order/view/screens/order_detail_screen.dart';
import 'package:tree_blazz_01/features/shop/order/view/widget/order_cards.dart';
import 'package:tree_blazz_01/utils/comman/my_appbar.dart';
import 'package:tree_blazz_01/utils/comman/my_button.dart';
import 'package:tree_blazz_01/utils/comman/my_text.dart';
import 'package:tree_blazz_01/utils/comman/shimmer/app_shimmer_effect.dart';
import 'package:tree_blazz_01/utils/comman/widgets/app_cache_image.dart';
import 'package:tree_blazz_01/utils/comman/widgets/no_item_found.dart';
import 'package:tree_blazz_01/utils/constant/app_colors.dart';
import 'package:tree_blazz_01/utils/utils.dart';

class OrderCard extends StatelessWidget {
  final OrderModel order;
  const OrderCard({
    super.key,
    required this.order,
  });

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    final controller = OrderController.instance;

    return InkWell(
      onTap: () {
        controller.setSelectedOrder(order);
        Get.to(() => OrderDetailScreen());
      },
      child: Container(
        padding: EdgeInsets.symmetric(
          vertical: height * 0.02,
          horizontal: width * 0.035,
        ),
        margin: EdgeInsets.symmetric(vertical: height * 0.01),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(width * 0.03),
          color: AppColor.greyColor.withOpacity(0.15),
        ),
        child: Column(
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Order Image
                    ClipRRect(
                      borderRadius: BorderRadius.circular(width * 0.02),
                      child: AppCacheImage(
                        width: width * 0.15,
                        height: height * 0.075,
                        image: order.cart.items.isNotEmpty
                            ? order.cart.items.first.product.thumbnailImg
                            : 'fallback_image_url',
                        isNetworkImage: true,
                      ),
                    ),
                    SizedBox(width: width * 0.03),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Order Id
                        SizedBox(
                          width: width * 0.4,
                          child: MyTextPoppines(
                            text: "Order Id : ${order.id.substring(0, 5)}",
                            fontSize: width * 0.032,
                            fontWeight: FontWeight.w600,
                            maxLines: 1,
                          ),
                        ),
                        SizedBox(height: height * 0.005),
                        // Order Status
                        BuildOrderStatusRow.checkOrderStatus(
                          order.statusHistory.first.status,
                          width,
                        ),
                        SizedBox(height: height * 0.005),
                        // No of Ordered Items in Order
                        MyTextPoppines(
                          text: "${order.cart.items.length} Items",
                          fontSize: width * 0.028,
                          color: AppColor.greyColor,
                          fontWeight: FontWeight.w600,
                        ),
                        SizedBox(height: height * 0.007),
                      ],
                    ),
                  ],
                ),
                // Order Total Amount
                MyTextPoppines(
                  text: "\$ ${order.cart.total.toStringAsFixed(2)}",
                  fontSize: width * 0.04,
                  fontWeight: FontWeight.w600,
                  maxLines: 1,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class BuildOrderStatusRow {
  static Row checkOrderStatus(NewOrderStatus orderStatus, double width) {
    Color statusColor = AppColor.getOrderStatusColor(orderStatus);
    String statusText = Utils.getOrderStatusString(orderStatus);

    return Row(
      children: [
        CircleAvatar(
          radius: width * 0.008,
          backgroundColor: statusColor,
        ),
        SizedBox(width: width * 0.01),
        MyTextPoppines(
          text: statusText,
          fontSize: width * 0.028,
          color: statusColor,
          fontWeight: FontWeight.w600,
        ),
      ],
    );
  }
}

class NewOrderCard extends StatelessWidget {
  final OrderModel order;
  const NewOrderCard({super.key, required this.order});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    final controller = OrderController.instance;

    return GestureDetector(
      onTap: () {
        controller.setSelectedOrder(order);
        Get.to(() => const OrderDetailScreen());
      },
      child: Container(
        //height: height * 0.35,
        margin: EdgeInsets.symmetric(vertical: height * 0.02),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          color: AppColor.white,
          border: Border.all(
            color: AppColor.greyColor.withOpacity(0.8),
            width: 1,
          ),
          // Box shadow
          boxShadow: [
            BoxShadow(
              color: AppColor.greyColor.withOpacity(0.2),
              blurRadius: 15,
              spreadRadius: 2,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Column(
          children: [
            // -- Order Image and Details
            Container(
              width: width,
              decoration: BoxDecoration(
                color: AppColor.getOrderStatusColor(
                        order.statusHistory.first.status)
                    .withOpacity(0.1),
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
                      // Order Image
                      ClipRRect(
                        borderRadius: BorderRadius.circular(width * 0.02),
                        child: AppCacheImage(
                          width: width * 0.15,
                          height: height * 0.08,
                          image: order.cart.items.isNotEmpty
                              ? order.cart.items.first.product.thumbnailImg
                              : 'fallback_image_url',
                          isNetworkImage: true,
                        ),
                      ),
                      SizedBox(width: width * 0.03),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Order Id
                          SizedBox(
                            width: width * 0.4,
                            child: MyTextPoppines(
                              text: order.cart.items.first.product.storeName,
                              fontSize: width * 0.035,
                              fontWeight: FontWeight.w600,
                              maxLines: 1,
                            ),
                          ),
                          SizedBox(height: height * 0.005),
                          SizedBox(
                            width: width * 0.4,
                            child: MyTextPoppines(
                              text:
                                  "${order.pickupAddress.city}, ${order.pickupAddress.state}",
                              fontSize: width * 0.03,
                              fontWeight: FontWeight.w500,
                              color: AppColor.black.withOpacity(0.6),
                              maxLines: 1,
                            ),
                          ),
                          SizedBox(height: height * 0.005),
                          SizedBox(
                            width: width * 0.4,
                            child: MyTextPoppines(
                              text: "Order Id : ${order.id.substring(0, 5)}",
                              fontSize: width * 0.03,
                              fontWeight: FontWeight.w500,
                              color: AppColor.black.withOpacity(0.6),
                              maxLines: 1,
                            ),
                          ),
                          SizedBox(height: height * 0.005),
                        ],
                      ),
                    ],
                  ),
                  // Order Total Amount
                  Container(
                    padding: EdgeInsets.symmetric(
                      vertical: height * 0.006,
                      horizontal: width * 0.03,
                    ),
                    decoration: BoxDecoration(
                        color: AppColor.greyColor.withOpacity(0.2)),
                    child: MyTextPoppines(
                      text: Utils.getOrderStatusString(
                              order.statusHistory.first.status)
                          .toUpperCase(),
                      fontSize: width * 0.028,
                      fontWeight: FontWeight.w600,
                      color: AppColor.black.withOpacity(0.6),
                    ),
                  ),
                ],
              ),
            ),
            Divider(
              thickness: 1,
              color: AppColor.greyColor.withOpacity(0.5),
              height: 0,
            ),
            // -- Items
            ListView.builder(
              shrinkWrap: true,
              padding: EdgeInsets.symmetric(
                vertical: height * 0.02,
                horizontal: width * 0.04,
              ),
              itemCount: order.cart.items.length,
              itemBuilder: (context, index) {
                final item = order.cart.items[index];
                return Row(
                  children: [
                    // Icon(Icons.l)
                    MyTextPoppines(
                      text: "${item.quantity}  X  ",
                      fontSize: width * 0.035,
                      fontWeight: FontWeight.w500,
                      color: AppColor.black.withOpacity(0.6),
                    ),
                    MyTextPoppines(
                      text: item.product.name,
                      fontSize: width * 0.035,
                      fontWeight: FontWeight.w600,
                      color: AppColor.black,
                    ),
                  ],
                );
              },
            ),
            Divider(
              thickness: 1,
              color: AppColor.greyColor.withOpacity(0.5),
              height: 0,
            ),
            // -- Time and Date of Order + Price
            Padding(
              padding: EdgeInsets.symmetric(
                vertical: height * 0.015,
                horizontal: width * 0.04,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  MyTextPoppines(
                    text: Utils.formatDateTime(order.placedAt),
                    fontSize: width * 0.032,
                    fontWeight: FontWeight.w500,
                    color: AppColor.black.withOpacity(0.6),
                  ),
                  MyTextPoppines(
                    text: "Total : \$${order.cart.total.toStringAsFixed(2)}",
                    fontSize: width * 0.032,
                    fontWeight: FontWeight.w500,
                    color: AppColor.black.withOpacity(0.6),
                  ),
                ],
              ),
            ),
            // Divider(
            //   thickness: 1,
            //   color: AppColor.greyColor.withOpacity(0.5),
            //   height: 0,
            // ),
            // -- View Order and ReOrder buttons
            // Padding(
            //   padding: EdgeInsets.symmetric(
            //     vertical: height * 0.015,
            //     horizontal: width * 0.04,
            //   ),
            //   child: Row(
            //     mainAxisAlignment: MainAxisAlignment.end,
            //     children: [
            //       // View Order
            //       CustomButton(
            //         vspacing: height * 0.01,
            //         text: "View Order",
            //         hspacing: width * 0.05,
            //         fontSize: width * 0.035,
            //         onTap: () {
            //           controller.setSelectedOrder(order);
            //           Get.to(() => const OrderDetailScreen());
            //         },
            //       ),
            //       // SizedBox(width: width * 0.04),
            //       // // ReOrder
            //       // CustomButton(
            //       //   vspacing: height * 0.01,
            //       //   text: "ReOrder",
            //       //   hspacing: width * 0.05,
            //       //   fontSize: width * 0.035,
            //       //   onTap: () {},
            //       // )
            //     ],
            //   ),
            // ),
          ],
        ),
      ),
    );
  }
}
