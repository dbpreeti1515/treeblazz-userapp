import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:tree_blazz_01/controllers/user_controller.dart';
import 'package:tree_blazz_01/data/repositories/auth_repository.dart';
import 'package:tree_blazz_01/utils/comman/my_appbar.dart';
import 'package:tree_blazz_01/utils/comman/my_button.dart';
import 'package:tree_blazz_01/utils/comman/image/app_circular_image.dart';
import 'package:tree_blazz_01/utils/constant/app_colors.dart';
import 'package:tree_blazz_01/utils/extensions/extensions.dart';
import 'package:tree_blazz_01/utils/popups/warning_popup.dart';

import '../../../../../utils/comman/my_text.dart';
import '../../../../../utils/routing/router.dart';

class ProfileScreen extends StatelessWidget {
  static const String routeName = '/profile';
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    final userController = UserController.instance;
    final user = userController.user.value;

    return Scaffold(
      appBar: const MyAppBarWithoutButton(text: "Profile"),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: width * 0.06,
            vertical: height * 0.02,
          ),
          child: Column(
            children: [
              // -- Profile Card
              Container(
                width: width,
                padding: EdgeInsets.symmetric(
                  vertical: height * 0.024,
                  horizontal: width * 0.03,
                ),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  color: const Color.fromARGB(141, 239, 239, 239),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    // -- Profile Image
                    Expanded(
                      child:Obx(() {
                        final user = userController.user.value;

                        return AppCircularImage(
                          backgroundColor: user.profilePicture.isNotEmpty
                              ? AppColor.greyColor
                              : AppColor.white,
                          width: width * 0.06,
                          image: user.profilePicture,
                          isNetworkImage: user.profilePicture.isNotEmpty,
                        );
                      })

                    ),
                    SizedBox(width: width * 0.04),
                    // -- Profile Details
                    Expanded(
                      flex: 5,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Obx(
                                () => SizedBox(
                                  width: width * 0.5,
                                  child: MyTextSansPro(
                                    text: userController.user.value.userName,
                                    fontSize: width * 0.04,
                                    fontWeight: FontWeight.w600,
                                    maxLines: 1,
                                  ),
                                ),
                              ),
                              Visibility(
                                visible: user.isEmailVerified,
                                child: Icon(
                                  Iconsax.verify,
                                  color: Colors.blue,
                                  size: width * 0.04,
                                ),
                              )
                            ],
                          ),
                          SizedBox(height: height * 0.002),
                          MyTextSansPro(
                            text: user.email,
                            fontSize: width * 0.035,
                            fontWeight: FontWeight.w500,
                            color: AppColor.black,
                          ),
                        ],
                      ),
                    ),
                    // -- Edit Profile
                    InkWell(
                      onTap: () => context.pushNamedRoute(AppRoutes.editProfile),
                      child: CircleAvatar(
                        radius: width * 0.055,
                        backgroundColor: Colors.white,
                        child: Icon(
                          Iconsax.edit_copy,
                          size: width * 0.045,
                          color: AppColor.black,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: height * 0.05),
              // -- Account Settings
              Align(
                alignment: Alignment.topLeft,
                child: MyTextPoppines(
                  text: "Account Settings",
                  fontSize: width * 0.036,
                  fontWeight: FontWeight.w600,
                  color: Colors.black,
                ),
              ),
              SizedBox(height: height * 0.01),
              SettingMenuTile(
                title: "Address",
                subTitle: "Manage your address book",
                icon: Iconsax.safe_home_copy,
                onTap: () => context.pushNamedRoute(AppRoutes.myAddress),

              ),
              SettingMenuTile(
                title: "Verification",
                subTitle: "Verify your account to access all features",
                icon: Iconsax.verify_copy,
                onTap: () => context.pushNamedRoute(AppRoutes.userVerification),
              ),
              SettingMenuTile(
                title: "Change Password",
                subTitle: "Change your account password",
                icon: Iconsax.password_check_copy,
                onTap: () => context.pushNamedRoute(AppRoutes.changePassword),
              ),
              SettingMenuTile(
                title: "Notifications",
                subTitle: "Set all kind of notifications messages",
                icon: Iconsax.notification_copy,
                onTap: () => context.pushNamedRoute(AppRoutes.setNotification),
              ),
              SettingMenuTile(
                title: "Terms and Conditions",
                subTitle: "Set all kind of notifications messages",
                icon: Iconsax.document_upload_copy,
                onTap: () => context.pushNamedRoute(AppRoutes.terms),
              ),
              SettingMenuTile(
                title: "Help",
                subTitle: "Set all kind of notifications messages",
                icon: Icons.headset_mic_outlined,
                onTap: () => context.pushNamedRoute(AppRoutes.support),
              ),
              SettingMenuTile(
                title: "Privacy Policy",
                subTitle: "Privacy Policy of the app",
                icon: Iconsax.security_copy,
                onTap: () => context.pushNamedRoute(AppRoutes.privacyPolicy),
              ),
              SettingMenuTile(
                title: "Frequently Asked Questions",
                subTitle: "Set all kind of notifications messages",
                icon: Iconsax.message_question_copy,
                onTap: () => context.pushNamedRoute(AppRoutes.faq),
              ),
              SettingMenuTile(
                title: "Rate Our Application",
                subTitle: "Rate our application on playstore",
                icon: Iconsax.play_copy,
                onTap: () {},
              ),
              SizedBox(height: height * 0.02),
              CustomBorderButton(
                text: "Logout",
                onTap: () => showDialog(
                  context: context,
                  builder: (BuildContext context) {
                    return WarningPopup(
                      title: "Logout",
                      message: "Are you sure you want to logout?",
                      onConfirm: () => AuthRepository.instance.logout(),
                    );
                  },
                ),
              ),
              SizedBox(height: height * 0.02),
            ],
          ),
        ),
      ),
    );
  }
}

class SettingMenuTile extends StatelessWidget {
  final String title, subTitle;
  final IconData icon;
  final VoidCallback onTap;
  const SettingMenuTile(
      {super.key,
      required this.title,
      required this.subTitle,
      required this.icon,
      required this.onTap});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: EdgeInsets.symmetric(
          vertical: height * 0.02,
          horizontal: width * 0.015,
        ),
        child: Row(
          children: [
            Icon(
              icon,
              size: width * 0.07,
              color: AppColor.redColor,
            ),
            SizedBox(width: width * 0.04),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                MyTextPoppines(
                  text: title,
                  fontSize: width * 0.038,
                  fontWeight: FontWeight.w600,
                  color: Colors.black,
                ),
                SizedBox(height: height * 0.005),
                SizedBox(
                  width: width * .7,
                  child: MyTextPoppines(
                    text: subTitle,
                    fontSize: width * 0.026,
                    fontWeight: FontWeight.w500,
                    color: Colors.grey,
                  ),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}
