import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tree_blazz_01/data/models/order_model.dart';
import 'package:tree_blazz_01/features/dynamic/shop/order/controller/order_controller.dart';
import 'package:tree_blazz_01/features/dynamic/shop/order/view/screens/order_detail_screen.dart';
import 'package:tree_blazz_01/utils/comman/my_text.dart';
import 'package:tree_blazz_01/utils/comman/widgets/app_cache_image.dart';
import 'package:tree_blazz_01/utils/constant/app_colors.dart';
import 'package:tree_blazz_01/utils/constant/enum.dart';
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
