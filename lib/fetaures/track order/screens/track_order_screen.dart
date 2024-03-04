import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:order_tracker/order_tracker.dart';
import 'package:tree_blazz_01/res/comman/app_colors.dart';
import 'package:tree_blazz_01/res/comman/my_appbar.dart';
import 'package:tree_blazz_01/res/comman/my_text.dart';

class TrackOrderScreen extends StatelessWidget {
  static const String routeName = '/signin';
  const TrackOrderScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;

    List<TextDto> orderList = [
      TextDto(
        "Your order has been placed",
        "Fri, 25th Mar '22 - 10:47pm",
      ),
      // TextDto("Seller ha processed your order", "Sun, 27th Mar '22 - 10:19am"),
      // TextDto("Your item has been picked up by courier partner.",
      //     "Tue, 29th Mar '22 - 5:00pm"),
    ];

    List<TextDto> shippedList = [
      TextDto("Your order has been shipped", "Tue, 29th Mar '22 - 5:04pm"),
      TextDto("Your item has been received in the nearest hub to you.", null),
    ];

    List<TextDto> outOfDeliveryList = [
      TextDto("Your order is out for delivery", "Thu, 31th Mar '22 - 2:27pm"),
    ];

    List<TextDto> deliveredList = [
      TextDto("Your order has been delivered", "Thu, 31th Mar '22 - 3:58pm"),
    ];

    return Scaffold(
      appBar: const MyAppBar(text: "Track Order"),
      body: Padding(
        padding: EdgeInsets.symmetric(
          vertical: height * 0.02,
          horizontal: width * 0.045,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            MyTextSansPro(
              text: "Estimated",
              fontSize: width * 0.045,
              fontWeight: FontWeight.w600,
              color: AppColor.black.withOpacity(0.7),
            ),
            SizedBox(height: height * 0.005),
            MyTextPoppines(
              text: "28 Mar, 2024 / 9.30 PM",
              fontSize: width * 0.05,
              fontWeight: FontWeight.w600,
              color: AppColor.black,
            ),
            Container(
              padding: EdgeInsets.symmetric(
                vertical: height * 0.02,
              ),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(width * 0.03),
                color: AppColor.greyColor.withOpacity(0.2),
              ),
              child: Column(
                children: [
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: width * 0.05),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        MyTextSansPro(
                          text: "Track",
                          fontSize: width * 0.038,
                          fontWeight: FontWeight.w600,
                          color: AppColor.black,
                        ),
                        MyTextSansPro(
                          text: "BFCSXV",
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
                      status: Status.order,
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
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
