import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:intl/intl.dart';
import 'package:tree_blazz_01/data/models/cart_item_model.dart';
import 'package:tree_blazz_01/features/shop/cart/controller/cart_controller.dart';
import 'package:tree_blazz_01/utils/comman/my_text.dart';
import 'package:tree_blazz_01/utils/comman/image/app_cache_image.dart';
import 'package:tree_blazz_01/utils/constant/app_colors.dart';

import '../../../../../data/models/order_item_model.dart';
import '../../../../../data/models/order_status_history_model.dart';
import '../../../../../data/models/sub_order_model.dart';
import '../../../../../utils/constant/enum.dart';
import '../screens/cancle_order_screen.dart';
import '../screens/track_order_screen.dart';

class OrderDetailProductsList extends StatelessWidget {
  final List<SubOrderModel> suborders;
  final String orderId;
  const OrderDetailProductsList(
      {super.key, required this.suborders, required this.orderId});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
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
            text: "Products",
            fontSize: width * 0.04,
            fontWeight: FontWeight.w600,
          ),
          SizedBox(height: height * 0.026),
          ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: suborders.length,
            itemBuilder: (context, index) {
              print("-------------length = ${suborders.length}");
              print("-------------$index first = ${suborders[index].id}");
              return OrderDetailProductCard(
                subOrder: suborders[index],
                orderId: orderId,
              );
            },
          )
        ],
      ),
    );
  }
}

class OrderDetailProductCard extends StatelessWidget {
  final SubOrderModel subOrder;
  final String orderId;
  const OrderDetailProductCard({
    super.key,
    required this.subOrder,
    required this.orderId,
  });

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;

    final firstStatus =
        subOrder.statusHistory.isNotEmpty ? subOrder.statusHistory.first : null;

    final lastStatus =
        subOrder.statusHistory.isNotEmpty ? subOrder.statusHistory.last : null;

    // print("-------------// ${subOrder.statusHistory.first.status} ---> ${subOrder.statusHistory.last.status}");
    print("-------------//rp ${subOrder.items.first.statusHistory.first.status} ---> ${subOrder.items.first.statusHistory.last.status}");
    print("-------------//---- subOrder.items.first.statusHistory = ${subOrder.statusHistory.length}");

    return Column(
      children: [
        SizedBox(height: height * 0.02),
        GestureDetector(
          onTap: () => CartController.instance
              .goToProductDetailePage(subOrder.items.first.product.id),
          child: Container(
            margin: EdgeInsets.symmetric(vertical: height * 0.006),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.only(
                topRight: Radius.circular(width * 0.02),
                topLeft: Radius.circular(width * 0.02),
              ),
              color: AppColor.scaffoldBg,
            ),
            child: Row(
              children: [
                // Product Img
                ClipRRect(
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(width * 0.02),
                    bottomLeft: Radius.circular(width * 0.02),
                  ),
                  child: AppCacheImage(
                    image: subOrder.items.first.product.thumbnailImg,
                    height: height * 0.15,
                    width: width * 0.32,
                    isNetworkImage: true,
                  ),
                ),
                SizedBox(width: width * 0.04),
                // Product Details + Status
                Expanded(
                  child: Padding(
                    padding: EdgeInsets.symmetric(vertical: height * 0.01),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            SizedBox(
                              width: width * 0.4,
                              child: MyTextPoppines(
                                text: subOrder.items.first.product.storeName,
                                fontSize: width * 0.036,
                                fontWeight: FontWeight.w500,
                                color: const Color.fromARGB(255, 136, 134, 134),
                                maxLines: 1,
                              ),
                            ),
                            Icon(
                              Iconsax.verify,
                              color: Colors.blue,
                              size: width * 0.035,
                            )
                          ],
                        ),
                        SizedBox(height: height * 0.01),
                        SizedBox(
                          width: width * 0.4,
                          height: height * 0.04,
                          child: MyTextPoppines(
                            text: subOrder.items.first.product.name,
                            fontSize: width * 0.032,
                            fontWeight: FontWeight.w500,
                            maxLines: 2,
                          ),
                        ),
                        SizedBox(height: height * 0.018),

                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              children: [
                                MyTextPoppines(
                                  text: "Quantity : ",
                                  fontSize: width * 0.035,
                                  color: AppColor.redColor,
                                  fontWeight: FontWeight.w600,
                                ),
                                MyTextPoppines(
                                  text:
                                      subOrder.items.first.quantity.toString(),
                                  fontSize: width * 0.035,
                                  color: AppColor.redColor,
                                  fontWeight: FontWeight.w600,
                                ),
                              ],
                            ),
                            MyTextPoppines(
                              text:
                                  "\$${subOrder.items.first.product.price.toStringAsFixed(1)}",
                              fontSize: width * 0.04,
                              fontWeight: FontWeight.w600,
                            )
                          ],
                        ),

                        // Show first and last status below product info
                      ],
                    ),
                  ),
                ),
                SizedBox(width: width * 0.04),
              ],
            ),
          ),
        ),


        //  SizedBox(height: height * 0.01),
        if(subOrder.statusHistory.last.status != NewOrderStatus.cancelledByUser&&
            subOrder.statusHistory.last.status != NewOrderStatus.cancelledBySeller)
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            SizedBox(),
            TextButton(
              style: TextButton.styleFrom(
                padding: EdgeInsets.only(
                  right: width * 0.04,
                ),
                minimumSize: Size.zero,
                tapTargetSize: MaterialTapTargetSize.shrinkWrap,
              ),
              onPressed: () {
                Get.to(() => CancelOrderScreen(
                      subOrder: subOrder,
                      orderId: orderId,
                    ));
              },
              child: MyTextPoppines(
                text: "Cancel Order",
                fontSize: width * 0.036,
                fontWeight: FontWeight.w500,
                color: AppColor.redColor,
              ),
            ),
          ],
        ),
        Divider(
          color: AppColor.greyColor.withOpacity(0.2),
          thickness: 1,
        ),

        if (firstStatus != null && lastStatus != null)
          GestureDetector(
            onTap: () {
              Get.to(
                () => TrackOrderScreen(
                  orderStatus: subOrder.statusHistory.isNotEmpty
                      ? subOrder.statusHistory.last.status
                      : NewOrderStatus.placed,
                  orderId: orderId,
                ),
              );
            },
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(width * 0.025),
                  bottomRight: Radius.circular(width * 0.025),
                ),
                color: AppColor.scaffoldBg,
              ),
              padding: EdgeInsets.only(top: height * 0.01),
              child: Column(
                children: [
                  SimpleOrderTracker(
                    firstStatus: firstStatus,
                    lastStatus: lastStatus,
                    activeColor: AppColor.redColor,
                    inactiveColor: AppColor.greyColor.withOpacity(0.6),
                  ),
                  SizedBox(height: height * 0.02),
                ],
              ),
            ),
          ),
      ],
    );
  }

  String formatDate(DateTime date) {
    return "${date.day}/${date.month}/${date.year} ${date.hour}:${date.minute.toString().padLeft(2, '0')}";
  }
}

