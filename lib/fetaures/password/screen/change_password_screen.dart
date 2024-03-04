import 'package:flutter/material.dart';
import 'package:tree_blazz_01/fetaures/auth/widgets/passwordTextFeild.dart';
import 'package:tree_blazz_01/res/comman/my_appbar.dart';
import 'package:tree_blazz_01/res/comman/my_text_feild.dart';

import '../../../res/comman/my_redbutton.dart';

class ChangePasswordScreen extends StatelessWidget {
  static const String routeName = '/changePassword';
  const ChangePasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    TextEditingController oldPasswordController = TextEditingController();
    TextEditingController newPasswordController = TextEditingController();
    TextEditingController confirmPasswordController = TextEditingController();
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    return Scaffold(
      appBar: const MyAppBar(text: "Change Password"),
      body: Padding(
        padding: EdgeInsets.symmetric(
          vertical: height * 0.01,
          horizontal: width * 0.06,
        ),
        child: Column(
          children: [
            PasswordTextFeild(
              controller: oldPasswordController,
              headingText: "Old Password",
              hintText: "old password",
            ),
            PasswordTextFeild(
              controller: newPasswordController,
              headingText: "New Password",
              hintText: "new password",
            ),
            PasswordTextFeild(
              controller: confirmPasswordController,
              headingText: "Confirm Password",
              hintText: "confirm password",
            ),
          ],
        ),
      ),
      bottomNavigationBar: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: width * 0.062,
          vertical: height * 0.02,
        ),
        child: SizedBox(
          height: height * 0.07,
          child: CustomButton(
            text: "Update",
            onTap: () => Navigator.of(context).pop(),
            vspacing: height * 0.02,
            fontSize: width * 0.05,
          ),
        ),
      ),
    );
  }
}
