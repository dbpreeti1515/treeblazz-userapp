import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tree_blazz_01/features/dynamic/authentication/controller/forget_password_controller.dart';
import 'package:tree_blazz_01/features/dynamic/authentication/view/screen/reset_password_screen.dart';
import 'package:tree_blazz_01/features/dynamic/authentication/view/screen/signin_screen.dart';
import 'package:tree_blazz_01/utils/comman/my_button.dart';
import 'package:tree_blazz_01/utils/comman/my_text.dart';
import 'package:tree_blazz_01/utils/comman/my_textfeild.dart';
import 'package:tree_blazz_01/utils/comman/sizes.dart';
import 'package:tree_blazz_01/utils/constant/app_colors.dart';
import 'package:tree_blazz_01/utils/constant/app_text.dart';
import 'package:tree_blazz_01/utils/validators/validators.dart';

class ForgetPasswordScreen extends StatelessWidget {
  const ForgetPasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    final controller = Get.put(ForgetPasswordController());

    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        actions: [
          IconButton(
            onPressed: () => Get.back(),
            icon: const Icon(CupertinoIcons.clear),
          )
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(TSizes.defaultSpace),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Heading
            // Title & Subtitle
            MyTextPoppines(
              text: AppText.forgetPasswordTitle,
              fontSize: width * 0.052,
              fontWeight: FontWeight.bold,
            ),
            const SizedBox(height: TSizes.spaceBtwItems),
            MyTextPoppines(
              text: AppText.forgetPasswordSubTitle,
              fontSize: width * 0.028,
              fontWeight: FontWeight.w500,
              maxLines: 5,
              color: AppColor.black.withOpacity(0.4),
              height: 1.5,
            ),
            SizedBox(height: height * 0.05),
            // Text field
            Form(
              key: controller.forgetpasswordFromKey,
              child: MyTextFeild(
                controller: controller.email,
                headingText: "Email",
                hintText: "Enter your email",
                validator: Validator.validateEmail,
              ),
            ),
            const SizedBox(height: TSizes.spaceBtwSections),
            CustomButton(
              text: "Submit",
              fontSize: width * 0.042,
              vspacing: height * 0.018,
              onTap: () => controller.sendPasswordResetEmail(),
            ),
          ],
        ),
      ),
    );
  }
}
