import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tree_blazz_01/data/models/cart_model.dart';
import 'package:tree_blazz_01/features/payment/screen/view/payement_details_screen.dart';
import 'package:tree_blazz_01/utils/comman/my_text.dart';
import 'package:tree_blazz_01/utils/constant/app_colors.dart';

class OrderDetailPriceDetailsCard extends StatelessWidget {
  final CartModel cart;
  final String? orderId;
  const OrderDetailPriceDetailsCard(
      {super.key, required this.cart, this.orderId});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;

    return Container(
      width: width,
      color: AppColor.white,
      padding: EdgeInsets.symmetric(horizontal: width * 0.05),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: height * 0.02),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              MyTextPoppines(
                text: "Price Details",
                fontSize: width * 0.04,
                fontWeight: FontWeight.w600,
              ),
              if (orderId != null)
                GestureDetector(
                  onTap: () {
                    Get.to(() => PaymentTrackingScreen(orderId: orderId!));
                  },
                  child: MyTextPoppines(
                    text: "View",
                    fontSize: width * 0.035,
                    fontWeight: FontWeight.w500,
                    color: AppColor.redColor,
                  ),
                ),
            ],
          ),
          SizedBox(height: height * 0.02),
          // Amount Total Breakdown
          buildPriceDetails(
            context: context,
            title: "Subtotal (${cart.items.length} items)",
            amount: cart.subTotal.toStringAsFixed(2),
          ),
          SizedBox(height: height * 0.01),
          buildPriceDetails(
            context: context,
            title: "Tax fee",
            amount: cart.tax.toStringAsFixed(2),
          ),
          SizedBox(height: height * 0.01),
          buildPriceDetails(
            context: context,
            title: "Discount",
            amount: cart.discount.toStringAsFixed(2),
          ),
          SizedBox(height: height * 0.01),
          buildPriceDetails(
            context: context,
            title: "Shipping fee",
            amount: cart.shipping.toStringAsFixed(2),
          ),
          SizedBox(height: height * 0.01),
          Divider(color: AppColor.greyColor.withValues(alpha: 0.3)),
          SizedBox(height: height * 0.01),
          buildPriceDetails(
            context: context,
            title: "Order Total",
            amount: cart.total.toStringAsFixed(2),
            isTotal: true,
          ),
          SizedBox(height: height * 0.01),
          Divider(color: AppColor.greyColor.withValues(alpha: 0.3)),
          SizedBox(height: height * 0.015),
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

    final fontWeight = isTotal ?? false ? FontWeight.w700 : FontWeight.w400;
    final color = isTotal ?? false ? AppColor.redColor : AppColor.black;
    final fontSize = isTotal ?? false ? width * 0.042 : width * 0.038;

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        MyTextSansPro(
          text: title,
          fontSize: fontSize,
          fontWeight: fontWeight,
          color: color,
        ),
        MyTextPoppines(
          text: "\$$amount",
          fontSize: fontSize,
          fontWeight: fontWeight,
          color: color,
        ),
      ],
    );
  }
}
