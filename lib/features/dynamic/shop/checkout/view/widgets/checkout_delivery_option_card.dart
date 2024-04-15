import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:tree_blazz_01/utils/constant/app_colors.dart';
import 'package:tree_blazz_01/utils/comman/my_text.dart';
import 'package:tree_blazz_01/utils/comman/my_textfeild.dart';

import '../../../../../../utils/helper/pick_time_date.dart';

class CheckoutDeliveryDeliveryOptionsCard extends StatefulWidget {
  const CheckoutDeliveryDeliveryOptionsCard({super.key});

  @override
  State<CheckoutDeliveryDeliveryOptionsCard> createState() =>
      _CheckoutDeliveryDeliveryOptionsCardState();
}

class _CheckoutDeliveryDeliveryOptionsCardState
    extends State<CheckoutDeliveryDeliveryOptionsCard> {
  int selectedOne = 0;
  bool isScheduleVisible = false;
  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    TextEditingController scheduleController = TextEditingController();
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
            _buildContainer(
              context,
              selectedOne == 0,
              "Delivery Now",
              () {
                setState(() {
                  selectedOne = 0;
                  isScheduleVisible =
                      false; // Hide schedule text field when Delivery Now is selected
                });
              },
            ),
            _buildContainer(
              context,
              selectedOne == 1,
              "Schedule Later",
              () {
                setState(() {
                  selectedOne = 1;
                  isScheduleVisible =
                      true; // Show schedule text field when Schedule Later is selected
                });
              },
            ),
          ],
        ),
        Visibility(
          visible: isScheduleVisible,
          child: SizedBox(height: height * 0.02),
        ),
        // Use AnimatedOpacity and Transform.scale to animate the visibility and size of the text field
        AnimatedContainer(
          height: isScheduleVisible ? height * 0.18 : 0,
          duration: const Duration(milliseconds: 500),
          child: AnimatedOpacity(
            opacity: isScheduleVisible ? 1.0 : 0.0,
            duration: const Duration(milliseconds: 500),
            curve: Curves.easeInOut,
            child: const PickerDateTimeRoute(),
          ),
        ),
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
