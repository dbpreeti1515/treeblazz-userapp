import 'dart:async';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';
import 'package:tree_blazz_01/data/repositories/auth_repository.dart';
import 'package:tree_blazz_01/features/authentication/view/screen/success_screen.dart';
import 'package:tree_blazz_01/features/shop/order/controller/order_controller.dart';
import 'package:tree_blazz_01/utils/comman/app_snackbar.dart';
import 'package:tree_blazz_01/utils/constant/app_images.dart';
import 'package:tree_blazz_01/utils/constant/app_text.dart';

class VerifyEmailController extends GetxController {
  static VerifyEmailController get instance => Get.find();
  final RxBool canResend = true.obs;
  Rx<Timer> resendTimer =Timer(const Duration(seconds: 0), () {}).obs;
  final RxInt remainingSeconds = 0.obs;

  // Send Email Whenever Verify Screen appears & Set Timer for auto redirect.
  @override
  void onInit() {
    sendEmailVerification();
    setTimerForAutoRedirect();

    super.onInit();
  }

  @override
  void onClose() {
    resendTimer?.value.cancel();
    super.onClose();
  }

  // Send Email Verification Link
  Future<void> sendEmailVerification() async {
    if (!canResend.value) {
      MySnackBar.showWarning(
        title: "Please wait",
        message: "You can resend verification email after cooldown.",
      );
      return;
    }

    final user = FirebaseAuth.instance.currentUser;
    if (user == null) {
      MySnackBar.showError(title: "Error", message: "No user logged in.");
      return;
    }
    try {
      await user.sendEmailVerification(

      );
      MySnackBar.showSuccess(
        title: "Email Sent",
        message: "Please check your inbox and verify your email.",
      );
      canResend.value = false;
      remainingSeconds.value = 30;
      resendTimer?.value.cancel();
      resendTimer.value = Timer.periodic(const Duration(seconds: 1), (timer) {
        if (remainingSeconds.value == 0) {
          canResend.value = true;
          timer.cancel();
        } else {
          remainingSeconds.value--;
        }
      });


    } catch (e, stackTrace) {
      print("Error sending email verification: $e and $stackTrace");
      MySnackBar.showError(title: "Error", message: e.toString());
    }
  }


  // Timer to automatically redirect on Email Verification
  //? -- New Timer Code
  setTimerForAutoRedirect() {
    Timer.periodic(const Duration(seconds: 4), (timer) {
      final currentUser = FirebaseAuth.instance.currentUser;
      if (currentUser != null) {
        currentUser.reload().then((_) {
          if (currentUser.emailVerified) {
            timer.cancel();


            Get.off(() => SuccessScreen(
                  image: AppImages.successAnimation,
                  title: AppText.yourAccountCreatedTitle,
                  subtitle: AppText.yourAccountCreatedSubTitle,
                  onTap: () => AuthRepository.instance.screenRedirect(),
                ));
          }
        }).catchError((error) {
          // Handle error if reload fails
          print("Reload error: $error");
        });
      }
    });
  }

  // Manually Check if Email Verified
  checkEmailVerificationStatus() async {
    final currentUser = FirebaseAuth.instance.currentUser;
    if (currentUser != null && currentUser.emailVerified) {
      Get.off(() => SuccessScreen(
            image: AppImages.successAnimation,
            title: AppText.yourAccountCreatedTitle,
            subtitle: AppText.yourAccountCreatedSubTitle,
            onTap: () => AuthRepository.instance.screenRedirect(),
          ));
    }
  }
}
