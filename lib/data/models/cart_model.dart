import 'cart_item_model.dart';

// class CartModel {
//   final String userId;
//   final String storeId;
//   final List<CartItemModel> items;
//   final String? promoCode;
//   final dynamic subTotal;
//   final dynamic tax;
//   final dynamic discount;
//   final dynamic shipping;
//   final dynamic total;
//
//   CartModel({
//     required this.userId,
//     required this.storeId,
//     required this.items,
//     this.promoCode,
//     required this.subTotal,
//     required this.tax,
//     required this.discount,
//     required this.shipping,
//     required this.total,
//   });
//
//   // to json
//   Map<String, dynamic> toJson() {
//     return {
//       'userId': userId,
//       'storeId': storeId,
//       'items': items.map((item) => item.toJson()).toList(),
//       'promoCode': promoCode,
//       'subTotal': subTotal,
//       'tax': tax,
//       'discount': discount,
//       'shipping': shipping,
//       'total': total,
//     };
//   }
//
//   // static function to create an empty cart model
//   static CartModel empty() => CartModel(
//         userId: '',
//         storeId: '',
//         items: [],
//         promoCode: '',
//         subTotal: 0,
//         tax: 0,
//         discount: 0,
//         shipping: 0,
//         total: 0,
//       );
//
//   // fromJson
//   factory CartModel.fromJson(Map<String, dynamic> data) {
//     return CartModel(
//       userId: data['userId'],
//       storeId: data['storeId'],
//       items: (data['items'] as List)
//           .map((item) => CartItemModel.fromJson(item))
//           .toList(),
//       promoCode: data['promoCode'],
//       subTotal: data['subTotal'],
//       tax: data['tax'],
//       discount: data['discount'],
//       shipping: data['shipping'],
//       total: data['total'],
//     );
//   }
//
//   // toString Method
//   @override
//   String toString() {
//     return 'CartModel{userId: $userId, storeId: $storeId, items: $items, promoCode: $promoCode, subTotal: $subTotal, tax: $tax, discount: $discount, shipping: $shipping, total: $total}';
//   }
// }
class CartModel {
  final String userId;
  final List<String> storeId;
  final List<CartItemModel> items;
  final String? promoCode;
  final dynamic subTotal;
  final dynamic tax;
  final dynamic discount;
  final dynamic shipping;
  final dynamic total;

  CartModel({
    required this.userId,
    required this.storeId,
    required this.items,
    this.promoCode,
    required this.subTotal,
    required this.tax,
    required this.discount,
    required this.shipping,
    required this.total,
  });

  Map<String, dynamic> toJson() {
    return {
      'userId': userId,
      'storeId': storeId,
      'items': items.map((item) => item.toJson()).toList(),
      'promoCode': promoCode,
      'subTotal': subTotal,
      'tax': tax,
      'discount': discount,
      'shipping': shipping,
      'total': total,
    };
  }

  static CartModel empty() => CartModel(
        userId: '',
        storeId: [],
        items: [],
        promoCode: '',
        subTotal: 0,
        tax: 0,
        discount: 0,
        shipping: 0,
        total: 0,
      );

  factory CartModel.fromJson(Map<String, dynamic> data) {
    return CartModel(
      userId: data['userId'],
      storeId: data['storeId'] is String
          ? [data['storeId']]
          : List<String>.from(data['storeId'] ?? []),
      items: (data['items'] as List)
          .map((item) => CartItemModel.fromJson(item))
          .toList(),
      promoCode: data['promoCode'],
      subTotal: data['subTotal'],
      tax: data['tax'],
      discount: data['discount'],
      shipping: data['shipping'],
      total: data['total'],
    );
  }

