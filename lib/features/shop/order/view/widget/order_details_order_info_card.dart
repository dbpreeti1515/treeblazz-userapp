import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:tree_blazz_01/data/models/order_model.dart';
import 'package:tree_blazz_01/features/personalization/user%20profile/view/screens/edit_profile_screen.dart';
import 'package:tree_blazz_01/features/shop/order/controller/order_controller.dart';
import 'package:tree_blazz_01/utils/comman/app_snackbar.dart';
import 'package:tree_blazz_01/utils/comman/my_text.dart';
import 'package:tree_blazz_01/utils/constant/enum.dart';
import 'package:tree_blazz_01/utils/utils.dart';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:tree_blazz_01/data/models/order_model.dart';
import 'package:tree_blazz_01/features/shop/order/controller/order_controller.dart';
import 'package:tree_blazz_01/utils/comman/app_snackbar.dart';
import 'package:tree_blazz_01/utils/comman/my_text.dart';
import 'package:tree_blazz_01/utils/constant/enum.dart';
import 'package:tree_blazz_01/utils/utils.dart';

class OrderDetailsOrderInfoCard extends StatelessWidget {
  const OrderDetailsOrderInfoCard({super.key});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    final orderController = OrderController.instance;
    final order = orderController.selectedOrder.value;

    // Flatten all items from subOrders
    final allItems = order.subOrders.expand((s) => s.items).toList();

    // Use first subOrder for delivery option and store info (adjust if needed)
    final firstSubOrder = order.subOrders.isNotEmpty ? order.subOrders.first : null;

    final deliveryOption = firstSubOrder?.deliveryOption;
    final storeName = firstSubOrder?.items.isNotEmpty == true
        ? firstSubOrder!.items.first.product.storeName
        : '';

    return Padding(
      padding: EdgeInsets.symmetric(
        vertical: height * 0.01,
        horizontal: width * 0.045,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: height * 0.01),
          MyTextPoppines(
            text: "Order Details",
            fontSize: width * 0.04,
            fontWeight: FontWeight.w600,
          ),
          SizedBox(height: height * 0.02),
          ProfileMenu(
            onTap: () {
              Clipboard.setData(ClipboardData(text: order.id));
              MySnackBar.customToast(message: "Order Id Copied");
            },
            title: "Order Id",
            value: order.id.substring(0, 10),
            icon: Iconsax.copy_copy,
          ),
          ProfileMenu(
            onTap: () {},
            title: "Ordered At",
            value: Utils.formatDateTime(order.placedAt),
            icon: Iconsax.calendar_copy,
          ),
          Obx(() {
            final status =
            orderController.selectedOrder.value.statusHistory.isNotEmpty
                ? orderController.selectedOrder.value.statusHistory.first.status
                : NewOrderStatus.placed;
            return ProfileMenu(
              onTap: () {},
              title: "Order Status",
              value: Utils.getOrderStatusString(status),
              icon: Iconsax.status_copy,
            );
          }),
          ProfileMenu(
            onTap: () {},
            title: "Order Items",
            value: allItems.length.toString(),
            icon: Iconsax.box_copy,
          ),
          ProfileMenu(
            onTap: () {},
            title: "Delivery Type",
            value: deliveryOption != null
                ? (deliveryOption.deliveryOption == DeliveryOption.schedule
                ? "Scheduled Delivery"
                : "Fast Delivery")
                : "Unknown",
            icon: Icons.delivery_dining_outlined,
          ),
          ProfileMenu(
            onTap: () {},
            title: "Delivery Time",
            value: deliveryOption != null
                ? (deliveryOption.deliveryOption == DeliveryOption.schedule
                ? Utils.formatDateTimeFromString(deliveryOption.deliveryTime)
                : "1 Hour Delivery")
                : "Unknown",
            icon: Icons.timeline,
          ),
          ProfileMenu(
            onTap: () {},
            title: "Store Name",
            value: storeName,
            icon: Iconsax.shop_copy,
          ),
        ],
      ),
    );
  }
}

