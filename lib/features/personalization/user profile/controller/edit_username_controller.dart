import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tree_blazz_01/controllers/network_controller.dart';
import 'package:tree_blazz_01/controllers/user_controller.dart';
import 'package:tree_blazz_01/data/repositories/user_repository.dart';
import 'package:tree_blazz_01/features/personalization/user%20profile/view/screens/profile_screen.dart';
import 'package:tree_blazz_01/utils/comman/app_snackbar.dart';
import 'package:tree_blazz_01/utils/constant/app_images.dart';
import 'package:tree_blazz_01/utils/constant/app_text.dart';
import 'package:tree_blazz_01/utils/popups/full_screen_loader.dart';

class EditUsernameController extends GetxController {
  static EditUsernameController get instance => Get.find();

  // Variables
  final usernameController = TextEditingController();
  final editNameFormkey = GlobalKey<FormState>();
  final userController = UserController.instance;
  final userRepository = UserRepository.instance;


  @override
  void onInit() {
    usernameController.text = userController.user.value.userName;
    super.onInit();
  }

  Future<void> saveUserData() async {
    try {
      // Start Loading
      FullScreenLoader.openLoadingDialog(
        "We are updateing your information...",
        AppImages.loadingAnimation,
      );

      // Check Internet connectivity
      final isConnected = await NetworkManager.instance.isConnected();
      if (!isConnected) {
        MySnackBar.customToast(message: AppText.noInternetMessage);
        FullScreenLoader.stopLoading(); // Remove Loader
        return;
      }

      // Form Validation
      if (!editNameFormkey.currentState!.validate()) {
        FullScreenLoader.stopLoading(); // Remove Loader
        return;
      }

      // Update user's name in the Firebase Firestore
      Map<String, dynamic> data = {
        "userName": usernameController.text.trim(),
      };
      await userRepository.updateSingleField(data);

      // Update the user's name in the controller
      userController.user.value.userName = usernameController.text.trim();
      userController.user.refresh();


      // Remove Loader
      FullScreenLoader.stopLoading();

      // Show Success Message
      MySnackBar.showSuccess(
        title: 'Congratulations',
        message: 'Your name has been updated successfully.',
      );

      // Redirect to Back Screen
      Navigator.of(Get.context!).pop();
    } catch (e) {
      // Remove Loader
      FullScreenLoader.stopLoading();
      // Show some Generic Error to the user'
      MySnackBar.showWarning(title: e.toString());
    }
  }

  @override
  void onClose() {
    // Dispose the text editing controller when the controller is closed
    usernameController.dispose();
    super.onClose();
  }
}
