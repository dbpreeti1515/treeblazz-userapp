import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tree_blazz_01/features/dynamic/authentication/controller/signup_controller.dart';
import 'package:tree_blazz_01/utils/constant/app_colors.dart';

class CustomCheckbox extends StatelessWidget {
  const CustomCheckbox({super.key});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    final signupController = SignupController.instance;

    return GestureDetector(
      onTap: () => signupController.onTNCTapped(),
      child: Obx(
        () => Container(
          width: width * 0.055,
          height: height * 0.03,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(4.0),
            border: Border.all(
              color: signupController.isTNCAccepted
                  ? Colors.transparent
                  : Colors.black.withOpacity(0.6), // Border color
              width: 1.5,
            ),
            color: signupController.isTNCAccepted
                ? Colors.red
                : Colors.transparent, // Fill color when checked
          ),
          child: signupController.isTNCAccepted
              ? Icon(
                  CupertinoIcons.checkmark_alt,
                  size: width * 0.045,
                  color: AppColor.white, // Check icon color
                )
              : null,
        ),
      ),
    );
  }
}
