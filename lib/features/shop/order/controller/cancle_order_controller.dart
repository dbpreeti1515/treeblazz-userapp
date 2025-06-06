import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tree_blazz_01/controllers/network_controller.dart';
import 'package:tree_blazz_01/data/models/order_model.dart';
import 'package:tree_blazz_01/data/models/order_status_history_model.dart';
import 'package:tree_blazz_01/data/models/sub_order_model.dart';
import 'package:tree_blazz_01/features/shop/order/controller/order_controller.dart';
import 'package:tree_blazz_01/features/shop/order/repositories/order_repository.dart';
import 'package:tree_blazz_01/utils/constant/app_images.dart';
import 'package:tree_blazz_01/utils/constant/app_text.dart';
import 'package:tree_blazz_01/utils/constant/enum.dart';
import 'package:tree_blazz_01/utils/extensions/extensions.dart';
import 'package:tree_blazz_01/utils/popups/full_screen_loader.dart';

import '../../../../data/models/order_item_model.dart';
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
  Future<void> cancelSubOrder(String? orderId, SubOrderModel subOrderToCancel) async {
    try {
      FullScreenLoader.openLoadingDialog(
        "Cancelling Order...",
        AppImages.loadingAnimation,
      );

      final isConnected = await NetworkManager.instance.isConnected();
      if (!isConnected) {
        MySnackBar.customToast(message: AppText.noInternetMessage);
        FullScreenLoader.stopLoading();
        return;
      }

      // Fetch existing order document from Firestore
      final order = await orderRepo.fetchOrderById(orderId);
      if (order == null) throw 'Order not found';

      // Map subOrders from json
      List<SubOrderModel> subOrders = order.subOrders
          .map((e) => SubOrderModel.fromJson(Map<String, dynamic>.from(e.toJson())))
          .toList();

      // Find the subOrder to update by id
      final index = subOrders.indexWhere((s) => s.id == subOrderToCancel.id);
      if (index == -1) throw 'SubOrder not found';

      // Update SubOrder's statusHistory by adding cancellation at the last index
      List<OrderStatusHistory> updatedSubOrderStatusHistory = List.from(subOrders[index].statusHistory);
      updatedSubOrderStatusHistory.add(
        OrderStatusHistory(
          status: NewOrderStatus.cancelledByUser,
          startDate: DateTime.now(),
          endDate: DateTime.now(),
          reason: cancellationReasons[selectedReasonIndex.value],
        ),
      );

      // Update each OrderItemModel's statusHistory inside the subOrder
      List<OrderItemModel> updatedItems = subOrders[index].items.map((item) {
        List<OrderStatusHistory> updatedItemStatusHistory = List.from(item.statusHistory);
        updatedItemStatusHistory.add(
          OrderStatusHistory(
            status: NewOrderStatus.cancelledByUser,
            startDate: DateTime.now(),
            endDate: DateTime.now(),
            reason: cancellationReasons[selectedReasonIndex.value],
          ),
        );
        return item.copyWith(statusHistory: updatedItemStatusHistory);
      }).toList();

      // Update subOrder instance with updated statusHistory and items
      subOrders[index] = subOrders[index].copyWith(
        statusHistory: updatedSubOrderStatusHistory,
        items: updatedItems,
      );

      // Convert all subOrders back to json for Firestore update
      final updatedSubOrdersJson = subOrders.map((s) => s.toJson()).toList();

      // Update Firestore with the full updated subOrders array
      await orderRepo.updateSingleField(orderId, {
        "subOrders": updatedSubOrdersJson,
      });

      // Update local state orderController.selectedOrder accordingly
      final currentOrder = orderController.selectedOrder.value;
      final updatedOrder = currentOrder.copyWith(subOrders: subOrders);
      orderController.selectedOrder.value = updatedOrder;
      orderController.selectedOrder.refresh();

      FullScreenLoader.stopLoading();
      MySnackBar.showSuccess(
        title: "Order Cancelled",
        message: "Your sub-order has been cancelled successfully.",
      );

      Navigator.of(Get.context!).pop();
    } catch (e) {
      FullScreenLoader.stopLoading();
      MySnackBar.showWarning(
        title: "Oh snap!",
        message: "Something went wrong while cancelling the sub-order. Please try again later.",
      );
    }
  }

  // Future<void> cancelSubOrder(String? orderId, SubOrderModel subOrderToCancel) async {
  //   try {
  //     FullScreenLoader.openLoadingDialog(
  //       "Cancelling Order...",
  //       AppImages.loadingAnimation,
  //     );
  //
  //     final isConnected = await NetworkManager.instance.isConnected();
  //     if (!isConnected) {
  //       MySnackBar.customToast(message: AppText.noInternetMessage);
  //       FullScreenLoader.stopLoading();
  //       return;
  //     }
  //     print('Order ID====: $orderId');
  //
  //     // Fetch existing order document from Firestore
  //     final order = await orderRepo.fetchOrderById(orderId);
  //     if (order==null) throw 'Order not found';
  //
  //
  //
  //
  //     // Map subOrders from json
  //     List<SubOrderModel> subOrders = order.subOrders
  //         .map((e) => SubOrderModel.fromJson(Map<String, dynamic>.from(e.toJson())))
  //         .toList();
  //
  //     // Find the subOrder to update by id
  //     final index = subOrders.indexWhere((s) => s.id == subOrderToCancel.id);
  //     if (index == -1) throw 'SubOrder not found';
  //
  //     // Clone and update statusHistory for cancellation
  //     List<OrderStatusHistory> updatedStatusHistory = List.from(subOrders[index].statusHistory);
  //     updatedStatusHistory.insert(
  //       0,
  //       OrderStatusHistory(
  //         status: NewOrderStatus.cancelledByUser,
  //         startDate: DateTime.now(),
  //         endDate: DateTime.now(),
  //         reason: cancellationReasons[selectedReasonIndex.value],
  //       ),
  //     );
  //
  //     // Update the subOrder instance
  //     subOrders[index] = subOrders[index].copyWith(statusHistory: updatedStatusHistory);
  //
  //     // Convert all subOrders back to json for Firestore update
  //     final updatedSubOrdersJson = subOrders.map((s) => s.toJson()).toList();
  //
  //     // Update Firestore with the full updated subOrders array
  //     await orderRepo.updateSingleField(orderId, {
  //       "subOrders": updatedSubOrdersJson,
  //     });
  //
  //
  //     // Update local state orderController.selectedOrder accordingly
  //     final currentOrder = orderController.selectedOrder.value;
  //     final updatedOrder = currentOrder.copyWith(subOrders: subOrders);
  //     orderController.selectedOrder.value = updatedOrder;
  //     orderController.selectedOrder.refresh();
  //
  //     FullScreenLoader.stopLoading();
  //     MySnackBar.showSuccess(
  //       title: "Order Cancelled",
  //       message: "Your sub-order has been cancelled successfully.",
  //     );
  //
  //     Navigator.of(Get.context!).pop();
  //   } catch (e, stackTrace) {
  //     FullScreenLoader.stopLoading();
  //     print("Error cancelling sub-order: $e\n$stackTrace");
  //     MySnackBar.showWarning(
  //       title: "Oh snap!",
  //       message: "Something went wrong while cancelling the sub-order. Please try again later.",
  //     );
  //   }
  // }


  // Future<void> cancelOrder(String? orderId, SubOrderModel subOrder) async {
  //   try {
  //     // Start Loading
  //     FullScreenLoader.openLoadingDialog(
  //       "Cancelling Order...",
  //       AppImages.loadingAnimation,
  //     );
  //
  //     final isConnected = await NetworkManager.instance.isConnected();
  //     if (!isConnected) {
  //       MySnackBar.customToast(
  //         message: AppText.noInternetMessage,
  //       );
  //       // Remove Loader
  //       FullScreenLoader.stopLoading();
  //       return;
  //     }
  //
  //     final orderStatus = subOrder.statusHistory;
  //     final reason = cancellationReasons[selectedReasonIndex.value];
  //     orderStatus.insert(
  //       0,
  //       OrderStatusHistory(
  //         status: NewOrderStatus.cancelledByUser,
  //         startDate: DateTime.now(),
  //         endDate: DateTime.now(),
  //         reason: reason,
  //       ),
  //     );
  //
  //     Map<String, dynamic> data = {
  //       "statusHistory": orderStatus.map((e) => e.toJson()).toList(),
  //     };
  //
  //     await orderRepo.updateSingleField(orderId, data);
  //     orderController.selectedOrder.value =
  //         subOrder.copyWith(statusHistory: orderStatus);
  //     orderController.selectedOrder.log("Updated Order Status");
  //     orderController.selectedOrder.refresh();
  //     // orderController.selectedOrder.value.statusHistory = orderStatus;
  //     // orderController.selectedOrder.refresh();
  //
  //     // Remove Loader
  //     FullScreenLoader.stopLoading();
  //
  //     MySnackBar.showSuccess(
  //       title: "Order Cancelled",
  //       message: "Your order has been cancelled successfully.",
  //     );
  //
  //     // Redirect to Back Screen
  //     Navigator.of(Get.context!).pop();
  //   } catch (e) {
  //     FullScreenLoader.stopLoading(); // Remove Loader
  //     MySnackBar.showWarning(
  //       title: "Oh snap!",
  //       message:
  //           "Something went wrong while updating address. Please try again later.",
  //     );
  //   }
  // }
}