class SimpleOrderTracker extends StatelessWidget {
  final OrderStatusHistory firstStatus;
  final OrderStatusHistory lastStatus;
  final Color activeColor;
  final Color inactiveColor;
  final TextStyle? dateTextStyle;

  const SimpleOrderTracker({
    super.key,
    required this.firstStatus,
    required this.lastStatus,
    this.activeColor = AppColor.redColor,
    this.inactiveColor = Colors.grey,
    this.dateTextStyle,
  });

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final height = MediaQuery.sizeOf(context).height;

    String _statusText(OrderStatusHistory status) =>
        status.status.toString().split('.').last;


    String _formatDate(DateTime date) {
      final formatter = DateFormat('MMM dd, yyyy HH:mm');
      return formatter.format(date);
    }

    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: width * 0.04,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildStatusRow(
            title: _statusText(firstStatus),
            dateText: _formatDate(firstStatus.startDate),
            color: activeColor,
            width: width,
          ),
          if (lastStatus.endDate != null)
            Row(
              children: [
                Padding(
                  padding: EdgeInsets.only(left: width * 0.018),
                  child: SizedBox(
                    width: width * 0.0035,
                    height: height * 0.025,
                    child: RotatedBox(
                      quarterTurns: 1,
                      child: LinearProgressIndicator(
                        value:  7.0,
                        backgroundColor: AppColor.greyColor.withOpacity(0.8),
                        color: AppColor.redColor.withOpacity(0.7),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          if (lastStatus.endDate != null)
            _buildStatusRow(
              title: _statusText(lastStatus),
              dateText: lastStatus.endDate != null
                  ? _formatDate(lastStatus.endDate!)
                  : 'In Progress',
              color: lastStatus.endDate != null ? activeColor : inactiveColor,
              width: width,
            ),
        ],
      ),
    );
  }

  Widget _buildStatusRow({
    required String title,
    required String dateText,
    required Color color,
    required double width,
  }) {
    String _formatDate(DateTime date) {
      final formatter = DateFormat('MMM dd, yyyy HH:mm');
      return formatter.format(date);
    }

    print('Title: $title, Date: $dateText, Color: $color');

    return Row(
      children: [
        Container(
          width: width * 0.045,
          height: width * 0.045,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: color,
          ),
          child: Icon(
            Icons.check,
            size: width * 0.03,
            color: Colors.white,
          ),
        ),
        SizedBox(width: width * 0.03),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            MyTextPoppines(
              text: '$title, ',
              fontSize: width * 0.036,
              fontWeight: FontWeight.w600,
              color: color,
            ),
            MyTextPoppines(
              text: dateText,
              fontSize: width * 0.031,
              color: AppColor.black,
            ),
          ],
        ),
      ],
    );
  }
}

