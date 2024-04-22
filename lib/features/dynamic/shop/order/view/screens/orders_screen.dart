import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tree_blazz_01/features/dynamic/shop/order/controller/order_controller.dart';
import 'package:tree_blazz_01/features/dynamic/shop/order/view/widget/order_cards.dart';
import 'package:tree_blazz_01/utils/comman/my_appbar.dart';
import 'package:tree_blazz_01/utils/constant/enum.dart';

import '../widget/order_tab_bar_widget.dart';

class OrdersScreen extends StatelessWidget {
  static const String routeName = '/orders';
  const OrdersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    final orderController = Get.put(OrderController());
    orderController.fetchOrders();
    print(orderController.orders.length);
    List<OrderStatus> orderStatus = [
      OrderStatus.delivered,
      OrderStatus.pending,
      OrderStatus.cancelled,
      OrderStatus.shipped,
      OrderStatus.delivered,
      OrderStatus.outOfDelivery,
    ];
    return Scaffold(
      appBar: const MyAppBarWithoutButton(text: "Orders History"),
      body: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: width * 0.045,
        ),
        child: ListView.builder(
          itemCount: orderController.orders.length,
          itemBuilder: (context, index) {
            final order = orderController.orders[index];
            return OrderCard(
              order: order,
              orderStatus: orderStatus[index],
            );
          },
        ),
      ),
    );
  }
}
