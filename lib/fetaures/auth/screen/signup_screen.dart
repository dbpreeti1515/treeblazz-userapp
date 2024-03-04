import 'package:flutter/material.dart';
import 'package:tree_blazz_01/res/comman/my_text_feild.dart';
import 'package:tree_blazz_01/fetaures/auth/widgets/passwordTextFeild.dart';
import 'package:tree_blazz_01/utils/extensions/extensions.dart';

import '../../../res/comman/app_colors.dart';
import '../../../res/comman/my_redbutton.dart';
import '../../../res/comman/my_text.dart';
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
    TextEditingController nameController = TextEditingController();
    TextEditingController phoneController = TextEditingController();
    TextEditingController emailController = TextEditingController();
    TextEditingController passwordController = TextEditingController();
    TextEditingController confrimPasswordController = TextEditingController();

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
              SizedBox(height: height * 0.02),
              // Signup + Signin Button + Create your free account
              InkWell(
                onTap: () => Navigator.pop(context),
                child: Container(
                  width: width * 0.09,
                  height: height * 0.05,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(width * 0.01),
                    color: AppColor.lightBlue,
                  ),
                  child: Icon(
                    Icons.arrow_back_ios_new,
                    color: AppColor.darkBlue,
                    size: width / 22,
                  ),
                ),
              ),
              const SignInUpHeading(isSignIn: false),
              MyTextFeild(
                  controller: nameController,
                  headingText: "Full Name",
                  hintText: "Jhon deo,"),
              MyTextFeild(
                controller: phoneController,
                headingText: "Phone Number",
                hintText: "79493**00",
              ),
              MyTextFeild(
                controller: emailController,
                headingText: "Email Address",
                hintText: "****@gmail.com",
              ),
              PasswordTextFeild(
                controller: passwordController,
                headingText: "Password",
                hintText: "**********",
              ),
              PasswordTextFeild(
                controller: confrimPasswordController,
                headingText: "Confrim Password",
                hintText: "***********",
              ),
              // Check box + Text
              SizedBox(height: height * 0.04),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const CustomCheckbox(),
                  SizedBox(
                    width: width * 0.8,
                    child: MyTextPoppines(
                      text:
                          "By doing signup you agree with all Terms and Conditions",
                      fontSize: width * 0.035,
                      color: Colors.black,
                    ),
                  ),
                ],
              ),
              SizedBox(height: height * 0.04),
              CustomButton(
                text: "Sign Up",
                onTap: () => context.pushNamedRoute("/bottomBar"),
              ),
              SizedBox(height: height * 0.01),
              const LoginWithSocialWidget()
            ],
          ),
        ),
      ),
    );
  }
}
