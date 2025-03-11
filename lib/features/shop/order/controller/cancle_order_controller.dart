import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tree_blazz_01/controllers/network_controller.dart';
import 'package:tree_blazz_01/data/models/order_model.dart';
import 'package:tree_blazz_01/data/models/order_status_history_model.dart';
import 'package:tree_blazz_01/features/shop/order/controller/order_controller.dart';
import 'package:tree_blazz_01/features/shop/order/repositories/order_repository.dart';
import 'package:tree_blazz_01/utils/constant/app_images.dart';
import 'package:tree_blazz_01/utils/constant/app_text.dart';
import 'package:tree_blazz_01/utils/constant/enum.dart';
import 'package:tree_blazz_01/utils/extensions/extensions.dart';
import 'package:tree_blazz_01/utils/popups/full_screen_loader.dart';

import '../../../../utils/comman/app_snackbar.dart';

class CancellationOrderController extends GetxController {
  static CancellationOrderController get instance => Get.find();
  final orderController = OrderController.instance;
  final orderRepo = OrderRepository.instance;

  // -- Variables
  var selectedReasonIndex = 0.obs;

  // -- Reason List
  final List<String> cancellationReasons = [
    "My order is taking longer than expected",
    "I accidentally placed this order",
    "I changed my mind",
    "My voucher wasn't applied to my order",
    "Wrong Product Ordered",
    "Found Better Deal",
    "Other",
  ];

  void selectReason(int index) {
    selectedReasonIndex.value = index;
  }

  // -- Cancel Order
  Future<void> cancelOrder(OrderModel order) async {
    try {
      // Start Loading
      FullScreenLoader.openLoadingDialog(
        "Cancelling Order...",
        AppImages.loadingAnimation,
      );

      final isConnected = await NetworkManager.instance.isConnected();
      if (!isConnected) {
        MySnackBar.customToast(
          message: AppText.noInternetMessage,
        );
        // Remove Loader
        FullScreenLoader.stopLoading();
        return;
      }

      final orderStatus = order.statusHistory;
      final reason = cancellationReasons[selectedReasonIndex.value];
      orderStatus.insert(
        0,
        OrderStatusHistory(
          status: NewOrderStatus.cancelled,
          startDate: DateTime.now(),
          endDate: DateTime.now(),
          reason: reason,
        ),
      );

      Map<String, dynamic> data = {
        "statusHistory": orderStatus.map((e) => e.toJson()).toList(),
      };

      await orderRepo.updateSingleField(order.id, data);
      orderController.selectedOrder.value =
          order.copyWith(statusHistory: orderStatus);
      orderController.selectedOrder.log("Updated Order Status");
      orderController.selectedOrder.refresh();
      // orderController.selectedOrder.value.statusHistory = orderStatus;
      // orderController.selectedOrder.refresh();

      // Remove Loader
      FullScreenLoader.stopLoading();

      MySnackBar.showSuccess(
        title: "Order Cancelled",
        message: "Your order has been cancelled successfully.",
      );

      // Redirect to Back Screen
      Navigator.of(Get.context!).pop();
    } catch (e) {
      FullScreenLoader.stopLoading(); // Remove Loader
      MySnackBar.showWarning(
        title: "Oh snap!",
        message:
            "Something went wrong while updating address. Please try again later.",
      );
    }
  }
}
