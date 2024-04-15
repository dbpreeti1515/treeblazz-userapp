import 'package:flutter/material.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:tree_blazz_01/controllers/user_controller.dart';
import 'package:tree_blazz_01/features/dynamic/authentication/view/widgets/passwordTextFeild.dart';
import 'package:tree_blazz_01/utils/comman/my_appbar.dart';
import 'package:tree_blazz_01/utils/comman/my_button.dart';
import 'package:tree_blazz_01/utils/comman/my_text.dart';
import 'package:tree_blazz_01/utils/comman/my_textfeild.dart';
import 'package:tree_blazz_01/utils/constant/app_colors.dart';
import 'package:tree_blazz_01/utils/validators/validators.dart';

class ReAuthLoginForm extends StatelessWidget {
  const ReAuthLoginForm({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = UserController.instance;
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    return Scaffold(
      appBar: MyAppBar(text: "Re-Authenticate User"),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(
            vertical: height * 0.01,
            horizontal: width * 0.045,
          ),
          child: Form(
            key: controller.reAuthFormKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: height * 0.01),
                // Heading
                MyTextPoppines(
                  text:
                      "Before proceeding with your request, we kindly ask you to reauthenticate your account for security purposes.",
                  fontSize: width * 0.03,
                  fontWeight: FontWeight.w500,
                  color: AppColor.greyColor,
                ),
                SizedBox(height: height * 0.02),
                // Edit Name Textfield
                MyTextFeild(
                  controller: controller.verifyEmail,
                  headingText: "Email",
                  prefixIcon: Iconsax.user_copy,
                  validator: Validator.validateEmail,
                ),
                PasswordTextFeild(
                  controller: controller.verifyPassword,
                  headingText: "Password",
                  prefixIcon: Iconsax.lock,
                  validator: Validator.validatePassword,
                ),
                SizedBox(height: height * 0.04),
                // Save Button
                CustomButton(
                  text: "Re-Authenticate",
                  onTap: () => controller.reAuthenticateUser(),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