  @override
  String toString() {
    return 'CartModel{userId: $userId, storeId: $storeId, items: $items, promoCode: $promoCode, subTotal: $subTotal, tax: $tax, discount: $discount, shipping: $shipping, total: $total}';
  }
}
//import 'package:flutter/cupertino.dart';
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:tree_blazz_01/utils/constant/app_colors.dart';
// import 'package:tree_blazz_01/utils/comman/my_text.dart';
//
// import '../../features/shop/order/controller/order_controller.dart';
// import '../constant/enum.dart';
// //
// // class OrderTracker extends StatefulWidget {
// //   final NewOrderStatus? status;
// //   final List<TextDto>? orderTitleAndDateList;
// //   final List<TextDto>? shippedTitleAndDateList;
// //   final List<TextDto>? outOfDeliveryTitleAndDateList;
// //   final List<TextDto>? deliveredTitleAndDateList;
// //   final Color? activeColor;
// //   final Color? inActiveColor;
// //   final TextStyle? headingTitleStyle;
// //   final TextStyle? headingDateTextStyle;
// //   final TextStyle? subTitleTextStyle;
// //   final TextStyle? subDateTextStyle;
// //
// //   const OrderTracker({
// //     super.key,
// //     required this.status,
// //     this.orderTitleAndDateList,
// //     this.shippedTitleAndDateList,
// //     this.outOfDeliveryTitleAndDateList,
// //     this.deliveredTitleAndDateList,
// //     this.activeColor,
// //     this.inActiveColor,
// //     this.headingTitleStyle,
// //     this.headingDateTextStyle,
// //     this.subTitleTextStyle,
// //     this.subDateTextStyle,
// //   });
// //
// //   @override
// //   State<OrderTracker> createState() => _OrderTrackerState();
// // }
// //
// // class _OrderTrackerState extends State<OrderTracker>
// //     with TickerProviderStateMixin {
// //   // Animation Controllers
// //   AnimationController? controller;
// //   AnimationController? controller2;
// //   AnimationController? controller3;
// //   AnimationController? controller4;
// //
// //   ///This is conditional variable.
// //   bool isFirst = false;
// //   bool isSecond = false;
// //   bool isThird = false;
// //   bool isFourth = false;
// //   bool isCancelled = false;
// //
// //   @override
// //   void initState() {
// //     if (widget.status?.name == NewOrderStatus.placed.name ||
// //         widget.status?.name == NewOrderStatus.cancelled.name) {
// //       ///initialize first controller
// //       controller = AnimationController(
// //         vsync: this,
// //         duration: const Duration(seconds: 2),
// //       )..addListener(() {
// //           if (controller?.value != null && controller!.value > 0.99) {
// //             controller?.stop();
// //           }
// //           setState(() {});
// //         });
// //     }
// //
// //
// //     else if (widget.status?.name == NewOrderStatus.preparing.name) {
// //       ///initialize preparing controller
// //       controller = AnimationController(
// //         vsync: this,
// //         duration: const Duration(seconds: 2),
// //       )..addListener(() {
// //         if (controller?.value != null && controller!.value > 0.99) {
// //           controller?.stop();
// //           controller2?.stop();
// //           isFirst = true;
// //          // controller2?.forward(from: 0.0);
// //         }
// //         setState(() {});
// //       });
// //     }
// //
// //
// //     else if (widget.status?.name == NewOrderStatus.driverAssigned.name ||
// //         widget.status?.name == NewOrderStatus.orderPickedUp.name) {
// //       ///initialize first controller
// //       controller = AnimationController(
// //         vsync: this,
// //         duration: const Duration(seconds: 2),
// //       )..addListener(() {
// //           if (controller?.value != null && controller!.value > 0.99) {
// //             controller?.stop();
// //             controller2?.stop();
// //             isFirst = true;
// //             controller2?.forward(from: 0.0);
// //           }
// //           setState(() {});
// //         });
// //
// //       ///initialize second controller
// //       controller2 = AnimationController(
// //         vsync: this,
// //         duration: const Duration(seconds: 2),
// //       )..addListener(() {
// //           if (controller2?.value != null && controller2!.value > 0.99) {
// //             controller2?.stop();
// //             controller3?.stop();
// //             isSecond = true;
// //             controller3?.forward(from: 0.0);
// //           }
// //           setState(() {});
// //         });
// //     }
// //     else if (widget.status?.name == NewOrderStatus.outForDelivery.name ||
// //         widget.status?.name == NewOrderStatus.delivered.name) {
// //       ///initialize first controller
// //       controller = AnimationController(
// //         vsync: this,
// //         duration: const Duration(seconds: 2),
// //       )..addListener(() {
// //           if (controller?.value != null && controller!.value > 0.99) {
// //             controller?.stop();
// //             controller2?.stop();
// //             controller3?.stop();
// //             isFirst = true;
// //             controller2?.forward(from: 0.0);
// //           }
// //           setState(() {});
// //         });} else if (widget.status?.name == NewOrderStatus.outForDelivery.name ||
// //         widget.status?.name == NewOrderStatus.delivered.name) {
// //       ///initialize first controller
// //       controller = AnimationController(
// //         vsync: this,
// //         duration: const Duration(seconds: 2),
// //       )..addListener(() {
// //           if (controller?.value != null && controller!.value > 0.99) {
// //             controller?.stop();
// //             controller2?.stop();
// //             controller3?.stop();
// //             isFirst = true;
// //             controller2?.forward(from: 0.0);
// //           }
// //           setState(() {});
// //         });
// //
// //       ///initialize second controller
// //       controller2 = AnimationController(
// //         vsync: this,
// //         duration: const Duration(seconds: 2),
// //       )..addListener(() {
// //           if (controller2?.value != null && controller2!.value > 0.99) {
// //             controller2?.stop();
// //             controller3?.stop();
// //             isSecond = true;
// //             controller3?.forward(from: 0.0);
// //           }
// //           setState(() {});
// //         });
// //
// //       ///initialize third controller
// //       controller3 = AnimationController(
// //         vsync: this,
// //         duration: const Duration(seconds: 2),
// //       )..addListener(() {
// //           if (controller3?.value != null && controller3!.value > 0.99) {
// //             controller3?.stop();
// //             isThird = true;
// //           }
// //           setState(() {});
// //         });
// //     }
// //
// //     controller?.repeat(reverse: false);
// //     controller2?.repeat(reverse: false);
// //     controller3?.repeat(reverse: false);
// //     super.initState();
// //   }
// //
// //   @override
// //   void dispose() {
// //     controller?.dispose();
// //     controller2?.dispose();
// //     controller3?.dispose();
// //     controller4?.dispose();
// //     super.dispose();
// //   }
// //
// //   @override
// //   Widget build(BuildContext context) {
// //     return Column(
// //       children: [
// //         // Order Placed
// //         OrderTrackerCard(
// //           title: "Order Placed",
// //           isOrder: true,
// //           status: widget.status,
// //           controller: controller,
// //           activeColor: widget.activeColor,
// //           isCompleted: isFirst,
// //           itemTitleAndDateList: widget.orderTitleAndDateList,
// //         ),
// //         // Add Cancelled status card if order has been cancelled
// //         widget.status == NewOrderStatus.cancelled
// //             ? OrderTrackerCard(
// //                 title: "Cancelled",
// //                 status: widget.status,
// //                 activeColor: AppColor.golden,
// //                 iconColor: AppColor.redColor,
// //                 icon: CupertinoIcons.xmark.codePoint,
// //                 isRateUs: true,
// //                 itemTitleAndDateList: [
// //                   TextDto("Your order has been cancelled."),
// //                 ],
// //               )
// //             : Column(
// //                 crossAxisAlignment: CrossAxisAlignment.start,
// //                 children: [
// //                   OrderTrackerCard(
// //                     title: "Order Prepared",
// //                     status: widget.status,
// //                     activeColor: widget.activeColor,
// //                     controller: controller2,
// //
// //                     itemTitleAndDateList: [
// //                       TextDto("Your order is being prepared.")
// //                     ],
// //                   ),
// //                   // Driver Assigned
// //                   OrderTrackerCard(
// //                     title: "Driver Assigned",
// //                     status: widget.status,
// //                     controller: controller3,
// //                     activeColor: widget.activeColor,
// //                     isCompleted: isSecond,
// //                     itemTitleAndDateList: widget.shippedTitleAndDateList,
// //                   ),
// //                   // Out for delivery
// //                   OrderTrackerCard(
// //                     title: "Delivery in Progress",
// //                     status: widget.status,
// //                     controller: controller4,
// //                     activeColor: widget.activeColor,
// //                     isCompleted: isThird,
// //                     itemTitleAndDateList: widget.outOfDeliveryTitleAndDateList,
// //                   ),
// //                   // Order is Delivered
// //                   OrderTrackerCard(
// //                     title: "Delivered",
// //                     status: widget.status,
// //                     activeColor: widget.activeColor,
// //                     itemTitleAndDateList: widget.deliveredTitleAndDateList,
// //                     isRateUs: true,
// //                   ),
// //                   // Rate Us
// //                   // OrderTrackerCard(
// //                   //   title: "Rate Us",
// //                   //   status: widget.status,
// //                   //   activeColor: widget.inActiveColor,
// //                   //   itemTitleAndDateList: [
// //                   //     TextDto("Help us to improve our services by rating"),
// //                   //   ],
// //                   //   isRateUs: true,
// //                   // ),
// //                 ],
// //               ),
// //       ],
// //     );
// //   }
// // }
// class OrderTracker extends StatefulWidget {
//   final NewOrderStatus? status;
//   final List<TextDto>? orderTitleAndDateList;
//   final List<TextDto>? shippedTitleAndDateList;
//   final List<TextDto>? outOfDeliveryTitleAndDateList;
//   final List<TextDto>? deliveredTitleAndDateList;
//   final Color? activeColor;
//   final Color? inActiveColor;
//   final TextStyle? headingTitleStyle;
//   final TextStyle? headingDateTextStyle;
//   final TextStyle? subTitleTextStyle;
//   final TextStyle? subDateTextStyle;
//   final String orderId;
//
//   const OrderTracker({
//     super.key,
//     required this.status,
//     this.orderTitleAndDateList,
//     this.shippedTitleAndDateList,
//     this.outOfDeliveryTitleAndDateList,
//     this.deliveredTitleAndDateList,
//     this.activeColor,
//     this.inActiveColor,
//     this.headingTitleStyle,
//     this.headingDateTextStyle,
//     this.subTitleTextStyle,
//     this.subDateTextStyle, required this.orderId,
//   });
//
//   @override
//   State<OrderTracker> createState() => _OrderTrackerState();
// }
//
// class _OrderTrackerState extends State<OrderTracker> with TickerProviderStateMixin {
//   // Animation Controllers
//   AnimationController? controller;
//   AnimationController? controller2;
//   AnimationController? controller3;
//   AnimationController? controller4;  // For "Order Prepared"
//
//   /// These are conditional variables for tracking each stage
//   bool isFirst = false;
//   bool isSecond = false;
//   bool isThird = false;
//   bool isPrepared = false;  // For "Order Prepared"
//   bool isCancelled = false;
//   bool isLoading = true;
//   NewOrderStatus? currentStatus;
//   final OrderController orderController = OrderController.instance;
//
//   @override
//   void initState() {
//     super.initState();
//     LoadOrder();  // Load the order and initialize animation controllers
//
//     // "Order Confirmed" animation controller
//
//   }
//
//
//
//   @override
//   void dispose() {
//     controller?.dispose();
//     controller2?.dispose();
//     controller3?.dispose();
//     controller4?.dispose();  // Dispose "Order Prepared" controller
//     super.dispose();
//   }
//
//   void LoadOrder() async{
//     setState(() {
//       isLoading = true;
//     });
//     if (widget.status?.name == NewOrderStatus.placed.name ||
//         widget.status?.name == NewOrderStatus.cancelled.name) {
//       controller = AnimationController(
//         vsync: this,
//         duration: const Duration(seconds: 2),
//       )..addListener(() {
//         if (controller?.value != null && controller!.value > 0.99) {
//           controller?.stop();
//         }
//         setState(() {});
//       });
//     }
//
//     // "Order Prepared" animation controller
//     if (widget.status?.name == NewOrderStatus.preparing.name) {
//       controller = AnimationController(
//         vsync: this,
//         duration: const Duration(seconds: 2),
//       )..addListener(() {
//         if (controller?.value != null && controller!.value > 0.99) {
//           controller?.stop();
//
//           isFirst = true;
//           controller4?.forward(from: 0.0);
//         }
//         setState(() {});
//       });
//       controller4 = AnimationController(
//         vsync: this,
//         duration: const Duration(seconds: 2),
//       )..addListener(() {
//         if (controller4?.value != null && controller4!.value > 0.99) {
//           controller4?.stop();
//           controller?.stop();
//
//           isPrepared = true;
//           controller2?.forward(from: 0.0);
//         }
//         setState(() {});
//       });
//     }
//
//     // "Driver Assigned" and "Order Picked Up" controllers
//     if (widget.status?.name == NewOrderStatus.driverAssigned.name ||
//         widget.status?.name == NewOrderStatus.orderPickedUp.name||
//         widget.status?.name == NewOrderStatus.readyForPickup.name) {
//       controller = AnimationController(
//         vsync: this,
//         duration: const Duration(seconds: 2),
//       )..addListener(() {
//         if (controller?.value != null && controller!.value > 0.99) {
//           controller?.stop();
//           controller2?.stop();
//           isFirst = true;
//           controller4?.forward(from: 0.0);
//         }
//         setState(() {});
//       });
//
//       // controller2 = AnimationController(
//       //   vsync: this,
//       //   duration: const Duration(seconds: 2),
//       // )..addListener(() {
//       //   if (controller2?.value != null && controller2!.value > 0.99) {
//       //     controller2?.stop();
//       //     controller4?.stop();
//       //     controller3?.stop();
//       //     isSecond = true;
//       //     controller3?.forward(from: 0.0);
//       //   }
//       //   setState(() {});
//       // });
//       controller4 = AnimationController(
//         vsync: this,
//         duration: const Duration(seconds: 2),
//       )..addListener(() {
//         if (controller4?.value != null && controller4!.value > 0.99) {
//           controller2?.stop();
//
//           controller4?.stop();
//           isPrepared = true;
//           controller2?.forward(from: 0.0);
//         }
//         setState(() {});
//       });
//       setState(() {
//         isLoading = false;
//       });
//     }
//
//     // "Out for Delivery" and "Delivered" controllers
//     if (widget.status?.name == NewOrderStatus.outForDelivery.name ||
//         widget.status?.name == NewOrderStatus.delivered.name) {
//       controller = AnimationController(
//         vsync: this,
//         duration: const Duration(seconds: 2),
//       )..addListener(() {
//         if (controller?.value != null && controller!.value > 0.99) {
//           controller?.stop();
//           controller2?.stop();
//           controller3?.stop();
//           isFirst = true;
//           controller2?.forward(from: 0.0);
//         }
//         setState(() {});
//       });
//
//       controller2 = AnimationController(
//         vsync: this,
//         duration: const Duration(seconds: 2),
//       )..addListener(() {
//         if (controller2?.value != null && controller2!.value > 0.99) {
//           controller2?.stop();
//           controller3?.stop();
//           isSecond = true;
//           controller3?.forward(from: 0.0);
//         }
//         setState(() {});
//       });
//
//       controller3 = AnimationController(
//         vsync: this,
//         duration: const Duration(seconds: 2),
//       )..addListener(() {
//         if (controller3?.value != null && controller3!.value > 0.99) {
//           controller3?.stop();
//           isThird = true;
//         }
//         setState(() {});
//       });
//       controller4 = AnimationController(
//         vsync: this,
//         duration: const Duration(seconds: 2),
//       )..addListener(() {
//         if (controller4?.value != null && controller4!.value > 0.99) {
//           controller3?.stop();
//           controller4?.stop();
//
//           isPrepared = true;
//         }
//         setState(() {});
//       });
//       await orderController.fetchOrders();
//
//       // Find the order by ID and update local state
//       final order = orderController.orders.firstWhereOrNull(
//             (order) => order.id == widget.orderId,
//       );
//       setState(() {
//         currentStatus = order?.statusHistory.last.status ?? NewOrderStatus.placed;
//         isLoading = false;
//       });
//
//     }
//
//     // Repeat animation controllers
//     controller?.repeat(reverse: false);
//     controller2?.repeat(reverse: false);
//     controller3?.repeat(reverse: false);
//     controller4?.repeat(reverse: false);
//   }
//
//   Future<void> _onRefresh() async {
//     await orderController.fetchOrders();
//     // After refreshing, update status again
//     final order = orderController.orders.firstWhereOrNull(
//           (order) => order.id == widget.orderId,
//     );
//
//       currentStatus = order?.statusHistory.last.status ?? NewOrderStatus.placed;
//
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     final height = MediaQuery.of(context).size.height;
//     final width = MediaQuery.of(context).size.width;
//     return isLoading
//         ? const Center(child: CircularProgressIndicator())
//         : RefreshIndicator(
//       onRefresh: _onRefresh,
//       color: Colors.black,
//       backgroundColor: AppColor.white,
//       child: SingleChildScrollView(
//         physics: const AlwaysScrollableScrollPhysics(),
//         padding: EdgeInsets.symmetric(horizontal: width * 0.015),
//       child: Column(
//         children: [
//           // Order Placed
//           OrderTrackerCard(
//             title: "Order Placed",
//             isOrder: true,
//             status: widget.status,
//
//             controller: controller,
//             activeColor: widget.activeColor,
//             isCompleted: isFirst,
//             itemTitleAndDateList: widget.orderTitleAndDateList,
//           ),
//           // Order Prepared
//
//           widget.status == NewOrderStatus.cancelled
//               ? OrderTrackerCard(
//             title: "Cancelled",
//             status: widget.status,
//             activeColor: AppColor.golden,
//             iconColor: AppColor.redColor,
//             icon: CupertinoIcons.xmark.codePoint,
//             isRateUs: true,
//             itemTitleAndDateList: [
//               TextDto("Your order has been cancelled."),
//             ],
//           )
//               : Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               OrderTrackerCard(
//                 title: "Order Prepared",
//                 status: widget.status,
//                 controller: controller4,
//                 activeColor: widget.activeColor,
//                 isCompleted: isPrepared,
//                 itemTitleAndDateList: [
//                   TextDto("Your order is being prepared."),
//                 ],
//               ),
//
//               OrderTrackerCard(
//                 title: "Driver Assigned",
//                 status: widget.status,
//                 controller: controller2,
//                 activeColor: widget.activeColor,
//                 isCompleted: isSecond,
//                 itemTitleAndDateList: widget.shippedTitleAndDateList,
//               ),
//               // Out for delivery
//               OrderTrackerCard(
//                 title: "Delivery in Progress",
//                 status: widget.status,
//                 controller: controller3,
//                 activeColor: widget.activeColor,
//                 isCompleted: isThird,
//                 itemTitleAndDateList: widget.outOfDeliveryTitleAndDateList,
//               ),
//               // Order is Delivered
//               OrderTrackerCard(
//                 title: "Delivered",
//                 status: widget.status,
//                 activeColor: widget.activeColor,
//                 itemTitleAndDateList: widget.deliveredTitleAndDateList,
//                 isRateUs: true,
//               ),
//             ],
//           ),
//         ],
//       ),
//     ));
//   }
// }
//
//
// class OrderTrackerCard extends StatefulWidget {
//   final NewOrderStatus? status;
//   final bool? isCompleted;
//   final bool? isOrder;
//   final String title;
//   final List<TextDto>? itemTitleAndDateList;
//   final Color? activeColor;
//   final AnimationController? controller;
//   final bool? isRateUs;
//   final int? icon;
//   final Color? iconColor;
//
//   const OrderTrackerCard({
//     super.key,
//     this.itemTitleAndDateList,
//     this.activeColor,
//     this.controller,
//     required this.title,
//     this.isRateUs,
//     this.status,
//     this.isCompleted,
//     this.isOrder,
//     this.icon,
//     this.iconColor,
//   });
//
//   @override
//   State<OrderTrackerCard> createState() => _OrderTrackerCardState();
// }
//
// class _OrderTrackerCardState extends State<OrderTrackerCard> {
//   @override
//   Widget build(BuildContext context) {
//     final width = MediaQuery.sizeOf(context).width;
//
//     Color getContainerColor() {
//       if (widget.isOrder ?? false) {
//         return widget.activeColor ?? Colors.green;
//       }
//
//       if (widget.status == NewOrderStatus.cancelled) {
//         return AppColor.redColor;
//       }
//
//       if (widget.status == NewOrderStatus.delivered) {
//         return widget.activeColor ?? Colors.green;
//       }
//
//       return widget.isCompleted == true
//           ? widget.activeColor ?? Colors.green
//           : Colors.grey[300]!;
//     }
//
//     // Color getContainerColor() {
//     //   Color? contianerColor = widget.isOrder ?? false
//     //       ? widget.activeColor
//     //       : (widget.status?.name == NewOrderStatus.driverAssigned.name ||
//     //                   widget.status?.name ==
//     //                       NewOrderStatus.orderPickedUp.name ||
//     //                   widget.status?.name ==
//     //                       NewOrderStatus.outForDelivery.name ||
//     //                   widget.status?.name == NewOrderStatus.delivered.name) &&
//     //               (widget.isCompleted == true ||
//     //                   widget.status?.name == NewOrderStatus.delivered.name)
//     //           ? widget.activeColor ?? Colors.green
//     //           : Colors.grey[300];
//     //   return contianerColor!;
//     // }
//
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       mainAxisAlignment: MainAxisAlignment.start,
//       children: [
//         Row(
//           children: [
//             Container(
//               padding: EdgeInsets.all(width * 0.027),
//               decoration: BoxDecoration(
//                 color: getContainerColor(),
//                 shape: BoxShape.circle,
//               ),
//               child: Center(
//                 child: Text(
//                   String.fromCharCode(
//                       widget.icon ?? CupertinoIcons.check_mark.codePoint),
//                   style: TextStyle(
//                     inherit: false,
//                     color: widget.iconColor ?? AppColor.white,
//                     fontSize: width * 0.035,
//                     fontWeight: FontWeight.bold,
//                     fontFamily: CupertinoIcons.check_mark.fontFamily,
//                     package: CupertinoIcons.check_mark.fontPackage,
//                   ),
//                 ),
//               ),
//             ),
//             SizedBox(width: width * 0.04),
//             Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 MyTextPoppines(
//                   text: widget.title,
//                   fontSize: width * 0.033,
//                   fontWeight: FontWeight.w500,
//                 ),
//                 SizedBox(
//                   width: width * 0.64,
//                   child: MyTextSansPro(
//                     maxLines: 2,
//                     text: widget.itemTitleAndDateList?.first.title ?? "",
//                     fontSize: width * 0.033,
//                     fontWeight: FontWeight.w500,
//                     color: AppColor.black.withValues(alpha :0.5),
//                   ),
//                 ),
//               ],
//             ),
//           ],
//         ),
//         // Progress line
//         widget.isRateUs ?? false
//             ? const SizedBox()
//             : Row(
//                 children: [
//                   Padding(
//                     padding: EdgeInsets.only(left: width * 0.036),
//                     child: SizedBox(
//                       width: width * 0.005,
//                       height: widget.itemTitleAndDateList != null &&
//                               widget.itemTitleAndDateList!.isNotEmpty
//                           ? widget.itemTitleAndDateList!.length * 35
//                           : 60,
//                       child: RotatedBox(
//                         quarterTurns: 1,
//                         child: LinearProgressIndicator(
//                           value: widget.controller?.value ?? 0.0,
//                           backgroundColor: AppColor.greyColor.withValues(alpha :0.8),
//                           color: widget.activeColor ?? Colors.green,
//                         ),
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//       ],
//     );
//   }
// }
//
// class TextDto {
//   String? title;
//   TextDto(this.title);
// }
//
// // -----------------------------------------------------
//
// // import 'package:flutter/cupertino.dart';
// // import 'package:flutter/material.dart';
// // import 'package:tree_blazz_01/utils/constant/app_colors.dart';
// // import 'package:tree_blazz_01/utils/comman/my_text.dart';
//
// // import '../constant/enum.dart';
//
// // class OrderTracker extends StatefulWidget {
// //   final NewOrderStatus? status;
// //   final List<TextDto>? orderTitleAndDateList;
// //   final List<TextDto>? shippedTitleAndDateList;
// //   final List<TextDto>? outOfDeliveryTitleAndDateList;
// //   final List<TextDto>? deliveredTitleAndDateList;
// //   final Color? activeColor;
// //   final Color? inActiveColor;
// //   final TextStyle? headingTitleStyle;
// //   final TextStyle? headingDateTextStyle;
// //   final TextStyle? subTitleTextStyle;
// //   final TextStyle? subDateTextStyle;
//
// //   const OrderTracker({
// //     super.key,
// //     required this.status,
// //     this.orderTitleAndDateList,
// //     this.shippedTitleAndDateList,
// //     this.outOfDeliveryTitleAndDateList,
// //     this.deliveredTitleAndDateList,
// //     this.activeColor,
// //     this.inActiveColor,
// //     this.headingTitleStyle,
// //     this.headingDateTextStyle,
// //     this.subTitleTextStyle,
// //     this.subDateTextStyle,
// //   });
//
// //   @override
// //   State<OrderTracker> createState() => _OrderTrackerState();
// // }
//
// // class _OrderTrackerState extends State<OrderTracker>
// //     with TickerProviderStateMixin {
// //   // Animation Controllers
// //   AnimationController? controller;
// //   AnimationController? controller2;
// //   AnimationController? controller3;
//
// //   // Conditional variables to check progress
// //   bool isFirst = false;
// //   bool isSecond = false;
// //   bool isThird = false;
// //   bool isCancelled = false;
//
// //   @override
// //   void initState() {
// //     super.initState();
// //     _initializeAnimations();
// //   }
//
// //   void _initializeAnimations() {
// //     // If order is cancelled, we don’t need to animate further.
// //     if (widget.status == NewOrderStatus.cancelled) {
// //       isCancelled = true;
// //       return;
// //     }
//
// //     // Initialize controllers
// //     controller = AnimationController(
// //       vsync: this,
// //       duration: const Duration(seconds: 2),
// //     );
// //     controller2 = AnimationController(
// //       vsync: this,
// //       duration: const Duration(seconds: 2),
// //     );
// //     controller3 = AnimationController(
// //       vsync: this,
// //       duration: const Duration(seconds: 2),
// //     );
//
// //     // Trigger animations based on the status using a switch-case.
// //     switch (widget.status) {
// //       case NewOrderStatus.placed:
// //         controller?.forward();
// //         break;
// //       case NewOrderStatus.driverAssigned:
// //       case NewOrderStatus.orderPickedUp:
// //         controller?.forward().then((_) {
// //           setState(() => isFirst = true);
// //           controller2?.forward();
// //         });
// //         break;
// //       case NewOrderStatus.outForDelivery:
// //       case NewOrderStatus.delivered:
// //         controller?.forward().then((_) {
// //           setState(() => isFirst = true);
// //           controller2?.forward().then((_) {
// //             setState(() => isSecond = true);
// //             controller3?.forward().then((_) {
// //               setState(() => isThird = true);
// //             });
// //           });
// //         });
// //         break;
// //       default:
// //         break;
// //     }
// //   }
//
// //   @override
// //   void dispose() {
// //     controller?.dispose();
// //     controller2?.dispose();
// //     controller3?.dispose();
// //     super.dispose();
// //   }
//
// //   @override
// //   Widget build(BuildContext context) {
// //     return Column(
// //       children: [
// //         // Order Placed card
// //         OrderTrackerCard(
// //           title: "Order Confirmed",
// //           isOrder: true,
// //           status: widget.status,
// //           controller: controller,
// //           activeColor: widget.activeColor,
// //           isCompleted: isFirst,
// //           itemTitleAndDateList: widget.orderTitleAndDateList,
// //         ),
// //         // If cancelled, show only the Cancelled card.
// //         widget.status == NewOrderStatus.cancelled
// //             ? OrderTrackerCard(
// //                 title: "Cancelled",
// //                 status: widget.status,
// //                 activeColor: AppColor.golden,
// //                 iconColor: AppColor.redColor,
// //                 icon: CupertinoIcons.xmark.codePoint,
// //                 isRateUs: true,
// //                 itemTitleAndDateList: [
// //                   TextDto("Your order has been cancelled.")
// //                 ],
// //               )
// //             : Column(
// //                 crossAxisAlignment: CrossAxisAlignment.start,
// //                 children: [
// //                   // Driver Assigned card
// //                   OrderTrackerCard(
// //                     title: "Driver Assigned",
// //                     status: widget.status,
// //                     controller: controller2,
// //                     activeColor: widget.activeColor,
// //                     isCompleted: isSecond,
// //                     itemTitleAndDateList: widget.shippedTitleAndDateList,
// //                   ),
// //                   // Delivery in Progress card
// //                   OrderTrackerCard(
// //                     title: "Delivery in Progress",
// //                     status: widget.status,
// //                     controller: controller3,
// //                     activeColor: widget.activeColor,
// //                     isCompleted: isThird,
// //                     itemTitleAndDateList: widget.outOfDeliveryTitleAndDateList,
// //                   ),
// //                   // Delivered card
// //                   OrderTrackerCard(
// //                     title: "Delivered",
// //                     status: widget.status,
// //                     activeColor: widget.activeColor,
// //                     itemTitleAndDateList: widget.deliveredTitleAndDateList,
// //                     isRateUs: true,
// //                   ),
// //                 ],
// //               ),
// //       ],
// //     );
// //   }
// // }
//
// // class OrderTrackerCard extends StatefulWidget {
// //   final NewOrderStatus? status;
// //   final bool? isCompleted;
// //   final bool? isOrder;
// //   final String title;
// //   final List<TextDto>? itemTitleAndDateList;
// //   final Color? activeColor;
// //   final AnimationController? controller;
// //   final bool? isRateUs;
// //   final int? icon;
// //   final Color? iconColor;
//
// //   const OrderTrackerCard({
// //     super.key,
// //     this.itemTitleAndDateList,
// //     this.activeColor,
// //     this.controller,
// //     required this.title,
// //     this.isRateUs,
// //     this.status,
// //     this.isCompleted,
// //     this.isOrder,
// //     this.icon,
// //     this.iconColor,
// //   });
//
// //   @override
// //   State<OrderTrackerCard> createState() => _OrderTrackerCardState();
// // }
//
// // class _OrderTrackerCardState extends State<OrderTrackerCard> {
// //   @override
// //   Widget build(BuildContext context) {
// //     final width = MediaQuery.sizeOf(context).width;
//
// //     // Adjust container color based on order step and cancellation.
// //     Color getContainerColor() {
// //       if (widget.isOrder ?? false) {
// //         return widget.activeColor ?? Colors.green;
// //       }
// //       if (widget.status == NewOrderStatus.cancelled) {
// //         return widget.iconColor ?? Colors.red;
// //       }
// //       // For delivered orders, always show the active color.
// //       if (widget.status == NewOrderStatus.delivered) {
// //         return widget.activeColor ?? Colors.green;
// //       }
// //       // Check if this step is completed.
// //       return (widget.isCompleted == true)
// //           ? widget.activeColor ?? Colors.green
// //           : Colors.grey[300]!;
// //     }
//
// //     return Column(
// //       crossAxisAlignment: CrossAxisAlignment.start,
// //       children: [
// //         Row(
// //           children: [
// //             // Status icon container
// //             Container(
// //               padding: EdgeInsets.all(width * 0.027),
// //               decoration: BoxDecoration(
// //                 color: getContainerColor(),
// //                 shape: BoxShape.circle,
// //               ),
// //               child: Center(
// //                 child: Text(
// //                   String.fromCharCode(
// //                       widget.icon ?? CupertinoIcons.check_mark.codePoint),
// //                   style: TextStyle(
// //                     inherit: false,
// //                     color: widget.iconColor ?? AppColor.white,
// //                     fontSize: width * 0.035,
// //                     fontWeight: FontWeight.bold,
// //                     fontFamily: CupertinoIcons.check_mark.fontFamily,
// //                     package: CupertinoIcons.check_mark.fontPackage,
// //                   ),
// //                 ),
// //               ),
// //             ),
// //             SizedBox(width: width * 0.04),
// //             // Title and date
// //             Column(
// //               crossAxisAlignment: CrossAxisAlignment.start,
// //               children: [
// //                 MyTextPoppines(
// //                   text: widget.title,
// //                   fontSize: width * 0.033,
// //                   fontWeight: FontWeight.w500,
// //                 ),
// //                 MyTextSansPro(
// //                   text: widget.itemTitleAndDateList?.first.title ?? "",
// //                   fontSize: width * 0.033,
// //                   fontWeight: FontWeight.w500,
// //                   color: AppColor.black.withValues(alpha :0.5),
// //                 ),
// //               ],
// //             ),
// //           ],
// //         ),
// //         // Progress line (if not a Rate Us card)
// //         widget.isRateUs ?? false
// //             ? const SizedBox()
// //             : Padding(
// //                 padding: EdgeInsets.only(left: width * 0.036),
// //                 child: SizedBox(
// //                   width: width * 0.005,
// //                   height: widget.itemTitleAndDateList != null &&
// //                           widget.itemTitleAndDateList!.isNotEmpty
// //                       ? widget.itemTitleAndDateList!.length * 35
// //                       : 60,
// //                   child: RotatedBox(
// //                     quarterTurns: 1,
// //                     child: LinearProgressIndicator(
// //                       value: widget.controller?.value ?? 0.0,
// //                       backgroundColor: AppColor.greyColor.withValues(alpha :0.8),
// //                       color: widget.activeColor ?? Colors.green,
// //                     ),
// //                   ),
// //                 ),
// //               ),
// //       ],
// //     );
// //   }
// // }
//
// // class TextDto {
// //   String? title;
// //   TextDto(this.title);
// // }
