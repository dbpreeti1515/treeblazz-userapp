import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:tree_blazz_01/features/shop/support/controllers/support_controller.dart';
import 'package:tree_blazz_01/utils/constant/app_colors.dart';
import 'package:tree_blazz_01/utils/constant/app_images.dart';
import 'package:tree_blazz_01/utils/comman/my_appbar.dart';
import 'package:tree_blazz_01/utils/comman/my_text.dart';
import 'package:tree_blazz_01/utils/comman/my_textfeild.dart';
import 'package:tree_blazz_01/utils/constant/app_text.dart';
import 'package:tree_blazz_01/utils/validators/validators.dart';

import '../../../../utils/comman/my_button.dart';

class SupportScreen extends StatelessWidget {
  static const String routeName = '/support';
  const SupportScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    final controller = Get.put(SupportController());
    return Scaffold(
      appBar: const MyAppBar(text: "App Support"),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: width * 0.045,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: height * 0.02),
              // Heading
              MyTextPoppines(
                text:
                    "Get the Assistance You Need from Our Team of Experts..!!",
                fontSize: width * 0.03,
                fontWeight: FontWeight.w500,
                color: AppColor.greyColor,
              ),
              SizedBox(height: height * 0.03),
              Align(
                alignment: Alignment.center,
                child: Image.asset(
                  AppImages.support,
                  width: width * 0.7,
                  height: height * 0.25,
                  fit: BoxFit.cover,
                ),
              ),
              // Align(
              //   alignment: Alignment.center,
              //   child: MyTextPoppines(
              //     text: "Get the Assistance You Need",
              //     fontSize: width * 0.038,
              //     fontWeight: FontWeight.w600,
              //     color: AppColor.black,
              //   ),
              // ),
              SizedBox(height: height * 0.03),
              MyTextPoppines(
                text: "Submit your query here..!!",
                fontSize: width * 0.036,
                fontWeight: FontWeight.w600,
                color: Colors.black,
              ),
              Form(
                key: controller.formKey,
                child: Column(
                  children: [
                    MyTextFeild(
                      controller: controller.nameController,
                      headingText: "Name",
                      hintText: "Enter your name",
                      validator: Validator.validateName,
                    ),
                    MyTextFeild(
                      controller: controller.emailController,
                      headingText: "Email",
                      hintText: "Enter your email",
                      validator: Validator.validateEmail,
                    ),
                    MyTextFeild(
                      controller: controller.messageController,
                      headingText: "Query",
                      hintText: "Enter your query here",
                      maxLines: 4,
                      validator: Validator.validateCancellationMessage,
                    ),
                  ],
                ),
              ),
              SizedBox(height: height * 0.03),
            ],
          ),
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: width * 0.062,
            vertical: height * 0.01,
          ),
          child: SizedBox(
            height: height * 0.07,
            child: CustomButton(
              text: "Send",
              onTap: () => controller.submitQuery(context),
              //     onTap: () => Navigator.of(context).pop(),
            ),
          ),
        ),
      ),
    );
  }
}
