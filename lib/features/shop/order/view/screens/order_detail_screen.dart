import 'package:flutter/material.dart';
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

import '../../../../../data/models/cart_item_model.dart';
import '../../../../../data/models/cart_model.dart';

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

      // Flatten all items from subOrders
      final allItems = order.subOrders.expand((s) => s.items).toList();

      // Decide which delivery address to show, e.g. first subOrder's delivery address
      final deliveryAddress = order.subOrders.isNotEmpty
          ? order.subOrders.first.deliveryAddress
          : null;

      // Decide cart model if needed (some widgets require cart model, adapt or create fake)
      // For now, create a simple aggregated cart model for price details and product list
      final aggregatedCart = CartModel(
        userId: order.userId,
        storeId: order.subOrders.map((s) => s.storeId).toList(),
        items: allItems.map((item) {
          // Map OrderItemModel to CartItemModel if required by widgets
          return CartItemModel(
            product: item.product,
            quantity: item.quantity,
            rating: item.rating,
          );
        }).toList(),
        promoCode: null,
        subTotal: 0,
        tax: 0,
        discount: 0,
        shipping: 0,
        total: 0,
      );

      return Scaffold(
        appBar: const MyAppBar(text: "Order"),
        body: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Order Details
              const OrderDetailsOrderInfoCard(),

              // Order Review (show only if delivered)
              // Obx(
              //       () =>
              Visibility(
                visible: order.statusHistory
                    .any((e) => e.status == NewOrderStatus.delivered),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    spacing,
                    const OrderReviewCard(),
                  ],
                ),
              ),
              // ),

              // Partner Review (show only if delivered)
              // Obx(
              //       () =>

              Visibility(
                visible: order.statusHistory
                    .any((e) => e.status == NewOrderStatus.delivered),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    spacing,
                    DeliveryPatnerReviewCard(order: order),
                  ],
                ),
              ),
              // ),

              spacing,

              // Delivery Address (from first suborder or null check)
              if (deliveryAddress != null)
                OrderDetailAddressCard(deliveryAddress: deliveryAddress),

              spacing,

              // Product List (pass aggregated cart items)
              OrderDetailProductsList(suborders: order.subOrders,orderId: order.id,),

              spacing,

              // Price Details (pass aggregated cart, consider calculating actual totals)
              OrderDetailPriceDetailsCard(cart: aggregatedCart),

              spacing,

              // Cancel Order button shown only if exactly one status history record (usually placed)
              // if (order.statusHistory.length == 1)
              //   Column(
              //     children: [
              //       Padding(
              //         padding: EdgeInsets.symmetric(horizontal: width * 0.045),
              //         child: CustomBorderButton(
              //           text: "Cancel Order",
              //           onTap: () =>
              //               Get.to(() => CancelOrderScreen(orderId: order)),
              //         ),
              //       ),
              //       spacing,
              //     ],
              //   ),
              //
              // Padding(
              //   padding: EdgeInsets.symmetric(horizontal: width * 0.045),
              //   child: CustomButton(
              //     text: "Track Order",
              //     onTap: () {
              //       Get.to(
              //         () => TrackOrderScreen(
              //           orderStatus: order.statusHistory.isNotEmpty
              //               ? order.statusHistory.last.status
              //               : NewOrderStatus.placed,
              //           orderId: order.id,
              //         ),
              //       );
              //     },
              //   ),
              // ),

              spacing,
            ],
          ),
        ),
      );
    });
  }
}