// class OrderDetailProductCard extends StatelessWidget {
//   final CartItemModel cartItem;
//   const OrderDetailProductCard({
//     super.key,
//     required this.cartItem,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     final height = MediaQuery.sizeOf(context).height;
//     final width = MediaQuery.sizeOf(context).width;
//
//     final firstStatus = cartItem.statusHistory.isNotEmpty
//         ? cartItem.statusHistory.first
//         : null;
//
//     final lastStatus = cartItem.statusHistory.isNotEmpty
//         ? cartItem.statusHistory.last
//         : null;
//
//     return GestureDetector(
//       onTap: () => CartController.instance.goToProductDetailePage(cartItem.product.id),
//       child: Container(
//         margin: EdgeInsets.symmetric(vertical: height * 0.006),
//         decoration: BoxDecoration(
//           borderRadius: BorderRadius.circular(width * 0.02),
//           color: AppColor.scaffoldBg,
//         ),
//         child: Row(
//           children: [
//             // Product Img
//             ClipRRect(
//               borderRadius: BorderRadius.only(
//                 topLeft: Radius.circular(width * 0.02),
//                 bottomLeft: Radius.circular(width * 0.02),
//               ),
//               child: AppCacheImage(
//                 image: cartItem.product.thumbnailImg,
//                 height: height * 0.15,
//                 width: width * 0.32,
//                 isNetworkImage: true,
//               ),
//             ),
//             SizedBox(width: width * 0.04),
//             // Product Details + Status
//             Expanded(
//               child: Padding(
//                 padding: EdgeInsets.symmetric(vertical: height * 0.01),
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     // Existing product info here...
//                     Row(
//                       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                       children: [
//                         SizedBox(
//                           width: width * 0.4,
//                           child: MyTextPoppines(
//                             text: cartItem.product.storeName,
//                             fontSize: width * 0.036,
//                             fontWeight: FontWeight.w500,
//                             color: const Color.fromARGB(255, 136, 134, 134),
//                             maxLines: 1,
//                           ),
//                         ),
//                         Icon(
//                           Iconsax.verify,
//                           color: Colors.blue,
//                           size: width * 0.035,
//                         )
//                       ],
//                     ),
//                     SizedBox(height: height * 0.01),
//                     SizedBox(
//                       width: width * 0.4,
//                       height: height * 0.04,
//                       child: MyTextPoppines(
//                         text: cartItem.product.name,
//                         fontSize: width * 0.032,
//                         fontWeight: FontWeight.w500,
//                         maxLines: 2,
//                       ),
//                     ),
//                     SizedBox(height: height * 0.018),
//
//                     Row(
//                       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                       children: [
//                         Row(
//                           children: [
//                             MyTextPoppines(
//                               text: "Quantity : ",
//                               fontSize: width * 0.035,
//                               color: AppColor.redColor,
//                               fontWeight: FontWeight.w600,
//                             ),
//                             MyTextPoppines(
//                               text: cartItem.quantity.toString(),
//                               fontSize: width * 0.035,
//                               color: AppColor.redColor,
//                               fontWeight: FontWeight.w600,
//                             ),
//                           ],
//                         ),
//                         MyTextPoppines(
//                           text: "\$${(cartItem.product.price).toStringAsFixed(1)}",
//                           fontSize: width * 0.04,
//                           fontWeight: FontWeight.w600,
//                         )
//                       ],
//                     ),
//
//                     // New: Show first and last status below
//                     if (firstStatus != null && lastStatus != null)
//                       Padding(
//                         padding: EdgeInsets.only(top: height * 0.01),
//                         child: Column(
//                           crossAxisAlignment: CrossAxisAlignment.start,
//                           children: [
//                             Text(
//                               'First status: ${firstStatus.status.toString().split('.').last} (${formatDate(firstStatus.startDate)})',
//                               style: TextStyle(fontSize: width * 0.025, color: Colors.grey[600]),
//                             ),
//                             SizedBox(height: height * 0.005),
//                             Text(
//                               'Latest status: ${lastStatus.status.toString().split('.').last} (${lastStatus.endDate != null ? formatDate(lastStatus.endDate!) : 'In Progress'})',
//                               style: TextStyle(fontSize: width * 0.025, color: Colors.grey[600]),
//                             ),
//                           ],
//                         ),
//                       ),
//                   ],
//                 ),
//               ),
//             ),
//             SizedBox(width: width * 0.04),
//             Divider(
//               color: AppColor.greyColor,
//               thickness: 1,
//             ),
//             SizedBox(width: width * 0.04),
//           ],
//         ),
//       ),
//     );
//   }
//
//   String formatDate(DateTime date) {
//     return "${date.day}/${date.month}/${date.year} ${date.hour}:${date.minute.toString().padLeft(2, '0')}";
//   }
//
// }
