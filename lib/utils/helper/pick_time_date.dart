import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:tree_blazz_01/features/shop/checkout/controller/checkout_controller.dart';
import 'package:tree_blazz_01/utils/comman/my_text.dart';
import 'package:tree_blazz_01/utils/constant/app_colors.dart';

class PickerDateTimeRoute extends StatelessWidget {
  const PickerDateTimeRoute({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = CheckoutController.instance;
    final width = MediaQuery.sizeOf(context).width;
    return Obx(
      () => Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          buildPicker(
            context: context,
            onTap: () => controller.showDatePickerDialog(context),
            text: controller.date.isEmpty ? "Pick Date" : controller.date.value,
            icon: Iconsax.calendar_copy,
          ),
          buildPicker(
            context: context,
            onTap: () => controller.showDialogTimePicker(context),
            text: controller.time.isEmpty ? "Pick Time" : controller.time.value,
            icon: Iconsax.clock_copy,
          ),
        ],
      ),
    );
  }

  Widget buildPicker({
    required BuildContext context,
    required VoidCallback onTap,
    required String text,
    required IconData icon,
  }) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(
          vertical: height * 0.012,
          horizontal: width * 0.05,
        ),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(width * 0.02),
          border: Border.all(
            color: Colors.black.withValues(alpha: 0.2),
          ),
        ),
        child: Row(
          children: [
            MyTextPoppines(
              text: text,
              fontSize: width * 0.036,
              fontWeight: FontWeight.w600,
              color: AppColor.black,
            ),
            SizedBox(width: width * 0.04),
            Icon(
              icon,
              color: AppColor.redColor,
              size: width * 0.05,
            )
          ],
        ),
      ),
    );
  }
}
