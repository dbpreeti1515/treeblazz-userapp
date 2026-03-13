import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:tree_blazz_01/features/personalization/address/controller/address_controller.dart';
import 'package:tree_blazz_01/features/personalization/address/view/widgets/address_card_widget.dart';
import 'package:tree_blazz_01/features/authentication/controller/signup_controller.dart';
import 'package:tree_blazz_01/features/authentication/view/widgets/passwordTextFeild.dart';
import 'package:tree_blazz_01/features/authentication/view/widgets/signup_upload_identity_widget.dart';
import 'package:tree_blazz_01/features/shop/search/widget/search_textfeild.dart';
import 'package:tree_blazz_01/features/static/pages/screens/terms_and_conditions_screen.dart';
import 'package:tree_blazz_01/utils/comman/my_textfeild.dart';
import 'package:tree_blazz_01/utils/constant/app_colors.dart';

import '../../../../utils/comman/my_button.dart';
import '../../../../utils/comman/my_text.dart';
import '../../../../utils/utils.dart';
import '../../../../utils/validators/validators.dart';
import '../../../static/pages/screens/privacy_policy_screen.dart';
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
    final addressController = Get.put(AddressController());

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
              const SignInUpHeading(isSignIn: false),
              SizedBox(height: height * 0.03),
              // -- Textfields
              Form(
                key: signupController.signUpFormKey,
                autovalidateMode: AutovalidateMode.always,
                child: Column(
                  children: [
                    MyTextFeild(
                      controller: signupController.nameController,
                      headingText: "Full Name",
                      hintText: "John deo",
                      prefixIcon: Iconsax.user_copy,
                      focusNode: signupController.nameNode,
                      validator: Validator.nullValidator,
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
                      isNumberTypeField: true,
                      prefixIcon: Iconsax.call_copy,
                      focusNode: signupController.phoneNode,
                      validator: Validator.validateContactNo,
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
                      keyboardType: TextInputType.emailAddress,
                      prefixIcon: Iconsax.direct_copy,
                      focusNode: signupController.emailNode,
                      readOnly: signupController.isSocialSignIn.value,
                      validator: Validator.validateEmail,
                      onSubmit: (p0) {
                        if (!signupController.isSocialSignIn.value) {
                          Utils.fieldFocusChange(
                              context,
                              signupController.emailNode,
                              signupController.passwordNode);
                        }
                      },
                    ),
                    Obx(() => signupController.isSocialSignIn.value
                        ? const SizedBox.shrink()
                        : Column(
                            children: [
                              PasswordTextFeild(
                                controller: signupController.passwordController,
                                headingText: "Password",
                                hintText: "**********",
                                focusNode: signupController.passwordNode,
                                validator: Validator.validatePassword,
                                onSubmit: (p0) {
                                  Utils.fieldFocusChange(
                                      context,
                                      signupController.passwordNode,
                                      signupController.confirmPasswordNode);
                                },
                              ),
                              PasswordTextFeild(
                                controller:
                                    signupController.confrimPasswordController,
                                headingText: "Confrim Password",
                                hintText: "***********",
                                prefixIcon: Iconsax.security_safe_copy,
                                focusNode: signupController.confirmPasswordNode,
                                validator: (value) {
                                  return Validator.validateConfirmPassword(
                                    value: value,
                                    valController: signupController
                                        .passwordController.text,
                                  );
                                },
                              ),
                            ],
                          )),
                  ],
                ),
              ),
              // -- User Address
              SizedBox(height: height * 0.02),
              MyTextPoppines(
                text: "Address",
                fontSize: width * 0.038,
                color: Colors.black.withValues(alpha: 0.4),
                fontWeight: FontWeight.w600,
              ),
              SizedBox(height: height * 0.02),
              SearchTextFeild(
                controller: addressController.addressController,
                heading: "Search for store address",
              ),
              SizedBox(height: height * 0.01),
              Obx(
                () => Row(
                  children: [
                    MyTextPoppines(
                      text: addressController.addressList.isNotEmpty
                          ? "Suggested Address"
                          : "No Address Found",
                      fontSize: width * 0.028,
                      fontWeight: FontWeight.w500,
                      color: AppColor.greyColor,
                    ),
                    const Spacer(),
                    TextButton(
                      style: TextButton.styleFrom(
                        fixedSize: Size(width * 0.2, height * 0.03),
                        maximumSize: Size(width * 0.2, height * 0.03),
                        minimumSize: Size(width * 0.2, height * 0.03),
                        padding: EdgeInsets.symmetric(
                          horizontal: width * 0.04,
                          vertical: 0,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(5),
                        ),
                      ),
                      onPressed: () {
                        if (addressController.addressList.isNotEmpty) {
                          addressController.addressList.clear();
                        }

                        Get.back();
                      },
                      child: MyTextPoppines(
                        text: "Done",
                        fontSize: width * 0.036,
                        fontWeight: FontWeight.w500,
                        color: AppColor.redColor,
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: height * 0.01),
              Obx(
                () => ListView.builder(
                  padding: EdgeInsets.zero,
                  shrinkWrap: true,
                  itemCount: addressController.addressList.length,
                  itemBuilder: (context, index) {
                    final address =
                        addressController.addressList[index]['description'];
                    return AddressCard(
                      address: address,
                      onTap: () {
                        addressController.selectGoogleAddress(address);
                      },
                    );
                  },
                ),
              ),
              // Upload identity
              SizedBox(height: height * 0.00),
              const SignupUploadIdentity(),
              // -- Accept T&C Check
              SizedBox(height: height * 0.03),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  const CustomCheckbox(),
                  SizedBox(width: width * 0.04),
                  SizedBox(
                    width: width * 0.8,
                    child: RichText(
                      text: TextSpan(
                        children: [
                          TextSpan(
                            text: 'Accept  ',
                            style: TextStyle(
                              fontSize: width * 0.034,
                              color: Colors.transparent,
                              shadows: [
                                Shadow(
                                  color: Colors.black.withValues(alpha: 0.6),
                                  offset: const Offset(0, -2),
                                )
                              ],
                            ),
                          ),
                          TextSpan(
                            text: 'Privacy Policy',
                            style: TextStyle(
                              fontSize: width * 0.034,
                              height: 1.9,
                              fontWeight: FontWeight.w500,
                              color: Colors.transparent,
                              decoration: TextDecoration.underline,
                              decorationColor: AppColor.darkBlue,
                              shadows: const [
                                Shadow(
                                  color: AppColor.darkBlue,
                                  offset: Offset(0, -2),
                                )
                              ],
                            ),
                            recognizer: TapGestureRecognizer()
                              ..onTap = () {
                                Get.toNamed(PrivacyAndPolicyScreen.routeName);
                              },
                          ),
                          TextSpan(
                            text: '  and  ',
                            style: TextStyle(
                              fontSize: width * 0.034,
                              color: Colors.transparent,
                              shadows: [
                                Shadow(
                                  color: Colors.black.withValues(alpha: 0.6),
                                  offset: const Offset(0, -2),
                                )
                              ],
                            ),
                          ),
                          TextSpan(
                            text: 'Terms and Conditions',
                            style: TextStyle(
                              fontSize: width * 0.034,
                              height: 1.9,
                              fontWeight: FontWeight.w500,
                              color: Colors.transparent,
                              decoration: TextDecoration.underline,
                              decorationColor: AppColor.darkBlue,
                              shadows: const [
                                Shadow(
                                  color: AppColor.darkBlue,
                                  offset: Offset(0, -2),
                                )
                              ],
                            ),
                            recognizer: TapGestureRecognizer()
                              ..onTap = () {
                                Get.toNamed(TermsAndConditionsScreen.routeName);
                              },
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: height * 0.05),
              // -- SignUp Button
              CustomButton(
                text: "Create Account",
                fontWeight: FontWeight.w600,
                onTap: () => signupController.onSignUp(context),
              ),
              SizedBox(height: height * 0.02),
              // -- Login With Social Options
              const LoginWithSocialWidget(),
              SizedBox(height: height * 0.02),
            ],
          ),
        ),
      ),
    );
  }
}
