import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tree_blazz_01/data/models/order_model.dart';
import 'package:tree_blazz_01/features/shop/order/controller/order_controller.dart';
import 'package:tree_blazz_01/features/shop/order/view/screens/order_detail_screen.dart';
import 'package:tree_blazz_01/utils/comman/my_text.dart';
import 'package:tree_blazz_01/utils/comman/image/app_cache_image.dart';
import 'package:tree_blazz_01/utils/constant/app_colors.dart';
import 'package:tree_blazz_01/utils/constant/enum.dart';
import 'package:tree_blazz_01/utils/utils.dart';

import '../../../../../data/models/address_model.dart';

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

    // Flatten items from subOrders
    final allItems = order.subOrders.expand((s) => s.items).toList();

    return InkWell(
      onTap: () {
        controller.setSelectedOrder(order);
        Get.to(() => const OrderDetailScreen());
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
                    // Order Image - from first product if available
                    ClipRRect(
                      borderRadius: BorderRadius.circular(width * 0.02),
                      child: AppCacheImage(
                        width: width * 0.15,
                        height: height * 0.075,
                        image: allItems.isNotEmpty
                            ? allItems.first.product.thumbnailImg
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
                        // Order Status (take first status from order history)
                        BuildOrderStatusRow.checkOrderStatus(
                          order.statusHistory.isNotEmpty
                              ? order.statusHistory.first.status
                              : NewOrderStatus.placed,
                          width,
                        ),
                        SizedBox(height: height * 0.005),
                        // No of Items
                        MyTextPoppines(
                          text: "${allItems.length} Items",
                          fontSize: width * 0.028,
                          color: AppColor.greyColor,
                          fontWeight: FontWeight.w600,
                        ),
                        SizedBox(height: height * 0.007),
                      ],
                    ),
                  ],
                ),
                // Order Total Amount (sum from all subOrders)
                MyTextPoppines(
                  text: "\$ ${order.subOrders.fold<double>(0, (sum, subOrder) => sum + (subOrder.items.fold(0, (s, i) => s + i.product.price * i.quantity))).toStringAsFixed(2)}",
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

    final allItems = order.subOrders.expand((s) => s.items).toList();
    final address = order.subOrders.isNotEmpty
        ? order.subOrders.first.deliveryAddress
        : AddressModel.empty();

    return GestureDetector(
      onTap: () {
        controller.setSelectedOrder(order);
        Get.to(() => const OrderDetailScreen());
      },
      child: Container(
        margin: EdgeInsets.symmetric(vertical: height * 0.02),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          color: AppColor.white,
          border: Border.all(
            color: AppColor.greyColor.withOpacity(0.8),
            width: 1,
          ),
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
            Container(
              width: width,
              decoration: BoxDecoration(
                color: AppColor.getOrderStatusColor(
                    order.statusHistory.isNotEmpty
                        ? order.statusHistory.first.status
                        : NewOrderStatus.placed)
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
                      // Order Image - from first product if available
                      ClipRRect(
                        borderRadius: BorderRadius.circular(width * 0.02),
                        child: AppCacheImage(
                          width: width * 0.15,
                          height: height * 0.08,
                          image: allItems.isNotEmpty
                              ? allItems.first.product.thumbnailImg
                              : 'fallback_image_url',
                          isNetworkImage: true,
                        ),
                      ),
                      SizedBox(width: width * 0.02),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          if (allItems.isNotEmpty)
                            SizedBox(
                              width: width * 0.4,
                              child: MyTextPoppines(
                                text: allItems.first.product.storeName,
                                fontSize: width * 0.035,
                                fontWeight: FontWeight.w600,
                                maxLines: 1,
                              ),
                            ),
                          SizedBox(height: height * 0.005),
                          SizedBox(
                            width: width * 0.35,
                            child: MyTextPoppines(
                              text: "${address.city}, ${address.state}",
                              fontSize: width * 0.03,
                              fontWeight: FontWeight.w500,
                              color: AppColor.black.withOpacity(0.6),
                              maxLines: 2,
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
                  Container(
                    width: width * 0.25,
                    padding: EdgeInsets.symmetric(
                      vertical: height * 0.006,
                      horizontal: width * 0.03,
                    ),
                    decoration: BoxDecoration(
                        color: AppColor.greyColor.withOpacity(0.2)),
                    child: MyTextPoppines(
                      text: Utils.getOrderStatusString(
                          order.statusHistory.isNotEmpty
                              ? order.statusHistory.last.status
                              : NewOrderStatus.placed)
                          .toUpperCase(),
                      fontSize: width * 0.028,
                      fontWeight: FontWeight.w600,
                      maxLines: 1,
                      textAlign: TextAlign.center,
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
            // Items list
            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              padding: EdgeInsets.symmetric(
                vertical: height * 0.02,
                horizontal: width * 0.04,
              ),
              itemCount: allItems.length,
              itemBuilder: (context, index) {
                final item = allItems[index];
                return Row(
                  children: [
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
                    text:
                    "Total : \$${order.subOrders.fold<double>(0, (sum, sub) => sum + sub.items.fold<double>(0, (s, i) => s + i.product.price * i.quantity)).toStringAsFixed(2)}",
                    fontSize: width * 0.032,
                    fontWeight: FontWeight.w500,
                    color: AppColor.black.withOpacity(0.6),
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

