import 'dart:developer';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:tree_blazz_01/controllers/network_controller.dart';
import 'package:tree_blazz_01/controllers/user_controller.dart';
import 'package:tree_blazz_01/data/repositories/auth_repository.dart';
import 'package:tree_blazz_01/features/authentication/view/screen/verify_email_screen.dart';
import 'package:tree_blazz_01/features/static/navigation%20menu/view/navigation_menu.dart';
import 'package:tree_blazz_01/utils/comman/app_snackbar.dart';
import 'package:tree_blazz_01/utils/constant/app_images.dart';
import 'package:tree_blazz_01/utils/constant/app_text.dart';

import '../../../data/datasources/local/storage_utility.dart';
import '../../../data/models/cart_model.dart';
import '../../../data/models/user_model.dart';
import '../../../data/repositories/user_repository.dart';
import '../../../utils/constant/enum.dart';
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
  final userController = Get.put(UserController());
  final userRepository = Get.put(UserRepository());

  // @override
  // void onInit() {
  //   emailController.text = localStorage.read("REMEMBER_ME_EMAIL");
  //   passwordController.text = localStorage.read("REMEMBER_ME_PASSWORD");
  //   super.onInit();
  // }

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
        MySnackBar.customToast(message: AppText.noInternetMessage);
        FullScreenLoader.stopLoading();
        return;
      }

      // Form Validation
      if (!signInFormKey.currentState!.validate()) {
        FullScreenLoader.stopLoading();
        return;
      }

      // Save Data if Remember Me is selected
      if (rememberMe.value) {
        localStorage.write("REMEMBER_ME_EMAIL", emailController.text.trim());
        localStorage.write("REMEMBER_ME_PASSWORD", passwordController.text.trim());
      }

      // Signin user using Email & Password Authentication
      final userCredential = await AuthRepository.instance.signinWithEmailAndPassword(
        emailController.text.trim(),
        passwordController.text.trim(),
      );

      // Print out the user credentials for debugging
      print("UserCredential: $userCredential and ${userCredential.user?.email} and ${userCredential.user?.uid}");

      // Fetch user data from Firestore (check if user exists)
      final user = await userRepository.fetchUserDetails();

      // If the user does not exist or the user document is empty, show error
      if (user.id.isEmpty) {

        await GoogleSignIn().signOut();
        // Remove the user data from the local storage
      //  await AppLocalStorage.reset();
        await FirebaseAuth.instance.signOut();
        print("User not found");

        MySnackBar.showError(title: 'User not found.', message: 'Please create an account.');
        FullScreenLoader.stopLoading();
        return;
      }

      // Print out user data
      print("User: $user and ${user.email} and ${user.role}");

      // Role-based validation: Check user's role
      if (user.role == Role.user) {
          AuthRepository.instance.screenRedirect();
          MySnackBar.showSuccess(
            title: 'Logged in successfully',
            message: 'Welcome ${user.userName}',
          );
      }  else {

        GoogleSignIn().signOut();
        // Remove the user data from the local storage
        // await AppLocalStorage.reset();
        await FirebaseAuth.instance.signOut();

        MySnackBar.showError(title: 'User not found.', message: 'Please create an account.');    }

      // Remove loader and clear the input fields
      FullScreenLoader.stopLoading();
      emailController.clear();
      passwordController.clear();

      // Show success message


    } on FirebaseAuthException catch (e, stackTrace) {
      FullScreenLoader.stopLoading();
      if (e.code == 'user-not-found') {
        MySnackBar.showError(title: 'No user found for that email.');
      } else if (e.code == 'wrong-password') {
        MySnackBar.showError(title: 'Wrong password provided.');
      } else {
        print('Stack trace: $stackTrace and error: $e');
        MySnackBar.showError(title: e.message ?? 'Something went wrong.');
      }
    } catch (e,stackTrace) {
      print('Stack trace: $stackTrace and error: $e');
      FullScreenLoader.stopLoading();
      MySnackBar.showError(title: e.toString());
    }
  }


  // -- Email and Password Signin
  // Future<void> emailAndPasswordSignIn() async {
  //   try {
  //     // Start Loading
  //     FullScreenLoader.openLoadingDialog(
  //       "Logging you in...",
  //       AppImages.loadingAnimation,
  //     );
  //
  //     // Check Internet connectivity
  //     final isConnected = await NetworkManager.instance.isConnected();
  //     if (!isConnected) {
  //       MySnackBar.customToast(
  //         message: AppText.noInternetMessage,
  //       );
  //       // Remove Loader
  //       FullScreenLoader.stopLoading();
  //       return;
  //     }
  //
  //     // Form Validation
  //     if (!signInFormKey.currentState!.validate()) {
  //       // Remove Loader
  //       FullScreenLoader.stopLoading();
  //       return;
  //     }
  //
  //     // Save Data if Remember Me is selected
  //     if (rememberMe.value) {
  //       localStorage.write("REMEMBER_ME_EMAIL", emailController.text.trim());
  //       localStorage.write(
  //           "REMEMBER_ME_PASSWORD", passwordController.text.trim());
  //     }
  //     print("Signin");
  //     // Signin user using Email & Password Authenticaton
  //     await AuthRepository.instance.signinWithEmailAndPassword(
  //       emailController.text.trim(),
  //       passwordController.text.trim(),
  //     );
  //
  //     // Remove Loader
  //     final authUser = AuthRepository.instance.authUser;
  //     if (authUser == null) {
  //       FullScreenLoader.stopLoading();
  //       MySnackBar.showError(title: 'Authentication failed.');
  //       return;
  //     }
  //
  //     // Fetch user data from Firestore
  //     final user = await userRepository.fetchUserDetails();
  //
  //     if (user == null) {
  //       FullScreenLoader.stopLoading();
  //       MySnackBar.showError(title: 'User record not found.');
  //       return;
  //     }
  //
  //     FullScreenLoader.stopLoading();
  //     emailController.clear();
  //     passwordController.clear();
  //
  //     print(
  //         'Role:  user: ${user.role} and ${Role.user} email is ${user.email}');
  //
  //     // Navigate based on role
  //     // if (role == Role.user) {
  //     //   AuthRepository.instance.screenRedirect();
  //     //
  //     //     MySnackBar.showSuccess(
  //     //       title: 'Congratulations',
  //     //       message: 'You have successfully logged in.',
  //     //     );// Normal user
  //     // } else  {
  //     //   MySnackBar.showError(title: 'User not found.');
  //     // }
  //
  //     // Optionally: show success toast
  //   } on FirebaseAuthException catch (e, stackTrace) {
  //     FullScreenLoader.stopLoading();
  //     if (e.code == 'user-not-found') {
  //       MySnackBar.showError(title: 'No user found for that email.');
  //     } else if (e.code == 'wrong-password') {
  //       MySnackBar.showError(title: 'Wrong password provided.');
  //     } else {
  //       print('Stack trace: $stackTrace and error: $e');
  //       MySnackBar.showError(title: e.message ?? 'Something went wrong.');
  //     }
  //   } catch (e) {
  //     // Remove Loader
  //     FullScreenLoader.stopLoading();
  //     // Show some Generic Error to the user
  //     MySnackBar.showError(title: e.toString());
  //   }
  // }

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
      if (userCredential != null) {
       print('User Credential: $userCredential and ${userCredential.user?.email} and ${userCredential.user?.uid}');
        // Fetch user data from Firestore (check if user exists)
        final user = await userRepository.fetchUserDetails();

        // If the user does not exist or the user document is empty, show error
        if (user.id.isEmpty) {
          await GoogleSignIn().signOut();
          // Remove the user data from the local storage
          await AppLocalStorage.reset();
          await FirebaseAuth.instance.signOut();
          print("User not found");

          MySnackBar.showError(title: 'User not found.', message: 'Please create an account.');
          FullScreenLoader.stopLoading();
          return;
        }

        // Print out user data
        print("User: $user and ${user.email} and ${user.role}");

        // Role-based validation: Check user's role
        if (user.role == Role.user) {
            AuthRepository.instance.screenRedirect();
            MySnackBar.showSuccess(
              title: 'Logged in successfully',
              message: 'Welcome ${user.userName}',
            );
        }  else {
          await AuthRepository.instance.logout();
          MySnackBar.showError(
            title: 'Role mismatch',
            message: 'Please create an account with the correct role.',
          );      }



        FullScreenLoader.stopLoading();
        return;
      }else{
        final newUser = UserModel(
          id: userCredential!.user!.uid,
          userName: userCredential.user!.displayName ?? '',
          email: emailController.text.trim(),
          phone: userCredential.user!.phoneNumber ?? '',
          profilePicture: userCredential.user!.photoURL ?? '',
          address: [],
          userDocuments: [],
          cart: CartModel.empty(),
          ordersId: [],
          isEmailVerified: true,
          isPhoneVerified: false,
          isBlocked: false,
          role: Role.user,
          createdAt: DateTime.now(),
          updatedAt: DateTime.now(),
        );

        // Log User Model


        // Save Authenticated user data in the Firebase Firestore
        await userRepository.saveUserRecord(newUser);

        // Remove Loader
        FullScreenLoader.stopLoading();
        // Show Success Message
        MySnackBar.showSuccess(
          title: 'Congratulations',
          message: 'Your account has been created! Verify email to continue.',
        );
        FullScreenLoader.stopLoading();

        // Redirect
        AuthRepository.instance.screenRedirect();


      }
      // Store User Record
      // await userController.saveUserRecord(userCredential);

      // Fetch User Data
      // await userController.fetchUserData();

      // Remove Loader

    } catch (e, stackTrace) {
      // Remove Loader
      FullScreenLoader.stopLoading();
      print("Error from googleSignIn: $e and $stackTrace");

      // Show some Generic Error to the user'
      MySnackBar.showError(title: e.toString());
    }
  }
}
