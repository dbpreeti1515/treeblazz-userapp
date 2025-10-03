import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tree_blazz_01/features/static/onboarding/controller/onboarding_controller.dart';
import 'package:tree_blazz_01/features/static/onboarding/view/widgets/on_boarding_dot_navigation.dart';
import 'package:tree_blazz_01/features/static/onboarding/view/widgets/onboarding_view_widget.dart';
import 'package:tree_blazz_01/utils/constant/app_images.dart';

import '../../../../../utils/comman/my_text.dart';

class OnboardingScreen extends StatelessWidget {
  static const String routeName = '/onBoarding';
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(OnboardingController());
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    return Scaffold(
      body: Stack(
        alignment: Alignment.center,
        children: [
          PageView(
            controller: controller.pageController,
            onPageChanged: controller.onPageUpdateIndicator,
            children: const [
              OnboradingView(
                image: AppImages.onboarding1,
                title: "Welcome to Treeblazz",
                subtitle:
                    "Streamline your operations and elevate your business with our all-in-one company app.",
              ),
              OnboradingView(
                image: AppImages.onboarding2,
                title: "Manage Your Team",
                subtitle:
                    "Add, assign, and track tasks seamlessly to ensure your team stays productive and organized.",
              ),
              OnboradingView(
                image: AppImages.onboarding3,
                title: "Boost Performance",
                subtitle:
                    "Gain valuable insights into your company's performance with comprehensive analytics and reporting tools.",
              ),
            ],
          ),
          Positioned(
            bottom: height * 0.05,
            child: const OnBoradingDotNavigation(),
          ),
          Obx(
            () => Positioned(
              top: 50,
              right: 15,
              child: InkWell(
                onTap: () => controller.skipPage(),
                child: MyTextPoppines(
                  text: controller.currentIndex.value != 2 ? "Skip" : "Next",
                  color: Colors.black,
                  fontSize: width * 0.04,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          )
        ],
      ),
    );
  }
}
