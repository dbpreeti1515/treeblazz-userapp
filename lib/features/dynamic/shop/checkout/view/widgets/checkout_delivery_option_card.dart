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
  bool isDeliveryNow = false;
  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    return Padding(
      padding: EdgeInsets.symmetric(
        vertical: height * 0.015,
        horizontal: width * 0.045,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: height * 0.01),
          MyTextPoppines(
            text: "Delivery Options",
            fontSize: width * 0.04,
            fontWeight: FontWeight.w600,
          ),
          SizedBox(height: height * 0.026),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                decoration: BoxDecoration(
                  border: Border.all(
                    color: isDeliveryNow
                        ? AppColor.redColor
                        : Colors.black.withOpacity(0.3),
                  ),
                ),
                child: Row(
                  children: [
                    SizedBox(width: width * 0.03),
                    MyTextPoppines(
                      text: "Delivery Now",
                      fontSize: width * 0.036,
                      fontWeight: FontWeight.w600,
                      color: isDeliveryNow
                          ? AppColor.redColor.withOpacity(0.6)
                          : AppColor.black.withOpacity(0.6),
                    ),

                    // Create a Radio Button for Delivery Now
                    Radio<bool>(
                      value: true,
                      groupValue: isDeliveryNow,
                      activeColor: AppColor.redColor,
                      onChanged: (value) {
                        setState(() {
                          isDeliveryNow = value!;
                          isScheduleVisible = false;
                        });
                      },
                    ),
                  ],
                ),
              ),
              Container(
                decoration: BoxDecoration(
                  border: Border.all(
                    color: !isDeliveryNow
                        ? AppColor.redColor
                        : Colors.black.withOpacity(0.3),
                  ),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    SizedBox(width: width * 0.03),
                    MyTextPoppines(
                      text: "Schedule Later",
                      fontSize: width * 0.036,
                      fontWeight: FontWeight.w600,
                      color: !isDeliveryNow
                          ? AppColor.redColor.withOpacity(0.6)
                          : AppColor.black.withOpacity(0.6),
                    ),
                    // Create a Radio Button for Delivery Now
                    Radio<bool>(
                      value: false,
                      groupValue: isDeliveryNow,
                      activeColor: AppColor.redColor,
                      onChanged: (value) {
                        setState(() {
                          isDeliveryNow = value!;
                          isScheduleVisible = true;
                        });
                      },
                    ),
                  ],
                ),
              ),
            ],
          ),
          // Row(
          //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
          //   children: [
          //     _buildContainer(
          //       context,
          //       selectedOne == 0,
          //       "Delivery Now",
          //       () {
          //         setState(() {
          //           selectedOne = 0;
          //           isScheduleVisible =
          //               false; // Hide schedule text field when Delivery Now is selected
          //         });
          //       },
          //     ),
          //     _buildContainer(
          //       context,
          //       selectedOne == 1,
          //       "Schedule Later",
          //       () {
          //         setState(() {
          //           selectedOne = 1;
          //           isScheduleVisible =
          //               true; // Show schedule text field when Schedule Later is selected
          //         });
          //       },
          //     ),
          //   ],
          // ),

          SizedBox(height: height * 0.02),
          // Use AnimatedOpacity and Transform.scale to animate the visibility and size of the text field
          AnimatedContainer(
            height: isScheduleVisible ? height * 0.065 : 0,
            duration: const Duration(milliseconds: 500),
            child: AnimatedOpacity(
              opacity: isScheduleVisible ? 1.0 : 0.0,
              duration: const Duration(milliseconds: 500),
              curve: Curves.easeInOut,
              child: const PickerDateTimeRoute(),
            ),
          ),
        ],
      ),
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
