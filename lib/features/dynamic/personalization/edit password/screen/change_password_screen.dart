import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:tree_blazz_01/features/dynamic/authentication/controller/change_password_controller.dart';
import 'package:tree_blazz_01/features/dynamic/authentication/view/screen/forget_password_screen.dart';
import 'package:tree_blazz_01/features/dynamic/authentication/view/widgets/passwordTextFeild.dart';
import 'package:tree_blazz_01/utils/comman/my_appbar.dart';
import 'package:tree_blazz_01/utils/comman/my_text.dart';
import 'package:tree_blazz_01/utils/constant/app_colors.dart';
import 'package:tree_blazz_01/utils/constant/app_text.dart';

import '../../../../../utils/comman/my_button.dart';
import '../../../../../utils/utils.dart';
import '../../../../../utils/validators/validators.dart';

class ChangePasswordScreen extends StatelessWidget {
  static const String routeName = '/changePassword';
  const ChangePasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    final controller = Get.put(ChangePasswordController());

    return Scaffold(
      appBar: const MyAppBar(text: "Change Password"),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(
            vertical: height * 0.01,
            horizontal: width * 0.045,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: height * 0.01),
              // Heading
              MyTextPoppines(
                text: AppText.changePasswordHeading,
                fontSize: width * 0.03,
                fontWeight: FontWeight.w500,
                color: AppColor.greyColor,
                maxLines: 5,
              ),
              SizedBox(height: height * 0.01),
              // From Fields
              Form(
                key: controller.changepasswordFromKey,
                autovalidateMode: AutovalidateMode.always,
                child: Column(
                  children: [
                    PasswordTextFeild(
                      controller: controller.oldPassword,
                      headingText: "Current Password",
                      hintText: "Enter old password",
                      validator: Validator.validatePassword,
                    ),
                    PasswordTextFeild(
                      controller: controller.newPassword,
                      headingText: "New Password",
                      hintText: "Enter new password",
                      prefixIcon: Iconsax.security_copy,
                      validator: Validator.validatePassword,
                    ),
                    PasswordTextFeild(
                      controller: controller.confrimPassword,
                      headingText: "Confirm Password",
                      hintText: "Enter confirm password",
                      prefixIcon: Iconsax.security_safe_copy,
                      validator: (value) {
                        return Validator.validateConfirmPassword(
                          value: value,
                          valController: controller.newPassword.text,
                        );
                      },
                    ),
                  ],
                ),
              ),
              // Save Button
              SizedBox(height: height * 0.03),
              CustomButton(
                text: "Update",
                borderRadiuss: 4,
                onTap: () => controller.changePassword(),
              ),
              SizedBox(height: height * 0.02),
              CustomBorderButton(
                text: "Forget Password?",
                onTap: () => Get.to(() => const ForgetPasswordScreen()),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
