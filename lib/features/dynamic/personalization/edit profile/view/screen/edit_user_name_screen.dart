import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:tree_blazz_01/features/dynamic/personalization/edit%20profile/controller/edit_username_controller.dart';
import 'package:tree_blazz_01/utils/comman/my_appbar.dart';
import 'package:tree_blazz_01/utils/comman/my_button.dart';
import 'package:tree_blazz_01/utils/comman/my_text.dart';
import 'package:tree_blazz_01/utils/comman/my_textfeild.dart';
import 'package:tree_blazz_01/utils/constant/app_colors.dart';
import 'package:tree_blazz_01/utils/constant/app_text.dart';
import 'package:tree_blazz_01/utils/validators/validators.dart';

class EditUserNameScreen extends StatelessWidget {
  const EditUserNameScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    final controller = Get.put(EditUsernameController());
    return Scaffold(
      appBar: const MyAppBar(text: "Update User Name"),
      body: Padding(
        padding: EdgeInsets.symmetric(
          vertical: height * 0.01,
          horizontal: width * 0.045,
        ),
        child: Column(
          children: [
            SizedBox(height: height * 0.01),
            // Heading
            MyTextPoppines(
              text: AppText.editUserName,
              fontSize: width * 0.03,
              fontWeight: FontWeight.w500,
              color: AppColor.greyColor,
            ),
            SizedBox(height: height * 0.02),
            // Edit Name Textfield
            Form(
              key: controller.editNameFormkey,
              child: MyTextFeild(
                controller: controller.usernameController,
                headingText: "User Name",
                prefixIcon: Iconsax.user_copy,
                validator: Validator.nullValidator,
              ),
            ),
            SizedBox(height: height * 0.04),
            // Save Button
            CustomButton(
              text: "Save",
              onTap: () => controller.saveUserData(),
            )
          ],
        ),
      ),
    );
  }
}
