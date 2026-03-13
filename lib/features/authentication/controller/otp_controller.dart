import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tree_blazz_01/data/repositories/user_repository.dart';
import 'package:tree_blazz_01/data/repositories/auth_repository.dart';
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

      // Route using AuthRepository, which handles logic for email verification and guest/user storage setup
      AuthRepository.instance.screenRedirect();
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
