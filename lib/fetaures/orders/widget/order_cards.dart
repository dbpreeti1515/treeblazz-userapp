import 'package:flutter/material.dart';
import 'package:tree_blazz_01/res/comman/app_colors.dart';
import 'package:tree_blazz_01/res/comman/app_images.dart';
import 'package:tree_blazz_01/res/comman/my_redbutton.dart';
import 'package:tree_blazz_01/res/comman/my_text.dart';
import 'package:tree_blazz_01/utils/enum.dart';
import 'package:tree_blazz_01/utils/extensions/extensions.dart';

class OrderCard extends StatelessWidget {
  final OrderStatus orderStatus;
  const OrderCard({super.key, required this.orderStatus});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;

    Row checkOrderStatus() {
      switch (orderStatus) {
        case OrderStatus.delivered:
          return Row(
            children: [
              CircleAvatar(
                radius: width * 0.008,
                backgroundColor: AppColor.green,
              ),
              SizedBox(width: width * 0.01),
              MyTextPoppines(
                text: "Order Delivered",
                fontSize: width * 0.028,
                color: AppColor.green,
                fontWeight: FontWeight.w600,
              ),
            ],
          );
        case OrderStatus.pending:
          return Row(
            children: [
              CircleAvatar(
                radius: width * 0.008,
                backgroundColor: AppColor.golden,
              ),
              SizedBox(width: width * 0.01),
              MyTextPoppines(
                text: "Order Pending",
                fontSize: width * 0.028,
                color: AppColor.golden,
                fontWeight: FontWeight.w600,
              ),
            ],
          );

        case OrderStatus.cancelled:
          return Row(
            children: [
              CircleAvatar(
                radius: width * 0.008,
                backgroundColor: AppColor.redColor,
              ),
              SizedBox(width: width * 0.01),
              MyTextPoppines(
                text: "Order Cancelled",
                fontSize: width * 0.028,
                color: AppColor.redColor,
                fontWeight: FontWeight.w600,
              ),
            ],
          );

        default:
          return Row(
            children: [
              CircleAvatar(
                radius: width * 0.008,
                backgroundColor: AppColor.green,
              ),
              SizedBox(width: width * 0.01),
              MyTextPoppines(
                text: "Order Delivered",
                fontSize: width * 0.028,
                color: AppColor.green,
                fontWeight: FontWeight.w600,
              ),
            ],
          );
      }
    }

    return InkWell(
      onTap: () => context.pushNamedRoute("/track"),
      child: Container(
        padding: EdgeInsets.symmetric(
          vertical: height * 0.02,
          horizontal: width * 0.035,
        ),
        margin: EdgeInsets.symmetric(vertical: height * 0.01),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(width * 0.03),
          color: AppColor.greyColor.withOpacity(0.15),
        ),
        child: Column(
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Img
                    Container(
                      width: width * 0.15,
                      height: height * 0.075,
                      margin: EdgeInsets.only(bottom: height * 0.026),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(width * 0.02),
                        color: AppColor.greyColor.withOpacity(0.9),
                        image: const DecorationImage(
                          image: AssetImage(AppImages.edibles),
                          fit: BoxFit.fill,
                        ),
                      ),
                    ),
                    SizedBox(width: width * 0.03),
                    // Brand Name + Total Items + Status of Order
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        MyTextSansPro(
                          text: "Dominos",
                          fontSize: width * 0.042,
                          fontWeight: FontWeight.w600,
                        ),
                        SizedBox(height: height * 0.003),
                        MyTextSansPro(
                          text: "1 Items",
                          fontSize: width * 0.032,
                          color: AppColor.greyColor,
                          fontWeight: FontWeight.w600,
                        ),
                        SizedBox(height: height * 0.007),
                        checkOrderStatus(),
                        // Row(
                        //   children: [
                        //     CircleAvatar(
                        //       radius: width * 0.008,
                        //       backgroundColor: AppColor.green,
                        //     ),
                        //     SizedBox(width: width * 0.01),
                        //     MyTextPoppines(
                        //       text: "Order Delivered",
                        //       fontSize: width * 0.028,
                        //       color: AppColor.green,
                        //       fontWeight: FontWeight.w600,
                        //     ),
                        //   ],
                        // )
                      ],
                    ),
                  ],
                ),
                "35".priceRow(width * 0.045)
              ],
            ),
            // Buttons
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                CustomButton(
                  text: "Re-Order",
                  hspacing: width * 0.11,
                  fontSize: width * 0.035,
                  buttonColor: AppColor.black,
                  borderRadiuss: width * 0.015,
                  onTap: () {},
                ),
                CustomButton(
                  text: "Rate",
                  hspacing: width * 0.16,
                  fontSize: width * 0.035,
                  fontWeight: FontWeight.w600,
                  buttonColor: AppColor.greyColor.withOpacity(0.4),
                  fontColor: AppColor.black,
                  borderRadiuss: width * 0.015,
                  onTap: () => context.pushNamedRoute('/riderReview'),
                )
              ],
            )
          ],
        ),
      ),
    );
  }
}
