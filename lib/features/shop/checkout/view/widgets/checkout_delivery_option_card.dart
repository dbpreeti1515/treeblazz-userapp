import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tree_blazz_01/features/shop/checkout/controller/checkout_controller.dart';
import 'package:tree_blazz_01/utils/comman/my_text.dart';
import 'package:tree_blazz_01/utils/constant/app_colors.dart';

import '../../../../../utils/helper/pick_time_date.dart';

class CheckoutDeliveryDeliveryOptionsCard extends StatelessWidget {
  const CheckoutDeliveryDeliveryOptionsCard({super.key});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    final controller = CheckoutController.instance;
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
              Obx(
                () => Container(
                  decoration: BoxDecoration(
                    border: Border.all(
                      color: controller.isDeliveryNow.value
                          ? AppColor.redColor
                          : Colors.black.withValues(alpha: 0.3),
                    ),
                  ),
                  child: Row(
                    children: [
                      SizedBox(width: width * 0.03),
                      MyTextPoppines(
                        text: "Delivery Now",
                        fontSize: width * 0.036,
                        fontWeight: FontWeight.w600,
                        color: controller.isDeliveryNow.value
                            ? AppColor.redColor.withValues(alpha: 0.6)
                            : AppColor.black.withValues(alpha: 0.6),
                      ),
                      Radio<bool>(
                        value: true,
                        groupValue: controller.isDeliveryNow.value,
                        activeColor: AppColor.redColor,
                        onChanged: (val) =>
                            controller.changeIsDeliveryNow(val!),
                      ),
                    ],
                  ),
                ),
              ),
              Obx(
                () => Container(
                  decoration: BoxDecoration(
                    border: Border.all(
                      color: !controller.isDeliveryNow.value
                          ? AppColor.redColor
                          : Colors.black.withValues(alpha: 0.3),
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
                        color: !controller.isDeliveryNow.value
                            ? AppColor.redColor.withValues(alpha: 0.6)
                            : AppColor.black.withValues(alpha: 0.6),
                      ),
                      Radio<bool>(
                        value: false,
                        groupValue: controller.isDeliveryNow.value,
                        activeColor: AppColor.redColor,
                        onChanged: (val) =>
                            controller.changeIsScheduleVisible(val!),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: height * 0.02),
          Obx(
            () => AnimatedContainer(
              height: controller.isScheduleVisible.value ? height * 0.065 : 0,
              duration: const Duration(milliseconds: 500),
              child: AnimatedOpacity(
                opacity: controller.isScheduleVisible.value ? 1.0 : 0.0,
                duration: const Duration(milliseconds: 500),
                curve: Curves.easeInOut,
                child: const PickerDateTimeRoute(),
              ),
            ),
          )
        ],
      ),
    );
  }
}
