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

    final spacing = Container(
      height: height * 0.02,
      color: AppColor.scaffoldBg,
    );
    return Obx(() {
      final orderController = OrderController.instance;
      final order = orderController.selectedOrder.value;
      return Scaffold(
        appBar: const MyAppBar(text: "Order"),
        body: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Order Details
              const OrderDetailsOrderInfoCard(),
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
                        text: "Cancel Order",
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
                        orderStatus: order.statusHistory.last.status,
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
      );
    });
  }
}
// @override
// void initState() {
//   if (widget.status?.name == NewOrderStatus.placed.name ||
//       widget.status?.name == NewOrderStatus.cancelled.name) {
//     ///initialize first controller
//     controller = AnimationController(
//       vsync: this,
//       duration: const Duration(seconds: 2),
//     )..addListener(() {
//       if (controller?.value != null && controller!.value > 0.99) {
//         controller?.stop();
//       }
//       setState(() {});
//     });
//   }
//
//
//   else if (widget.status?.name == NewOrderStatus.preparing.name) {
//     ///initialize preparing controller
//     controller = AnimationController(
//       vsync: this,
//       duration: const Duration(seconds: 2),
//     )..addListener(() {
//       if (controller?.value != null && controller!.value > 0.99) {
//         controller?.stop();
//         isFirst = true;
//       }
//       setState(() {});
//     });
//   }
//
//
//   else if (widget.status?.name == NewOrderStatus.driverAssigned.name ||
//       widget.status?.name == NewOrderStatus.orderPickedUp.name) {
//     ///initialize first controller
//     controller = AnimationController(
//       vsync: this,
//       duration: const Duration(seconds: 2),
//     )..addListener(() {
//       if (controller?.value != null && controller!.value > 0.99) {
//         controller?.stop();
//         controller2?.stop();
//         isFirst = true;
//         controller2?.forward(from: 0.0);
//       }
//       setState(() {});
//     });
//
//     ///initialize second controller
//     controller2 = AnimationController(
//       vsync: this,
//       duration: const Duration(seconds: 2),
//     )..addListener(() {
//       if (controller2?.value != null && controller2!.value > 0.99) {
//         controller2?.stop();
//         controller3?.stop();
//         isSecond = true;
//         controller3?.forward(from: 0.0);
//       }
//       setState(() {});
//     });
//   } else if (widget.status?.name == NewOrderStatus.outForDelivery.name ||
//       widget.status?.name == NewOrderStatus.delivered.name) {
//     ///initialize first controller
//     controller = AnimationController(
//       vsync: this,
//       duration: const Duration(seconds: 2),
//     )..addListener(() {
//       if (controller?.value != null && controller!.value > 0.99) {
//         controller?.stop();
//         controller2?.stop();
//         controller3?.stop();
//         isFirst = true;
//         controller2?.forward(from: 0.0);
//       }
//       setState(() {});
//     });
//
//     ///initialize second controller
//     controller2 = AnimationController(
//       vsync: this,
//       duration: const Duration(seconds: 2),
//     )..addListener(() {
//       if (controller2?.value != null && controller2!.value > 0.99) {
//         controller2?.stop();
//         controller3?.stop();
//         isSecond = true;
//         controller3?.forward(from: 0.0);
//       }
//       setState(() {});
//     });
//
//     ///initialize third controller
//     controller3 = AnimationController(
//       vsync: this,
//       duration: const Duration(seconds: 2),
//     )..addListener(() {
//       if (controller3?.value != null && controller3!.value > 0.99) {
//         controller3?.stop();
//         isThird = true;
//       }
//       setState(() {});
//     });
//   }
//
//   controller?.repeat(reverse: false);
//   controller2?.repeat(reverse: false);
//   controller3?.repeat(reverse: false);
//   super.initState();
// }