import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:tree_blazz_01/data/models/order_model.dart';
import 'package:tree_blazz_01/features/dynamic/shop/order/view/screens/track_order_screen.dart';
import 'package:tree_blazz_01/utils/comman/widgets/app_box_image.dart';
import 'package:tree_blazz_01/utils/constant/app_colors.dart';
import 'package:tree_blazz_01/utils/constant/app_images.dart';
import 'package:tree_blazz_01/utils/comman/my_button.dart';
import 'package:tree_blazz_01/utils/comman/my_text.dart';
import 'package:tree_blazz_01/utils/constant/enum.dart';
import 'package:tree_blazz_01/utils/extensions/extensions.dart';
import 'package:tree_blazz_01/utils/utils.dart';

class OrderCard extends StatelessWidget {
  final OrderModel order;
  final OrderStatus orderStatus;
  const OrderCard({
    super.key,
    required this.orderStatus,
    required this.order,
  });

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;

    // Map<OrderStatus, Color> statusColors = {
    //   OrderStatus.shipped: Colors.orange,
    //   OrderStatus.outOfDelivery: Colors.blueAccent,
    //   OrderStatus.delivered: Colors.green,
    //   OrderStatus.cancelled: Colors.red,
    // };

    // Map<OrderStatus, String> statusTexts = {
    //   OrderStatus.shipped: "Order Shipped",
    //   OrderStatus.outOfDelivery: "Out for Delivery",
    //   OrderStatus.delivered: "Order Delivered",
    //   OrderStatus.cancelled: "Order Cancelled",
    // };

    // Row checkOrderStatus() {
    //   Color statusColor = statusColors[orderStatus] ?? Colors.grey;
    //   String statusText = statusTexts[orderStatus] ?? "Order Pending";

    //   return Row(
    //     children: [
    //       CircleAvatar(
    //         radius: width * 0.008,
    //         backgroundColor: statusColor,
    //       ),
    //       SizedBox(width: width * 0.01),
    //       MyTextPoppines(
    //         text: statusText,
    //         fontSize: width * 0.028,
    //         color: statusColor,
    //         fontWeight: FontWeight.w600,
    //       ),
    //     ],
    //   );
    // }

    return InkWell(
      onTap: () {
        // Navigator.of(context).pushScreen(
        //   TrackOrderScreen(
        //     orderStatus: orderStatus,
        //   ),
        // );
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
                    ClipRRect(
                      borderRadius: BorderRadius.circular(width * 0.02),
                      child: AppCacheImage(
                        width: width * 0.15,
                        height: height * 0.075,
                        image: order.cart.items.first.image,
                        isNetworkImage: true,
                      ),
                    ),
                    // Img

                    SizedBox(width: width * 0.03),
                    // Brand Name + Total Items + Status of Order
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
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
                        SizedBox(
                          width: width * 0.4,
                          child: MyTextPoppines(
                            text: Utils.formatDateTime(order.placedAt),
                            fontSize: width * 0.032,
                            fontWeight: FontWeight.w600,
                            maxLines: 1,
                          ),
                        ),
                        SizedBox(height: height * 0.005),
                        SizedBox(
                          width: width * 0.4,
                          child: MyTextPoppines(
                            text: order.statusHistory.first.status.toString(),
                            fontSize: width * 0.032,
                            fontWeight: FontWeight.w600,
                            maxLines: 1,
                          ),
                        ),
                        SizedBox(height: height * 0.005),
                        MyTextPoppines(
                          text: "${order.cart.items.length} Items",
                          fontSize: width * 0.028,
                          color: AppColor.greyColor,
                          fontWeight: FontWeight.w600,
                        ),
                        SizedBox(height: height * 0.007),
                        // checkOrderStatus(),
                      ],
                    ),
                  ],
                ),
                MyTextPoppines(
                  text: "\$ ${order.cart.total.toStringAsFixed(2)}",
                  fontSize: width * 0.04,
                  fontWeight: FontWeight.w600,
                  maxLines: 1,
                ),
              ],
            ),
            // Buttons
            SizedBox(height: height * 0.02),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                CustomButton(
                  text: "Re-Order",
                  hspacing: width * 0.11,
                  fontSize: width * 0.035,
                  buttonColor: AppColor.black,
                  borderRadiuss: width * 0.015,
                  onTap: () {},
                ),
                CustomButton(
                  text: "Rate",
                  hspacing: width * 0.16,
                  fontSize: width * 0.035,
                  fontWeight: FontWeight.w600,
                  buttonColor: AppColor.greyColor.withOpacity(0.4),
                  fontColor: AppColor.black,
                  borderRadiuss: width * 0.015,
                  onTap: () => context.pushNamedRoute('/riderReview'),
                )
              ],
            )
          ],
        ),
      ),
    );
  }
}
