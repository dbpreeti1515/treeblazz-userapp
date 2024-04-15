import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tree_blazz_01/controllers/network_controller.dart';
import 'package:tree_blazz_01/data/repositories/auth_repository.dart';
import 'package:tree_blazz_01/features/dynamic/authentication/view/screen/reset_password_screen.dart';
import 'package:tree_blazz_01/utils/comman/app_snackbar.dart';
import 'package:tree_blazz_01/utils/constant/app_images.dart';
import 'package:tree_blazz_01/utils/popups/full_screen_loader.dart';

class ForgetPasswordController extends GetxController {
  static ForgetPasswordController get instance => Get.find();

  // Variables
  final email = TextEditingController();
  GlobalKey<FormState> forgetpasswordFromKey = GlobalKey<FormState>();

  // Send Reset Password Email
  sendPasswordResetEmail() async {
    try {
      // Start Loading
      FullScreenLoader.openLoadingDialog(
        "Processing your request...",
        AppImages.loadingAnimation,
      );

      // Check Internet connectivity
      final isConnected = await NetworkManager.instance.isConnected();
      if (!isConnected) {
        // Remove Loader
        FullScreenLoader.stopLoading();
        MySnackBar.showError(
          title: "No Internet Connection",
          message: "Connect to a network for making this request",
        );
        return;
      }

      // Form Validation
      if (!forgetpasswordFromKey.currentState!.validate()) {
        // Remove Loader
        FullScreenLoader.stopLoading();
        return;
      }

      // Send Email to Reset Password
      await AuthRepository.instance.sendPasswordResetEmail(email.text.trim());

      // Remove Loader
      FullScreenLoader.stopLoading();

      // Show Success Message
      MySnackBar.showSuccess(
        title: 'Email Sent!',
        message: 'Email Link Sent to Reset your Password'.tr,
      );

      // Redirecting
      Get.to(() => ResetPasswordScreen(email: email.text.trim()));
    } catch (e) {
      // Remove Loader
      FullScreenLoader.stopLoading();
      MySnackBar.showError(title: "Oh Snap", message: e.toString());
    }
  }

  // Resend Password Reset Email
  resendPasswordResetEmail(String email) async {
    try {
      // Start Loading
      FullScreenLoader.openLoadingDialog(
        "Processing your request...",
        AppImages.loadingAnimation,
      );

      // Check Internet connectivity
      final isConnected = await NetworkManager.instance.isConnected();
      if (!isConnected) {
        // Remove Loader
        FullScreenLoader.stopLoading();
        MySnackBar.showError(
          title: "No Internet Connection",
          message: "Connect to a network for making this request",
        );
        return;
      }

      // Send Email to Reset Password
      await AuthRepository.instance.sendPasswordResetEmail(email);

      // Remove Loader
      FullScreenLoader.stopLoading();

      // Show Success Message
      MySnackBar.showSuccess(
        title: 'Email Sent!',
        message: 'Email Link Sent to Reset your Password'.tr,
      );
    } catch (e) {
      // Remove Loader
      FullScreenLoader.stopLoading();
      MySnackBar.showError(title: "Oh Snap", message: e.toString());
    }
  }
}
