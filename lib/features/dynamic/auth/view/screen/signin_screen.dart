import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tree_blazz_01/features/dynamic/auth/controller/signin_controller.dart';
import 'package:tree_blazz_01/features/dynamic/auth/view/screen/forget_password_screen.dart';
import 'package:tree_blazz_01/res/comman/my_text.dart';

import '../../../../../res/comman/my_button.dart';
import '../../../../../res/comman/my_textfeild.dart';
import '../../../../../utils/validators/validators.dart';
import '../widgets/login_with_socail_widget.dart';
import '../widgets/passwordTextFeild.dart';
import '../widgets/signinup_heading_widget.dart';

class SignInScreen extends StatelessWidget {
  static const String routeName = '/signin';
  const SignInScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    final signinController = Get.put(SigninController());

    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(
            vertical: height * 0.03,
            horizontal: width * 0.045,
          ),
          // back button
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: height * 0.04),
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
              const SignInUpHeading(isSignIn: true),
              SizedBox(height: height * 0.03),
              // Textfields
              Form(
                key: signinController.signInFormKey,
                autovalidateMode: AutovalidateMode.onUserInteraction,
                child: Column(
                  children: [
                    MyTextFeild(
                      controller: signinController.emailController,
                      headingText: "Email Address",
                      hintText: "Enter your email",
                      validator: Validator().validateEmail,
                    ),
                    PasswordTextFeild(
                      controller: signinController.passwordController,
                      headingText: "Password",
                      hintText: "Enter your password",
                      validator: Validator().validatePassword,
                    ),
                  ],
                ),
              ),
              SizedBox(height: height * 0.02),
              // forget pass
              Align(
                alignment: Alignment.bottomRight,
                child: InkWell(
                  onTap: () => Get.to(const ForgetPasswordScreen()),
                  child: MyTextPoppines(
                    text: "Forget Password ?",
                    fontSize: width * 0.032,
                    color: Colors.black,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              // SignIn button
              SizedBox(height: height * 0.06),
              CustomButton(
                fontSize: width * 0.045,
                vspacing: height * 0.02,
                text: "Get Started",
                onTap: () => signinController.emailAndPasswordSignIn(),
              ),
              SizedBox(height: height * 0.02),
              // Login with social
              const LoginWithSocialWidget(
                isSignUp: false,
              )
            ],
          ),
        ),
      ),
    );
  }
}
