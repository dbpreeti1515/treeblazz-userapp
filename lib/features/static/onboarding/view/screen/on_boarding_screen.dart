// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:tree_blazz_01/features/static/onboarding/controller/onboarding_controller.dart';
// import 'package:tree_blazz_01/features/static/onboarding/view/widgets/on_boarding_dot_navigation.dart';
// import 'package:tree_blazz_01/features/static/onboarding/view/widgets/onboarding_view_widget.dart';
// import 'package:tree_blazz_01/utils/constant/app_images.dart';
//
// import '../../../../../utils/comman/my_text.dart';
//
// class OnboardingScreen extends StatelessWidget {
//   static const String routeName = '/onBoarding';
//   const OnboardingScreen({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     final controller = Get.put(OnboardingController());
//     final height = MediaQuery.sizeOf(context).height;
//     final width = MediaQuery.sizeOf(context).width;
//     return Scaffold(
//       body: Stack(
//         alignment: Alignment.center,
//         children: [
//           PageView(
//             controller: controller.pageController,
//             onPageChanged: controller.onPageUpdateIndicator,
//             children: const [
//               OnboradingView(
//                 image: AppImages.onboarding1,
//                 title: "Welcome to Treeblazz",
//                 subtitle:
//                     "Streamline your operations and elevate your business with our all-in-one company app.",
//               ),
//               OnboradingView(
//                 image: AppImages.onboarding2,
//                 title: "Manage Your Team",
//                 subtitle:
//                     "Add, assign, and track tasks seamlessly to ensure your team stays productive and organized.",
//               ),
//               OnboradingView(
//                 image: AppImages.onboarding3,
//                 title: "Boost Performance",
//                 subtitle:
//                     "Gain valuable insights into your company's performance with comprehensive analytics and reporting tools.",
//               ),
//             ],
//           ),
//           Positioned(
//             bottom: height * 0.05,
//             child: const OnBoradingDotNavigation(),
//           ),
//           Obx(
//             () => Positioned(
//               top: 50,
//               right: 15,
//               child: InkWell(
//                 onTap: () => controller.skipPage(),
//                 child: MyTextPoppines(
//                   text: controller.currentIndex.value != 2 ? "Skip" : "Next",
//                   color: Colors.black,
//                   fontSize: width * 0.04,
//                   fontWeight: FontWeight.w600,
//                 ),
//               ),
//             ),
//           )
//         ],
//       ),
//     );
//   }
// }
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tree_blazz_01/features/static/onboarding/controller/onboarding_controller.dart';
import 'package:tree_blazz_01/features/static/onboarding/view/widgets/onboarding_view_widget.dart';
import 'package:tree_blazz_01/utils/constant/app_images.dart';

import '../../../../../utils/comman/my_text.dart';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../../utils/comman/my_text.dart';

// Ideally, put this in your AppColors file
const Color brandRed = Color(0xFFF40911);

class OnboardingScreen extends StatelessWidget {
  static const String routeName = '/onBoarding';
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(OnboardingController());
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;

    return Scaffold(
      backgroundColor: Colors.white, // Explicit white background
      body: Stack(
        alignment: Alignment.center,
        children: [
          /// Single onboarding view
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Image container (Adjust height as needed to prevent overflow)
              SizedBox(
                height: height * 0.45,
                child: Image.asset(
                  AppImages.onboarding1,
                  fit: BoxFit.cover,
                ),
              ),
              SizedBox(height: height * 0.04),

              // Title with RichText to highlight "Treeblazz"
              Padding(
                padding: EdgeInsets.symmetric(horizontal: width * 0.1),
                child: RichText(
                  textAlign: TextAlign.center,
                  text: TextSpan(
                    text: 'Welcome to ',
                    style: TextStyle(
                      fontFamily: 'Poppins', // Assuming you use Poppins based on your code
                      fontSize: width * 0.07,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                    children: const [
                      TextSpan(
                        text: 'Treeblazz',
                        style: TextStyle(
                          color: brandRed, // BRAND COLOR HERE
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              SizedBox(height: height * 0.02),

              // Subtitle
              Padding(
                padding: EdgeInsets.symmetric(horizontal: width * 0.1),
                child: MyTextPoppines(
                  text: "Streamline your operations and elevate your business with our all-in-one company app.",
                  color: Colors.grey.shade600,
                  fontSize: width * 0.038,
                  fontWeight: FontWeight.w400,
                  textAlign: TextAlign.center,
                  maxLines: 3,
                ),
              ),

              // Spacer to push content up slightly from the button
              SizedBox(height: height * 0.15),
            ],
          ),

          /// Get Started Button
          Positioned(
            bottom: height * 0.06,
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(30),
                boxShadow: [
                  BoxShadow(
                    color: brandRed.withAlpha(100), // Soft Red Shadow
                    blurRadius: 20,
                    offset: const Offset(0, 10),
                    spreadRadius: 2,
                  ),
                ],
              ),
              child: ElevatedButton(
                onPressed: controller.getStarted,
                style: ElevatedButton.styleFrom(
                  backgroundColor: brandRed, // BRAND COLOR BACKGROUND
                  foregroundColor: Colors.white, // Text Color
                  padding: EdgeInsets.symmetric(
                    horizontal: width * 0.2, // Wide button
                    vertical: height * 0.02,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                  elevation: 0, // We handled shadow in Container for custom glow
                ),
                child: Text(
                  "Get Started", // Fixed Grammar
                  style: TextStyle(
                    fontSize: width * 0.045,
                    fontWeight: FontWeight.w600,
                    fontFamily: 'Poppins',
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}