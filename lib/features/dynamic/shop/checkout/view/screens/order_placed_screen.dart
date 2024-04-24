import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tree_blazz_01/features/static/navigation%20menu/controller/navigation_menu_controller.dart';
import 'package:tree_blazz_01/features/static/navigation%20menu/view/navigation_menu.dart';
import 'package:tree_blazz_01/utils/constant/app_colors.dart';
import 'package:tree_blazz_01/utils/comman/my_text.dart';
import 'package:tree_blazz_01/utils/constant/app_images.dart';
import 'package:tree_blazz_01/utils/extensions/extensions.dart';

import '../../../../../../utils/comman/my_button.dart';

class OrderPlacedScreen extends StatelessWidget {
  static const String routeName = '/orderPlaced';
  const OrderPlacedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    return Scaffold(
      body: Padding(
        padding: EdgeInsets.symmetric(
          vertical: height * 0.03,
          horizontal: width * 0.06,
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            SizedBox(height: height * 0.1),
            Column(
              children: [
                Image.asset(
                  AppImages.fireworkBackground,
                  width: width * 0.5,
                ),
                SizedBox(height: height * 0.04),
                MyTextSansPro(
                  text: "Congratutlations!",
                  fontSize: width * 0.068,
                  fontWeight: FontWeight.w600,
                ),
                SizedBox(height: height * 0.01),
                MyTextSansPro(
                  text:
                      "You have successfully made a payment. \n Enjoy our services!",
                  fontSize: width * 0.036,
                  color: AppColor.greyColor,
                  fontWeight: FontWeight.w500,
                  textAlign: TextAlign.center,
                  maxLines: 10,
                ),
              ],
            ),
            Column(
              children: [
                CustomButton(
                  text: "Continue Shopping",
                  onTap: () => Get.offAll(() => const NavigationMenu()),
                  vspacing: height * 0.02,
                  fontSize: width * 0.043,
                  buttonColor: AppColor.black,
                ),
                // SizedBox(height: height * 0.01),
                // CustomButton(
                //   text: "Track Order",
                //   onTap: () {
                //     Get.offAll(() => const NavigationMenu());
                //     NavigationMenuController.instance.onItemTapped(2);
                //   },
                //   vspacing: height * 0.02,
                //   fontSize: width * 0.043,
                // ),
              ],
            )
          ],
        ),
      ),
    );
  }
}
