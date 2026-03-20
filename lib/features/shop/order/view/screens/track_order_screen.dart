import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tree_blazz_01/features/shop/order/controller/order_controller.dart';
import 'package:tree_blazz_01/features/shop/order/repositories/order_repository.dart';
import 'package:tree_blazz_01/utils/constant/app_colors.dart';
import 'package:tree_blazz_01/utils/comman/my_appbar.dart';
import 'package:tree_blazz_01/utils/comman/my_text.dart';

import '../../../../../data/models/order_model.dart';
import '../../../../../utils/constant/enum.dart';
import '../../../../../utils/helper/order_tracker.dart';

class TrackOrderScreen extends StatelessWidget {
  final NewOrderStatus? orderStatus;
  final String? orderId;
  static const String routeName = '/track';
  const TrackOrderScreen({
    super.key,
    this.orderStatus,
    required this.orderId,
  });

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    OrderRepository orderRepository = Get.isRegistered<OrderRepository>() ? OrderRepository.instance : Get.put(OrderRepository());
    OrderController orderController = Get.isRegistered<OrderController>() ? OrderController.instance : Get.put(OrderController());

    List<TextDto> orderList = [TextDto("Your order has been placed")];
    List<TextDto> shippedList = [
      TextDto("Your order has been driver assigned")
    ];
    List<TextDto> outOfDeliveryList = [
      TextDto("Your order is picked up and out for delivery")
    ];
    List<TextDto> deliveredList = [TextDto("Your order has been delivered")];

    return Scaffold(
        appBar: const MyAppBar(text: "Track Order"),
        body: Obx(() {
          return orderController.isOrderFetchingLoading.value
              ? const Center(
                  child: CircularProgressIndicator(),
                )
              : RefreshIndicator(
                  color: Colors.black,
                  backgroundColor: AppColor.white,
                  onRefresh: () async {
                    OrderModel order =
                        await orderRepository.fetchOrderById(orderId ?? "");
                    orderController.isOrderFetchingLoading.value = true;
                    orderController.fetchOrders();
                    orderController.setSelectedOrder(order);
                    orderController.isOrderFetchingLoading.value = false;
                  },
                  child: SingleChildScrollView(
                    physics: const AlwaysScrollableScrollPhysics(), // Add this
                    child: Padding(
                      padding: EdgeInsets.symmetric(horizontal: width * 0.05),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          SizedBox(height: height * 0.025),
                          Container(
                            padding:
                                EdgeInsets.symmetric(vertical: height * 0.02),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(width * 0.03),
                              border: Border.all(
                                  color: AppColor.greyColor
                                      .withValues(alpha: 0.2)),
                              color: const Color(0xFFFBFBFB),
                            ),
                            child: Column(
                              children: [
                                Padding(
                                  padding: EdgeInsets.symmetric(
                                      horizontal: width * 0.05),
                                  child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      MyTextSansPro(
                                        text: "Order ID :",
                                        fontSize: width * 0.038,
                                        fontWeight: FontWeight.w600,
                                        color: AppColor.black,
                                      ),
                                      MyTextSansPro(
                                        text: orderId ?? "",
                                        fontSize: width * 0.038,
                                        fontWeight: FontWeight.w600,
                                        color: AppColor.greyColor,
                                      ),
                                    ],
                                  ),
                                ),
                                Divider(
                                  height: height * 0.04,
                                  color:
                                      AppColor.greyColor.withValues(alpha: 0.2),
                                ),
                                Padding(
                                  padding: EdgeInsets.symmetric(
                                      horizontal: width * 0.05),
                                  child: OrderTracker(
                                    status:
                                        orderStatus ?? NewOrderStatus.placed,
                                    activeColor: AppColor.redColor,
                                    inActiveColor: AppColor.greyColor
                                        .withValues(alpha: 0.6),
                                    orderTitleAndDateList: orderList,
                                    shippedTitleAndDateList: shippedList,
                                    outOfDeliveryTitleAndDateList:
                                        outOfDeliveryList,
                                    deliveredTitleAndDateList: deliveredList,
                                    subDateTextStyle: TextStyle(
                                      color: AppColor.greyColor,
                                      fontSize: width * 0.03,
                                    ),
                                  ),
                                ),
                                SizedBox(height: height * 0.02),
                              ],
                            ),
                          )
                        ],
                      ),
                    ),
                  ),
                );
        }));
  }
}
