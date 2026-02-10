import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tree_blazz_01/data/repositories/user_repository.dart';
import 'package:tree_blazz_01/data/repositories/auth_repository.dart';
import 'package:tree_blazz_01/utils/routing/router.dart';
import 'package:tree_blazz_01/utils/comman/app_snackbar.dart';

class OtpController extends GetxController {
  var agr = Get.arguments;
  final FirebaseAuth _auth = FirebaseAuth.instance;
  var phoneNumber = ''.obs;
  var verificationId = ''.obs;
  var isLoading = false.obs;
  final userRepository = Get.put(UserRepository());

  final int otpLength = 6;
  var otpCode = List.generate(6, (index) => '').obs;
  var currentFocusIndex = 0.obs;

  final List<TextEditingController> controllers =
      List.generate(6, (index) => TextEditingController());

  void updateOtpCode(int index, String value) {
    if (value.length == 1) {
      otpCode[index] = value;
      currentFocusIndex.value = index + 1;
    } else if (value.isEmpty) {
      otpCode[index] = '';
      currentFocusIndex.value = index - 1;
    }
    otpCode.refresh();
  }

  String get concatenatedOtpCode => otpCode.join();

  void handleChange(String value, int index, BuildContext context) {
    if (value.length == 1 && index < otpLength - 1) {
      FocusScope.of(context).nextFocus();
    } else if (value.isEmpty && index > 0) {
      FocusScope.of(context).previousFocus();
    }

    updateOtpCode(index, value);
  }

  @override
  void onInit() {
    print('this is argument $agr');
    if (agr != null) {
      phoneNumber.value = agr['phone'] ?? '';
      verificationId.value = agr['verificationId'] ?? '';
    }
    super.onInit();
  }

  Future<void> verifyOtp() async {
    isLoading(true);
    String result = otpCode.join('');
    try {
      final credential = PhoneAuthProvider.credential(
        verificationId: verificationId.value,
        smsCode: result,
      );

      User? currentUser = _auth.currentUser;
      if (currentUser != null) {
        // Link the phone credential to the existing user
        await currentUser.updatePhoneNumber(credential);
      } else {
        // Fallback: This shouldn't happen in the registration flow, but handle just in case
        await _auth.signInWithCredential(credential);
      }

      MySnackBar.showSuccess(
        title: 'Phone Verified',
        message: 'Phone number updated successfully',
      );

      Map<String, dynamic> profileDetails = {
        'phone': phoneNumber.value,
        'isPhoneVerified': true,
      };
      await userRepository.updateSingleField(profileDetails);

      // Redirect to the next step
      // The prompt says "after registration it should redirect to otp screen after that email verification"
      // VerifyEmailScreen should be the next step if email is not verified.
      // But we can route to NavigationMenu and let AuthRepository redirect or rely on SignupController flow?
      // Since we are in OtpController, we can just go to the next logic.
      // If email is not verified, AuthRepository might redirect to VerifyEmailScreen.
      // Let's force check or just go to NavigationMenu which handles verification check in AuthRepo?
      // Wait, NavigationMenu is the home.
      // If we go to VerifyEmailScreen:
      // Get.offAll(() => VerifyEmailScreen(email: currentUser?.email));
      // But let's check what AppRoutes has for email verification?
      // Step 10: AppRoutes.userVerification? No, that's likely identity.
      // AuthRepo imports: import 'package:tree_blazz_01/features/authentication/view/screen/verify_email_screen.dart';
      // But AppRoutes doesn't seem to have verifyEmail?
      // Ah, AuthRepo uses `Get.offAll(() => VerifyEmailScreen(email: _auth.currentUser?.email));` directly without named route in some places.

      // Let's stick to user request: "after that email verification"
      if (currentUser != null && !currentUser.emailVerified) {
        // Using the widget directly as route might not be named
        // Or check if AppRoutes.verifyEmail exists? No.
        // Let's use AuthRepository.instance.screenRedirect() logic?
        AuthRepository.instance.screenRedirect();
      } else {
        Get.offAllNamed(AppRoutes.navigationMenu);
      }
    } catch (e) {
      MySnackBar.showError(title: 'Failed to verify OTP: $e');
      print(e);
    }
    isLoading(false);
  }

  Future<void> resendOtp() async {
    isLoading(true);
    try {
      await _auth.verifyPhoneNumber(
        phoneNumber: phoneNumber.value,
        verificationCompleted: (PhoneAuthCredential credential) async {
          // If we wanted auto-signin
        },
        verificationFailed: (FirebaseAuthException e) {
          MySnackBar.showError(title: e.message ?? 'Verification failed');
          isLoading(false);
        },
        codeSent: (String verificationId, int? resendToken) {
          this.verificationId.value = verificationId;
          MySnackBar.showSuccess(
              title: 'OTP Sent', message: 'OTP has been sent to your phone');
          isLoading(false);
        },
        timeout: const Duration(seconds: 60),
        codeAutoRetrievalTimeout: (String verificationId) {
          this.verificationId.value = verificationId;
        },
      );
    } catch (e) {
      isLoading(false);
      MySnackBar.showError(title: 'Error resending OTP: $e');
    }
  }
}
