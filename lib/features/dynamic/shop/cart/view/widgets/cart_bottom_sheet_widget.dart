import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:tree_blazz_01/utils/constant/app_colors.dart';
import 'package:tree_blazz_01/utils/comman/my_button.dart';
import 'package:tree_blazz_01/utils/extensions/extensions.dart';

import '../../../../../../utils/comman/my_text.dart';

class CartPaymentDetailsBottomCard extends StatelessWidget {
  const CartPaymentDetailsBottomCard({super.key});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    return Container(
      width: width,
      //  height: height * 0.34,
      color: const Color.fromARGB(255, 245, 245, 245),
      padding: EdgeInsets.symmetric(
          horizontal: width * 0.05, vertical: height * 0.01),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          // Enter Coupon
          // DottedBorder(
          //   borderType: BorderType.RRect,
          //   radius: Radius.circular(width * 0.04),
          //   color: AppColor.greyColor,
          //   dashPattern: const [4, 4],
          //   strokeWidth: 2,
          //   child: Container(
          //     padding: EdgeInsets.symmetric(vertical: height * 0.006),
          //     margin: EdgeInsets.symmetric(horizontal: width * 0.02),
          //     child: Row(
          //       mainAxisAlignment: MainAxisAlignment.spaceBetween,
          //       children: [
          //         MyTextPoppines(
          //           text: "  Enter Coupon",
          //           fontSize: width * 0.038,
          //           fontWeight: FontWeight.w500,
          //           color: AppColor.black,
          //         ),
          //         CustomButton(
          //           text: "Apply",
          //           onTap: () {},
          //           fontSize: width * 0.038,
          //           hspacing: width * 0.1,
          //           vspacing: height * 0.015,
          //           borderRadiuss: width * 0.04,
          //         )
          //       ],
          //     ),
          //   ),
          // ),
          // SizedBox(height: height * 0.005),
          // Amount Total Breakdown
          buildPriceDetails(
            context: context,
            title: "Subtotal",
            amount: "50",
          ),
          SizedBox(height: height * 0.01),
          buildPriceDetails(
            context: context,
            title: "Tax fee",
            amount: "50",
          ),
          SizedBox(height: height * 0.01),
          buildPriceDetails(
            context: context,
            title: "Discount",
            amount: "50",
          ),
          SizedBox(height: height * 0.01),
          buildPriceDetails(
            context: context,
            title: "Order Total",
            amount: "50",
            isTotal: true,
          ),
          SizedBox(height: height * 0.015),
          CustomButton(
            text: "Checkout",
            onTap: () => context.pushNamedRoute("/checkout"),
            fontSize: width * 0.043,
            vspacing: height * 0.02,
          )
        ],
      ),
    );
  }

  Widget buildPriceDetails({
    required BuildContext context,
    required String title,
    required String amount,
    bool? isTotal,
  }) {
    final width = MediaQuery.of(context).size.width;

    final fontWeight = isTotal ?? false ? FontWeight.w700 : FontWeight.w500;
    final color = isTotal ?? false ? AppColor.redColor : AppColor.black;

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        MyTextPoppines(
          text: title,
          fontSize: width * 0.038,
          fontWeight: fontWeight,
          color: color,
        ),
        MyTextPoppines(
          text: "\$$amount.00",
          fontSize: width * 0.038,
          fontWeight: fontWeight,
          color: color,
        ),
      ],
    );
  }
}
