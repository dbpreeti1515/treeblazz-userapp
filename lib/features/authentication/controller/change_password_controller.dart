import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tree_blazz_01/controllers/network_controller.dart';
import 'package:tree_blazz_01/data/repositories/auth_repository.dart';
import 'package:tree_blazz_01/utils/comman/app_snackbar.dart';
import 'package:tree_blazz_01/utils/constant/app_images.dart';
import 'package:tree_blazz_01/utils/constant/app_text.dart';
import 'package:tree_blazz_01/utils/popups/full_screen_loader.dart';

class ChangePasswordController extends GetxController {
  static ChangePasswordController get instance => Get.find();

  // Variables
  final oldPassword = TextEditingController();
  final newPassword = TextEditingController();
  final confirmPassword = TextEditingController();

  GlobalKey<FormState> changePasswordFromKey = GlobalKey<FormState>();

  // Send Reset Password Email
  changePassword() async {
    try {
      FocusManager.instance.primaryFocus?.unfocus();

      // Check Internet connectivity
      final isConnected = await NetworkManager.instance.isConnected();
      if (!isConnected) {
        MySnackBar.customToast(message: AppText.noInternetMessage);
        return;
      }

      // Verify Password is Changed or not
      if (oldPassword.text.trim() == newPassword.text.trim()) {
        MySnackBar.showError(
          title: "Password Not Changed",
          message: "New Password should be different from the old password",
        );
        return;
      }

      FullScreenLoader.openLoadingDialog(
        "Processing your request...",
        AppImages.loadingAnimation,
      );

      if (!changePasswordFromKey.currentState!.validate()) {
        FullScreenLoader.stopLoading();
        return;
      }

      // Send Email to Reset Password
      await AuthRepository.instance.changePassword(
        oldPassword.text.trim(),
        confirmPassword.text.trim(),
      );

      FullScreenLoader.stopLoading();

      MySnackBar.showSuccess(
          title: 'Password Changed!',
          message:
              "Your password has been changed successfully. Please login with your new password.");

      // Clearing Fields
      newPassword.clear();
      oldPassword.clear();
      confirmPassword.clear();

      // Redirecting
      // fROM AUTHREPOSITORY
    } catch (e) {
      FullScreenLoader.stopLoading();
      MySnackBar.showError(title: "Oh Snap", message: e.toString());
    }
  }
}
