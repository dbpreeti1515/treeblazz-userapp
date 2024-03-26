import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tree_blazz_01/features/dynamic/auth/controller/signup_controller.dart';
import 'package:tree_blazz_01/features/dynamic/auth/view/widgets/passwordTextFeild.dart';
import 'package:tree_blazz_01/res/comman/my_textfeild.dart';
import 'package:tree_blazz_01/res/constant/app_colors.dart';

import '../../../../../res/comman/my_button.dart';
import '../../../../../res/comman/my_text.dart';
import '../../../../../utils/utils.dart';
import '../../../../../utils/validators/validators.dart';
import '../widgets/custom_checkbox_widget.dart';
import '../widgets/login_with_socail_widget.dart';
import '../widgets/signinup_heading_widget.dart';

class SignUpScreen extends StatelessWidget {
  static const String routeName = '/signup';
  const SignUpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    final signupController = Get.put(SignupController());

    return Scaffold(
      body: Padding(
        padding: EdgeInsets.symmetric(
          vertical: height * 0.03,
          horizontal: width * 0.045,
        ),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: height * 0.04),
              // Signup + Signin Button + Create your free account
              // InkWell(
              //   onTap: () => Navigator.pop(context),
              //   child: Container(
              //     width: width * 0.09,
              //     height: height * 0.05,
              //     decoration: BoxDecoration(
              //       borderRadius: BorderRadius.circular(width * 0.01),
              //       color: AppColor.lightBlue,
              //     ),
              //     child: Icon(
              //       Icons.arrow_back_ios_new,
              //       color: AppColor.darkBlue,
              //       size: width / 22,
              //     ),
              //   ),
              // ),
              // SizedBox(height: height * 0.02),
              const SignInUpHeading(isSignIn: false),
              SizedBox(height: height * 0.03),
              // Textfields
              Form(
                key: signupController.signUpFormKey,
                autovalidateMode: AutovalidateMode.always,
                child: Column(
                  children: [
                    MyTextFeild(
                      controller: signupController.nameController,
                      headingText: "Full Name",
                      hintText: "Jhon deo",
                      focusNode: signupController.nameNode,
                      validator: Validator().nullValidator,
                      onSubmit: (p0) {
                        Utils.fieldFocusChange(
                            context,
                            signupController.nameNode,
                            signupController.phoneNode);
                      },
                    ),
                    MyTextFeild(
                      controller: signupController.phoneController,
                      headingText: "Phone Number",
                      hintText: "79493**00",
                      focusNode: signupController.phoneNode,
                      validator: Validator().validateContactNo,
                      onSubmit: (p0) {
                        Utils.fieldFocusChange(
                            context,
                            signupController.phoneNode,
                            signupController.emailNode);
                      },
                    ),
                    MyTextFeild(
                      controller: signupController.emailController,
                      headingText: "Email Address",
                      hintText: "****@gmail.com",
                      focusNode: signupController.emailNode,
                      validator: Validator().validateEmail,
                      onSubmit: (p0) {
                        Utils.fieldFocusChange(
                            context,
                            signupController.emailNode,
                            signupController.passwordNode);
                      },
                    ),
                    PasswordTextFeild(
                      controller: signupController.passwordController,
                      headingText: "Password",
                      hintText: "**********",
                      focusNode: signupController.passwordNode,
                      validator: Validator().validatePassword,
                      onSubmit: (p0) {
                        Utils.fieldFocusChange(
                            context,
                            signupController.passwordNode,
                            signupController.confirmPasswordNode);
                      },
                    ),
                    PasswordTextFeild(
                      controller: signupController.confrimPasswordController,
                      headingText: "Confrim Password",
                      hintText: "***********",
                      focusNode: signupController.confirmPasswordNode,
                      validator: (value) {
                        return Validator().validateConfirmPassword(
                          value: value,
                          valController:
                              signupController.passwordController.text,
                        );
                      },
                    ),
                  ],
                ),
              ),
              // Check box + Text
              SizedBox(height: height * 0.04),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const CustomCheckbox(),
                  SizedBox(
                    width: width * 0.8,
                    child: RichText(
                      text: TextSpan(
                        children: [
                          TextSpan(
                            text: 'By doing signup your agree with all ',
                            style: TextStyle(
                              height: 1.5,
                              fontSize: width * 0.036,
                              color: Colors.black.withOpacity(0.6),
                            ),
                          ),
                          TextSpan(
                            text: ' Privacy Policy ',
                            style: TextStyle(
                              fontSize: width * 0.036,
                              height: 1.9,
                              fontWeight: FontWeight.w500,
                              color: AppColor.redColor,
                              decoration: TextDecoration.underline,
                            ),
                            recognizer: TapGestureRecognizer()..onTap = () {},
                          ),
                          TextSpan(
                            text: ' and ',
                            style: TextStyle(
                              height: 1.5,
                              fontSize: width * 0.036,
                              color: Colors.black.withOpacity(0.6),
                            ),
                          ),
                          TextSpan(
                            text: ' Terms and Conditions',
                            style: TextStyle(
                              fontSize: width * 0.036,
                              height: 1.5,
                              color: AppColor.redColor,
                              decoration: TextDecoration.underline,
                              fontWeight: FontWeight.w500,
                            ),
                            recognizer: TapGestureRecognizer()..onTap = () {},
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: height * 0.03),
              CustomButton(
                text: "Create Account",
                fontSize: width * 0.045,
                vspacing: height * 0.02,
                fontWeight: FontWeight.w600,
                onTap: () => signupController.onSignUp(context),
              ),
              SizedBox(height: height * 0.03),
              const LoginWithSocialWidget(),
              SizedBox(height: height * 0.04),
            ],
          ),
        ),
      ),
    );
  }
}
