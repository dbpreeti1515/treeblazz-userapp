import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:tree_blazz_01/controllers/network_controller.dart';
import 'package:tree_blazz_01/controllers/user_controller.dart';
import 'package:tree_blazz_01/data/repositories/auth_repository.dart';
import 'package:tree_blazz_01/features/authentication/view/screen/verify_email_screen.dart';
import 'package:tree_blazz_01/features/static/navigation%20menu/view/navigation_menu.dart';
import 'package:tree_blazz_01/utils/comman/app_snackbar.dart';
import 'package:tree_blazz_01/utils/constant/app_images.dart';
import 'package:tree_blazz_01/utils/constant/app_text.dart';

import '../../../utils/popups/full_screen_loader.dart';

class SigninController extends GetxController {
  static SigninController get instance => Get.find();

  /// Variables
  final rememberMe = false.obs;
  final hidePassword = true.obs;
  final localStorage = GetStorage();
  final signInFormKey = GlobalKey<FormState>();
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();

  // @override
  // void onInit() {
  //   emailController.text = localStorage.read("REMEMBER_ME_EMAIL");
  //   passwordController.text = localStorage.read("REMEMBER_ME_PASSWORD");
  //   super.onInit();
  // }

  // -- Email and Password Signin
  Future<void> emailAndPasswordSignIn() async {
    try {
      // Start Loading
      FullScreenLoader.openLoadingDialog(
        "Logging you in...",
        AppImages.loadingAnimation,
      );

      // Check Internet connectivity
      final isConnected = await NetworkManager.instance.isConnected();
      if (!isConnected) {
        MySnackBar.customToast(
          message: AppText.noInternetMessage,
        );
        // Remove Loader
        FullScreenLoader.stopLoading();
        return;
      }

      // Form Validation
      if (!signInFormKey.currentState!.validate()) {
        // Remove Loader
        FullScreenLoader.stopLoading();
        return;
      }

      // Save Data if Remember Me is selected
      if (rememberMe.value) {
        localStorage.write("REMEMBER_ME_EMAIL", emailController.text.trim());
        localStorage.write(
            "REMEMBER_ME_PASSWORD", passwordController.text.trim());
      }

      // Signin user using Email & Password Authenticaton
      await AuthRepository.instance.signinWithEmailAndPassword(
        emailController.text.trim(),
        passwordController.text.trim(),
      );

      // Remove Loader
      FullScreenLoader.stopLoading();
      // final authUser = AuthRepository.instance.authUser;

      // Check if the user's email is verified
      AuthRepository.instance.screenRedirect();
      // if (authUser!.emailVerified) {
      //   // Fetch User Data
      //   await userController.fetchUserData();
      //   // If the user's email is verified, navigate to the Navigation Menu
      //   Get.offAll(() => const NavigationMenu());
      //   // Show Success Message
      //   MySnackBar.showSuccess(
      //     title: 'Congratulations',
      //     message: 'You have successfully logged in.',
      //   );
      // } else {
      //   // If the user's email is not verified, navigate to the VerifyEmailScreen
      //   Get.offAll(() => VerifyEmailScreen(email: authUser.email));
      //   // Show Warning Message
      //   MySnackBar.showWarning(
      //     title: 'Verification Required',
      //     message: 'Please verify your email address.',
      //   );
      // }
    } catch (e) {
      // Remove Loader
      FullScreenLoader.stopLoading();
      // Show some Generic Error to the user
      MySnackBar.showError(title: e.toString());
    }
  }

  // -- Google SignIn Authentication
  Future<void> googleSignIn() async {
    final userController = Get.put(UserController());
    try {
      // Start Loading
      FullScreenLoader.openLoadingDialog(
        "Logging you in...",
        AppImages.loadingAnimation,
      );

      // Check Internet connectivity
      final isConnected = await NetworkManager.instance.isConnected();
      if (!isConnected) {
        MySnackBar.customToast(
          message: AppText.noInternetMessage,
        );
        // Remove Loader
        FullScreenLoader.stopLoading();
        return;
      }

      // Google Authentication
      final userCredential = await AuthRepository.instance.signInWIthGoogle();

      // Store User Record
      await userController.saveUserRecord(userCredential);

      // Fetch User Data
      await userController.fetchUserData();

      // Remove Loader
      FullScreenLoader.stopLoading();

      // Redirect
      AuthRepository.instance.screenRedirect();
    } catch (e) {
      // Remove Loader
      FullScreenLoader.stopLoading();
      // Show some Generic Error to the user'
      MySnackBar.showError(title: e.toString());
    }
  }
}
