import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tree_blazz_01/controllers/network_controller.dart';
import 'package:tree_blazz_01/data/models/user_model.dart';
import 'package:tree_blazz_01/data/repositories/auth_repository.dart';
import 'package:tree_blazz_01/data/repositories/user_repository.dart';
import 'package:tree_blazz_01/fetaures/dynamic/auth/view/screen/verify_email_screen.dart';
import 'package:tree_blazz_01/res/comman/app_snackbar.dart';
import 'package:tree_blazz_01/utils/popups/full_screen_loader.dart';

class AuthController extends GetxController {
  static AuthController get instance => Get.find();

  /// Controllers
  // signin controllers
  TextEditingController siginEmailController = TextEditingController();
  TextEditingController siginPasswordController = TextEditingController();

  // signup controllers
  TextEditingController nameController = TextEditingController();
  TextEditingController phoneController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  TextEditingController confrimPasswordController = TextEditingController();
  TextEditingController addressController = TextEditingController();

  /// Dispose
  @override
  void dispose() {
    siginEmailController.dispose();
    siginPasswordController.dispose();
    nameController.dispose();
    phoneController.dispose();
    emailController.dispose();
    passwordController.dispose();
    confrimPasswordController.dispose();
    addressController.dispose();
    super.dispose();
  }

  /// Keys
  final signUpFormKey = GlobalKey<FormState>();
  final signInFormKey = GlobalKey<FormState>();

  /// Nodes
  FocusNode nameNode = FocusNode();
  FocusNode phoneNode = FocusNode();
  FocusNode emailNode = FocusNode();
  FocusNode passwordNode = FocusNode();
  FocusNode confirmPasswordNode = FocusNode();
  FocusNode addressNode = FocusNode();

  /// Variables
  final Rx<bool> _isTNCAccepted = false.obs;

  /// Getters
  bool get isTNCAccepted => _isTNCAccepted.value;

  /// Methods

  // on Terms and Conditions Clicked
  void onTNCTapped() => _isTNCAccepted.value = !_isTNCAccepted.value;

  // -- SIGNIN
  Future<void> onSignIn(BuildContext context) async {
    // try {
    //   // Start Loading
    //   FullScreenLoader.openLoadingDialog(
    //       "We are processing your information...", "");

    //   // Check Internet connectivity
    //   final isConnected = await NetworkManager.instance.isConnected();
    //   if (!isConnected) return;

    //   // Form Validation
    //   if (signInFormKey.currentState!.validate()) return;

    //   // Privacy Policy Check
    //   if(_isTNCAccepted.value){
    //     MySnackBar.showWarning(title: "Accecpt ")
    //   }

    //   // Register user in the Firebase Authentication & Save user data in the Firebase

    //   // Save Authentication user data in the Firebase Firestore

    //   // Show Success Message

    //   // Move to Verify Email Screen

    //   if (signInFormKey.currentState!.validate()) {
    //     Get.delete<AuthController>();
    //     Navigator.of(context).pushNamedAndRemoveUntil(
    //       '/bottomBar',
    //       (route) => false,
    //     );
    //   }
    // } catch (e) {
    //   // Show some Generic Error to the user'
    //   MySnackBar.warning(context, e.toString());
    // } finally {
    //   // Remove Loader
    //   FullScreenLoader.stopLoading();
    // }
  }

  // SIGNUP
  Future<void> onSignUp(BuildContext context) async {
    try {
      // Start Loading
      FullScreenLoader.openLoadingDialog(
          "We are processing your information...", "");

      // Check Internet connectivity
      final isConnected = await NetworkManager.instance.isConnected();
      if (!isConnected) {
        // Remove Loader
        FullScreenLoader.stopLoading();
        return;
      }

      // Form Validation
      if (!signUpFormKey.currentState!.validate()) {
        // Remove Loader
        FullScreenLoader.stopLoading();
        return;
      }

      // Privacy Policy Check
      if (!_isTNCAccepted.value) {
        MySnackBar.showWarning(
          title: "Accept Privacy Policy",
          message:
              "In order to create account, you must have to read and accept the Privacy Policy & Terms of Use.",
        );
        return;
      }

      // Register user in the Firebase Authentication & Save user data in the Firebase
      final userCredential =
          await AuthRepository.instance.registerWithEmailAndPassword(
        emailController.text.trim(),
        passwordController.text.trim(),
      );

      // Save Authenticated user data in the Firebase Firestore
      final newUser = UserModel(
        id: userCredential.user!.uid,
        userName: nameController.text.trim(),
        email: emailController.text.trim(),
        phone: phoneController.text.trim(),
        password: passwordController.text.trim(),
        profilePicture: '',
      );

      final userRepository = Get.put(UserRepository());
      await userRepository.saveUserRecord(newUser);

      // Remove Loader
      FullScreenLoader.stopLoading();

      // Show Success Message
      MySnackBar.showSuccess(
        title: 'Congratulations',
        message: 'Your account has been created! Verify email to continue.',
      );

      // Move to Verify Email Screen
      Get.to(() => VerifyEmailScreen(
            email: emailController.text.trim(),
          ));
    } catch (e) {
      // Show some Generic Error to the user'
      MySnackBar.showWarning(title: e.toString());
    } finally {
      // Remove Loader
      FullScreenLoader.stopLoading();
    }
    // //   if (signUpFormKey.currentState!.validate()) {
    // if (_isTNCAccepted.value) {
    //   Get.delete<AuthController>();
    //   Navigator.of(context).pushNamedAndRemoveUntil(
    //     '/bottomBar',
    //     (route) => false,
    //   );
    // } else {
    //   MySnackBar.show(context, "Please accept terms and conditions to proceed");
    // }
  }
}
