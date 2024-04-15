import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tree_blazz_01/provider/notifiers/cart_notifier.dart';
import 'package:tree_blazz_01/utils/constant/app_colors.dart';
import 'package:tree_blazz_01/utils/comman/my_text.dart';
import 'package:tree_blazz_01/utils/extensions/extensions.dart';

import '../../../../../../utils/comman/my_button.dart';

class CheckOutScreenBottomCard extends StatelessWidget {
  const CheckOutScreenBottomCard({super.key});

  @override
  Widget build(BuildContext context) {
    final notifier = context.watch<CartNotifier>();
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;

    //Prices
    int subTatal = 50 * notifier.initialQuantity;
    int tax = 15;
    int discount = 5 * notifier.initialQuantity;
    int deliveryCharges = 20;

    String calculateTotal() {
      int total;
      total = (subTatal + tax - discount + deliveryCharges);
      return total.toString();
    }

    return Container(
      width: width,
      height: height * 0.33,
      color: const Color.fromARGB(255, 245, 245, 245),
      padding: EdgeInsets.symmetric(horizontal: width * 0.05),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          SizedBox(height: height * 0.005),
          // Amount Total Breakdown
          buildPriceDetails(
            context: context,
            title: "Sub Total",
            amount: subTatal.toString(),
          ),
          buildPriceDetails(
            context: context,
            title: "Tax",
            amount: tax.toString(),
          ),
          buildPriceDetails(
            context: context,
            title: "Discount",
            amount: discount.toString(),
          ),
          buildPriceDetails(
            context: context,
            title: "Delivery Charges",
            amount: deliveryCharges.toString(),
          ),
          buildPriceDetails(
            context: context,
            title: "Total",
            amount: calculateTotal(),
            isTotal: true,
          ),
          SizedBox(height: height * 0.0105),
          CustomButton(
            text: "Confirm Order",
            onTap: () => context.pushNamedRoute("/orderPlaced"),
            //  fontSize: width * 0.05,

            fontSize: width * 0.043,
            vspacing: height * 0.02,
          ),
          SizedBox(height: height * 0.005),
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
        MyTextSansPro(
          text: title,
          fontSize: width * 0.04,
          fontWeight: fontWeight,
          color: color,
        ),
        MyTextPoppines(
          text: "\$$amount.00",
          fontSize: width * 0.04,
          fontWeight: fontWeight,
          color: color,
        ),
      ],
    );
  }
}
