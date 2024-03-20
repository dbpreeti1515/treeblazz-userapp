import 'dart:async';

import 'package:get/get.dart';
import 'package:tree_blazz_01/data/repositories/auth_repository.dart';
import 'package:tree_blazz_01/res/comman/app_snackbar.dart';

class VerifyEmailController extends GetxController {
  static VerifyEmailController get instance => Get.find();

  // Send Email Verification Link
  sendEmailVerification() async {
    try {
      await AuthRepository.instance.sendEmailVerification();
      MySnackBar.showSuccess(
          title: "Email Sent",
          message: "Please Check your inbox and verify your email.");
    } catch (e) {
      MySnackBar.showError(title: "Oh Snap!", message: e.toString());
    }
  }

  // Timer to automatically redirect on Email Verification
  sendTimerForAutoRedirect() {
    //Timer.periodic(const Duration(seconds: 1), (timer) { })
  }
}
