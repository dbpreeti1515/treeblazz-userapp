import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:tree_blazz_01/features/authentication/controller/otp_controller.dart';
import 'package:tree_blazz_01/utils/comman/my_appbar.dart';
import 'package:tree_blazz_01/utils/comman/my_button.dart';
import 'package:tree_blazz_01/utils/constant/app_colors.dart';

import '../../../../utils/constant/app_svgs.dart';

class OtpScreen extends StatelessWidget {
  static const String routeName = '/otp';
  const OtpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    final controller = Get.put(OtpController());

    return Scaffold(
      appBar: const MyAppBar(
        text: 'Verification',
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(
            horizontal: width * 0.08, vertical: height * 0.02),
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Padding(
                padding: EdgeInsets.symmetric(horizontal: width * 0.1),
                child: const Text(
                  "Enter the 6-digit code sent to your mobile number",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 15,
                    color: Colors.black87,
                  ),
                ),
              ),
              SizedBox(height: height * 0.055),
              SvgPicture.asset(
                AppSvg.otp,
                height: height * 0.1,
                colorFilter:
                    const ColorFilter.mode(AppColor.redColor, BlendMode.srcIn),
              ),
              SizedBox(height: height * 0.005),
              Obx(() => Text(
                    controller.phoneNumber.value,
                    style: const TextStyle(
                        fontSize: 18, fontWeight: FontWeight.bold),
                  )),
              const SizedBox(height: 30),
              Obx(() {
                return Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: List.generate(controller.otpLength, (index) {
                    bool isFocused =
                        controller.currentFocusIndex.value == index;

                    return Container(
                      width: width * 0.12,
                      height: width * 0.12,
                      decoration: BoxDecoration(
                        border: Border.all(
                            color: isFocused ? AppColor.redColor : Colors.grey,
                            width: isFocused ? 2 : 1),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Center(
                        child: TextField(
                          cursorHeight: width * 0.05,
                          controller: controller.controllers[index],
                          onChanged: (value) =>
                              controller.handleChange(value, index, context),
                          textAlign: TextAlign.center,
                          keyboardType: TextInputType.number,
                          textAlignVertical: TextAlignVertical.center,
                          maxLength: 1,
                          decoration: const InputDecoration(
                              counterText: '',
                              border: InputBorder.none,
                              isCollapsed: true),
                          style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              height: 1,
                              color:
                                  isFocused ? AppColor.redColor : Colors.black),
                        ),
                      ),
                    );
                  }),
                );
              }),
              SizedBox(height: height * 0.03),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text("Didn't receive the code?"),
                  TextButton(
                    onPressed: () async {
                      await controller.resendOtp();
                    },
                    child: const Text(
                      'Resend Code',
                      style: TextStyle(
                          color: AppColor.redColor,
                          fontWeight: FontWeight.bold),
                    ),
                  ),
                ],
              ),
              SizedBox(height: height * 0.05),
              Obx(() => controller.isLoading.value
                  ? const CircularProgressIndicator()
                  : CustomButton(
                      text: 'VERIFY',
                      onTap: controller.verifyOtp,
                    ))
            ],
          ),
        ),
      ),
    );
  }
}
