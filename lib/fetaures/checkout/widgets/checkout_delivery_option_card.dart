import 'package:flutter/material.dart';
import 'package:tree_blazz_01/res/comman/app_colors.dart';
import 'package:tree_blazz_01/res/comman/my_text.dart';

class CheckoutDeliveryDeliveryOptionsCard extends StatefulWidget {
  const CheckoutDeliveryDeliveryOptionsCard({super.key});

  @override
  State<CheckoutDeliveryDeliveryOptionsCard> createState() =>
      _CheckoutDeliveryDeliveryOptionsCardState();
}

class _CheckoutDeliveryDeliveryOptionsCardState
    extends State<CheckoutDeliveryDeliveryOptionsCard> {
  int selectedOne = 0;
  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        MyTextSansPro(
          text: "Delivery Options",
          fontSize: width * 0.048,
          fontWeight: FontWeight.w600,
        ),
        SizedBox(height: height * 0.015),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            _buildContainer(context, selectedOne == 0, "Delivery Now", () {
              setState(() => selectedOne = 0);
            }),
            _buildContainer(context, selectedOne == 1, "Schedule Later", () {
              setState(() => selectedOne = 1);
            }),
          ],
        )
      ],
    );
  }

  Widget _buildContainer(
      BuildContext context, bool isSelected, String title, VoidCallback onTap) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(
          vertical: height * 0.02,
          horizontal: width * 0.06,
        ),
        decoration: BoxDecoration(
          borderRadius:
              BorderRadius.circular(isSelected ? width * 0.025 : width * 0.035),
          color: isSelected ? AppColor.redColor : AppColor.white,
        ),
        child: Center(
          child: MyTextSansPro(
            text: title,
            fontSize: width * 0.048,
            fontWeight: isSelected ? FontWeight.w400 : FontWeight.w500,
            color: isSelected ? AppColor.white : AppColor.black,
          ),
        ),
      ),
    );
  }
}
