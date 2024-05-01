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
        backgroundColor: AppColor.lightPink,
        onRefresh: () async {
          await Future.delayed(const Duration(seconds: 1));
          orderController.fetchOrders();
        },
        child: SingleChildScrollView(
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
                      itemCount: 8,
                      itemBuilder: (context, index) {
                        return Padding(
                          padding:
                              EdgeInsets.symmetric(vertical: height * 0.01),
                          child: AppShimerEffect(
                            width: width,
                            height: height * 0.12,
                          ),
                        );
                      },
                    )
                  // -- Orders List
                  else if (orderController.orders.isNotEmpty)
                    ListView.builder(
                      shrinkWrap: true,
                      itemCount: orderController.orders.length,
                      physics: const BouncingScrollPhysics(),
                      itemBuilder: (context, index) {
                        final order = orderController.orders[index];
                        return NewOrderCard(order: order);
                      },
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
