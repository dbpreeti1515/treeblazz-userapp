import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:tree_blazz_01/features/shop/checkout/view/widgets/order_detail_price_detail_card.dart';
import 'package:tree_blazz_01/features/shop/order/controller/order_controller.dart';
import 'package:tree_blazz_01/features/shop/order/view/screens/cancle_order_screen.dart';
import 'package:tree_blazz_01/features/shop/order/view/screens/track_order_screen.dart';
import 'package:tree_blazz_01/features/shop/order/view/widget/delivery_patner_review_card.dart';
import 'package:tree_blazz_01/features/shop/order/view/widget/order_detail_address_card.dart';
import 'package:tree_blazz_01/features/shop/order/view/widget/order_detail_products_card.dart';
import 'package:tree_blazz_01/features/shop/order/view/widget/order_details_order_info_card.dart';
import 'package:tree_blazz_01/features/shop/order/view/widget/order_review_card.dart';
import 'package:tree_blazz_01/utils/comman/my_appbar.dart';
import 'package:tree_blazz_01/utils/comman/my_button.dart';
import 'package:tree_blazz_01/utils/constant/app_colors.dart';
import 'package:tree_blazz_01/utils/constant/enum.dart';
import 'package:tree_blazz_01/utils/popups/warning_popup.dart';

class OrderDetailScreen extends StatelessWidget {
  static const String routeName = '/orderDetail';
  const OrderDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    final orderController = OrderController.instance;
    final order = orderController.selectedOrder.value;
    final spacing = Container(
      height: height * 0.02,
      color: AppColor.scaffoldBg,
    );
    return Scaffold(
      appBar: const MyAppBar(text: "Order"),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Order Details
            OrderDetailsOrderInfoCard(),
            // Order Review
            Obx(
              () => Visibility(
                visible: orderController.selectedOrder.value.statusHistory
                    .map((e) => e.status == NewOrderStatus.delivered)
                    .contains(true),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    spacing,
                    const OrderReviewCard(),
                  ],
                ),
              ),
            ),
            // Patner Review
            Obx(
              () => Visibility(
                visible: orderController.selectedOrder.value.statusHistory
                    .map((e) => e.status == NewOrderStatus.delivered)
                    .contains(true),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    spacing,
                    DeliveryPatnerReviewCard(order: order),
                  ],
                ),
              ),
            ),
            spacing,
            // Delivery Address
            OrderDetailAddressCard(deliveryAddress: order.deliveryAddress),
            // Shopping list
            spacing,
            OrderDetaileProductsList(products: order.cart.items),
            // Price Details
            spacing,
            OrderDetailPriceDetailsCard(cart: order.cart),
            spacing,
            Visibility(
              visible: order.statusHistory.length == 1,
              child: Column(
                children: [
                  Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: width * 0.045,
                    ),
                    child: CustomBorderButton(
                      text: "Cancle Order",
                      onTap: () =>
                          Get.to(() => CancleOrderScreen(order: order)),
                    ),
                  ),
                  spacing,
                ],
              ),
            ),
            Padding(
              padding: EdgeInsets.symmetric(
                horizontal: width * 0.045,
              ),
              child: CustomButton(
                text: "Track Order",
                onTap: () {
                  Get.to(
                    () => TrackOrderScreen(
                      orderStatus: order.statusHistory.first.status,
                      orderId: order.id,
                    ),
                  );
                },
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
