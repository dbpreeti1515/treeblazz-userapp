import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:tree_blazz_01/utils/constant/app_colors.dart';
import 'package:tree_blazz_01/utils/comman/my_appbar.dart';
import 'package:tree_blazz_01/utils/comman/my_text.dart';
import 'package:tree_blazz_01/utils/extensions/extensions.dart';

import '../../../../../../utils/constant/enum.dart';
import '../../../../../../utils/helper/order_tracker.dart';
import '../../../../../../utils/comman/my_button.dart';

class TrackOrderScreen extends StatelessWidget {
  final NewOrderStatus? orderStatus;
  final String? orderId;
  static const String routeName = '/track';
  const TrackOrderScreen({
    super.key,
    this.orderStatus,
    required this.orderId,
  });

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;

    List<TextDto> orderList = [TextDto("Your order has been placed")];
    List<TextDto> shippedList = [
      TextDto("Your order has been ready for pickup")
    ];
    List<TextDto> outOfDeliveryList = [
      TextDto("Your order is out for delivery")
    ];
    List<TextDto> deliveredList = [TextDto("Your order has been delivered")];

    return Scaffold(
      appBar: const MyAppBar(text: "Track Order"),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: width * 0.05),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // SizedBox(height: height * 0.035),
            // MyTextPoppines(
            //   text: "Track Your Order Here !",
            //   fontSize: width * 0.032,
            //   fontWeight: FontWeight.w600,
            //   color: AppColor.black.withOpacity(0.7),
            // ),
            SizedBox(height: height * 0.025),
            Container(
              padding: EdgeInsets.symmetric(
                vertical: height * 0.02,
              ),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(width * 0.03),
                border: Border.all(color: AppColor.greyColor.withOpacity(0.2)),
                color: const Color(0xFFFBFBFB),
              ),
              child: Column(
                children: [
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: width * 0.05),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        MyTextSansPro(
                          text: "Order ID :",
                          fontSize: width * 0.038,
                          fontWeight: FontWeight.w600,
                          color: AppColor.black,
                        ),
                        MyTextSansPro(
                          text: orderId ?? "",
                          fontSize: width * 0.038,
                          fontWeight: FontWeight.w600,
                          color: AppColor.greyColor,
                        ),
                      ],
                    ),
                  ),
                  Divider(
                    height: height * 0.04,
                    color: AppColor.greyColor.withOpacity(0.2),
                  ),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: width * 0.05),
                    child: OrderTracker(
                      status: orderStatus ?? NewOrderStatus.placed,
                      activeColor: AppColor.redColor,
                      inActiveColor: AppColor.greyColor.withOpacity(0.6),
                      orderTitleAndDateList: orderList,
                      shippedTitleAndDateList: shippedList,
                      outOfDeliveryTitleAndDateList: outOfDeliveryList,
                      deliveredTitleAndDateList: deliveredList,
                      subDateTextStyle: TextStyle(
                        color: AppColor.greyColor,
                        fontSize: width * 0.03,
                      ),
                    ),
                  ),
                  SizedBox(height: height * 0.02),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
