import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:tree_blazz_01/controllers/user_controller.dart';
import 'package:tree_blazz_01/features/personalization/user%20profile/view/screens/edit_user_name_screen.dart';
import 'package:tree_blazz_01/utils/comman/app_toastbar.dart';
import 'package:tree_blazz_01/utils/comman/my_text.dart';
import 'package:tree_blazz_01/utils/comman/shimmer/app_shimmer_effect.dart';
import 'package:tree_blazz_01/utils/comman/sizes.dart';
import 'package:tree_blazz_01/utils/comman/widgets/app_circular_image.dart';
import 'package:tree_blazz_01/utils/comman/widgets/full_screen_image_viewer.dart';
import 'package:tree_blazz_01/utils/constant/app_colors.dart';
import 'package:tree_blazz_01/utils/constant/app_images.dart';
import 'package:tree_blazz_01/utils/comman/my_appbar.dart';
import 'package:tree_blazz_01/utils/comman/my_textfeild.dart';

import '../../../../../utils/comman/my_button.dart';

class EditProfileScreen extends StatelessWidget {
  static const String routeName = '/editProfile';
  const EditProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = UserController.instance;
    final user = controller.user.value;
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    return Scaffold(
      appBar: const MyAppBar(text: "Edit Profile"),
      body: Padding(
        padding: EdgeInsets.symmetric(
          vertical: height * 0.01,
          horizontal: width * 0.05,
        ),
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.symmetric(horizontal: width * 0.24),
              // -- Profile Images + Change button
              child: Stack(
                children: [
                  Obx(() {
                    if (controller.updateProfilePictureLoading.value == true) {
                      return Container(
                        width: width * 0.24,
                        height: height * 0.12,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(100),
                          color: Colors.grey[200],
                        ),
                        child: Center(
                          child: SizedBox(
                            width: width * 0.04,
                            height: width * 0.04,
                            child: const CircularProgressIndicator(
                              color: AppColor.redColor,
                            ),
                          ),
                        ),
                      );
                    }
                    return GestureDetector(
                      onTap: () => Get.to(
                        () => FullScreenImageView(
                          images: [controller.user.value.profilePicture],
                          currentIndex: 0,
                        ),
                      ),
                      child: AppCircularImage(
                        width: width * 0.12,
                        height: height * 0.12,
                        image: controller.user.value.profilePicture,
                        isNetworkImage:
                            controller.user.value.profilePicture.isNotEmpty,
                      ),
                    );
                  }),
                  Positioned(
                    right: 0,
                    bottom: 10,
                    child: InkWell(
                      onTap: () => controller.uploadProfileImage(),
                      child: CircleAvatar(
                        radius: width * 0.03,
                        backgroundColor:
                            const Color.fromARGB(255, 206, 206, 206),
                        child: Icon(
                          Icons.edit,
                          size: width * 0.04,
                        ),
                      ),
                    ),
                  )
                ],
              ),
            ),
            const SizedBox(height: TSizes.spaceBtwItems),
            const Divider(),
            const SizedBox(height: TSizes.spaceBtwItems),
            // -- Store Informations
            Align(
              alignment: Alignment.topLeft,
              child: MyTextPoppines(
                text: "Personal Information",
                fontSize: width * 0.036,
                fontWeight: FontWeight.w600,
                color: Colors.black,
              ),
            ),
            const SizedBox(height: TSizes.spaceBtwItems),
            ProfileMenu(
              onTap: () {
                Clipboard.setData(ClipboardData(text: user.id));
                ToastBar.show(context, "Text Copied Succesfully!");
              },
              title: "User Id",
              value: user.id,
              icon: Iconsax.copy_copy,
            ),
            Obx(
              () => ProfileMenu(
                onTap: () => Get.to(() => const EditUserNameScreen()),
                title: "User Name",
                value: controller.user.value.userName,
              ),
            ),
            ProfileMenu(
              onTap: () {
                Clipboard.setData(ClipboardData(text: user.email));
                ToastBar.show(context, "Text Copied Succesfully!");
              },
              title: "Email",
              value: user.email,
              icon: Iconsax.copy_copy,
            ),
            ProfileMenu(
              onTap: () {
                if (user.phone!.isNotEmpty) {
                  Clipboard.setData(ClipboardData(text: user.phone!));
                  ToastBar.show(context, "Text Copied Succesfully!");
                } else {
                  ToastBar.show(context, "No data found!");
                }
              },
              title: "Phone",
              value: user.phone!.isNotEmpty ? user.phone! : "No data found",
              icon: Iconsax.copy_copy,
            ),
            const SizedBox(height: TSizes.spaceBtwItems),
            const Divider(),
            const SizedBox(height: TSizes.spaceBtwItems),
            CustomBorderButton(
              text: "Delete Account",
              fontSize: width * 0.034,
              vspacing: height * 0.012,
              onTap: () => controller.deleteAccountWarningPopup(),
            ),
          ],
        ),
      ),
      // bottomNavigationBar: Padding(
      //   padding: EdgeInsets.symmetric(
      //     horizontal: width * 0.062,
      //     vertical: height * 0.02,
      //   ),
      //   child: SizedBox(
      //     height: height * 0.07,
      //     child: CustomButton(
      //       text: "Update",
      //       onTap: () => Navigator.of(context).pop(),
      //       vspacing: height * 0.02,
      //       fontSize: width * 0.05,
      //     ),
      //   ),
      // ),
    );
  }
}

class ProfileMenu extends StatelessWidget {
  final String title, value;
  final IconData? icon;
  final VoidCallback onTap;
  const ProfileMenu({
    super.key,
    required this.title,
    required this.value,
    required this.onTap,
    this.icon,
  });

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    return Padding(
      padding: EdgeInsets.symmetric(vertical: height * 0.01),
      child: GestureDetector(
        onTap: onTap,
        child: Row(
          children: [
            Expanded(
              flex: 3,
              child: MyTextPoppines(
                text: title,
                fontSize: width * 0.03,
                fontWeight: FontWeight.w500,
                color: Colors.grey,
              ),
            ),
            Expanded(
              flex: 5,
              child: MyTextPoppines(
                text: value,
                fontSize: width * 0.03,
                fontWeight: FontWeight.w500,
                color: Colors.black,
              ),
            ),
            Icon(
              icon ?? CupertinoIcons.chevron_right,
              size: width * 0.04,
            )
          ],
        ),
      ),
    );
  }
}
