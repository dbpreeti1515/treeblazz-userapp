import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tree_blazz_01/features/shop/order/controller/order_controller.dart';
import 'package:tree_blazz_01/features/shop/order/view/widget/order_cards.dart';
import 'package:tree_blazz_01/utils/comman/my_appbar.dart';
import 'package:tree_blazz_01/utils/comman/widgets/no_item_found.dart';
import 'package:tree_blazz_01/utils/constant/app_colors.dart';
import 'package:tree_blazz_01/utils/helper/fading_listview.dart';
import 'package:tree_blazz_01/utils/loaders/shimmer/order_card_shimmer.dart';

class OrdersScreen extends StatelessWidget {
  static const String routeName = '/orders';
  const OrdersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final height = MediaQuery.sizeOf(context).height;
    final orderController = Get.put(OrderController());

    return Scaffold(
      appBar: const MyAppBarWithoutButton(text: "Your Orders"),
      body: RefreshIndicator(
        color: Colors.black,
        backgroundColor: AppColor.white,
        onRefresh: () async {
          orderController.fetchOrders();
        },
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(), // Add this
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: width * 0.045),
            child: Obx(
              () => Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // -- Loading State
                  if (orderController.isOrderFetchingLoading.value)
                    ListView.builder(
                      shrinkWrap: true,
                      itemCount: 4,
                      physics: const NeverScrollableScrollPhysics(),
                      itemBuilder: (_, __) => const NewOrderCardShimmer(),
                    )
                  // -- Orders List
                  else if (orderController.orders.isNotEmpty)
                    // FadingListView(
                    //   child: ListView.builder(
                    //     shrinkWrap: true,
                    //     itemCount: orderController.orders.length,
                    //     physics: const BouncingScrollPhysics(),
                    //     itemBuilder: (context, index) {
                    //       final order = orderController.orders[index];
                    //
                    //       return NewOrderCard(order: order);
                    //     },
                    //   ),
                    // )
                    FadingListView(
                      child: ListView.builder(
                        shrinkWrap: true,
                        physics: const BouncingScrollPhysics(),
                        itemCount: orderController.orders.length,
                        itemBuilder: (context, index) {
                          // Sort orders by placedAt descending (latest first)
                          final sortedOrders = [...orderController.orders]
                            ..sort((a, b) => b.placedAt.compareTo(a.placedAt));

                          final order = sortedOrders[index];

                          return NewOrderCard(order: order);
                        },
                      ),
                    )

                  // -- No Orders Found
                  else
                    NoItemsFound(
                      title: "No Orders Found",
                      subTitle: "You have not placed any orders yet.",
                      imgSize: width * 0.6,
                    ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
