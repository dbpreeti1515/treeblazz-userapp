import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:tree_blazz_01/controllers/network_controller.dart';
import 'package:tree_blazz_01/controllers/user_controller.dart';
import 'package:tree_blazz_01/data/repositories/auth_repository.dart';
import 'package:tree_blazz_01/utils/comman/app_snackbar.dart';
import 'package:tree_blazz_01/utils/constant/app_images.dart';
import 'package:tree_blazz_01/utils/constant/app_text.dart';
import '../../../data/datasources/local/storage_utility.dart';
import '../../../data/repositories/user_repository.dart';
import '../../../utils/constant/enum.dart';
import '../../../utils/popups/full_screen_loader.dart';
import '../../../utils/routing/router.dart';

class SignInController extends GetxController {
  static SignInController get instance => Get.find();

  /// Variables
  final rememberMe = false.obs;
  final hidePassword = true.obs;
  final localStorage = GetStorage();
  final signInFormKey = GlobalKey<FormState>();
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  final userController = Get.put(UserController());
  final userRepository = Get.put(UserRepository());

  @override
  void onInit() {
    // emailController.text = localStorage.read("REMEMBER_ME_EMAIL");
    // passwordController.text = localStorage.read("REMEMBER_ME_PASSWORD");
    // emailController.text = 'preetivishwakarma154@gmail.com';
    // passwordController.text = 'Preeti@123';
    super.onInit();
  }

  Future<void> emailAndPasswordSignIn() async {
    try {
      print("🚀 emailAndPasswordSignIn() called");

      // Start Loading
      FullScreenLoader.openLoadingDialog(
        "Logging you in...",
        AppImages.loadingAnimation,
      );

      // Check Internet connectivity
      final isConnected = await NetworkManager.instance.isConnected();
      print("🌐 Internet connected: $isConnected");
      if (!isConnected) {
        MySnackBar.customToast(message: AppText.noInternetMessage);
        FullScreenLoader.stopLoading();
        return;
      }

      // Form Validation
      final isFormValid = signInFormKey.currentState!.validate();
      print("🧾 Form valid: $isFormValid");
      if (!isFormValid) {
        FullScreenLoader.stopLoading();
        return;
      }

      // Save Data if Remember Me is selected
      if (rememberMe.value) {
        localStorage.write("REMEMBER_ME_EMAIL", emailController.text.trim());
        localStorage.write(
            "REMEMBER_ME_PASSWORD", passwordController.text.trim());
        print("💾 Remember me credentials saved");
      }

      // Signin user using Email & Password Authentication
      print("🔑 Signing in user with email: ${emailController.text.trim()}");
      final userCredential =
          await AuthRepository.instance.signinWithEmailAndPassword(
        emailController.text.trim(),
        passwordController.text.trim(),
      );

      print(
          "✅ Firebase sign-in success. UserCredential: ${userCredential.user}");
      print(
          "User email: ${userCredential.user?.email}, UID: ${userCredential.user?.uid}");

      // Fetch user data from Firestore (check if user exists)
      print("📥 Fetching Firestore user details...");
      final user = await userRepository.fetchUserDetails();

      // If user does not exist or Firestore document is empty
      if (user.id.isEmpty) {
        print("❌ No Firestore user found for UID: ${userCredential.user?.uid}");
        await GoogleSignIn().signOut();
        await FirebaseAuth.instance.signOut();

        MySnackBar.showError(
          title: 'User not found.',
          message: 'Please create an account.',
        );
        FullScreenLoader.stopLoading();
        return;
      }

      print("👤 Firestore user data: ${user.toJson()}");

      // Role-based validation
      print("🔍 Checking user role: ${user.role}");
      if (user.role == Role.user) {
        AuthRepository.instance.screenRedirect();
        MySnackBar.showSuccess(
          title: 'Logged in successfully',
          message: 'Welcome ${user.userName}',
        );
      } else {
        print("⚠️ Role mismatch: ${user.role}. Logging out.");
        await GoogleSignIn().signOut();
        await FirebaseAuth.instance.signOut();

        MySnackBar.showError(
          title: 'User not found.',
          message: 'Please create an account.',
        );
      }

      // Remove loader and clear input fields
      FullScreenLoader.stopLoading();
      emailController.clear();
      passwordController.clear();
      print("🎉 Login completed successfully");
    } on FirebaseAuthException catch (e, stackTrace) {
      FullScreenLoader.stopLoading();
      print("🔥 FirebaseAuthException: ${e.code}, ${e.message}");
      print("Stack trace: $stackTrace");

      if (e.code == 'user-not-found') {
        MySnackBar.showError(title: 'No user found for that email.');
      } else if (e.code == 'wrong-password') {
        MySnackBar.showError(title: 'Wrong password provided.');
      } else if (e.code == 'invalid-email') {
        MySnackBar.showError(title: 'Invalid email format.');
      } else {
        MySnackBar.showError(title: e.message ?? 'Something went wrong.');
      }
    } catch (e, stackTrace) {
      FullScreenLoader.stopLoading();
      print("💥 Unexpected error: $e");
      print("Stack trace: $stackTrace");
      MySnackBar.showError(title: e.toString());
    }
  }

  //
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
  //       MySnackBar.customToast(message: AppText.noInternetMessage);
  //       FullScreenLoader.stopLoading();
  //       return;
  //     }
  //
  //     // Form Validation
  //     if (!signInFormKey.currentState!.validate()) {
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
  //
  //     // Signin user using Email & Password Authentication
  //     final userCredential =
  //         await AuthRepository.instance.signinWithEmailAndPassword(
  //       emailController.text.trim(),
  //       passwordController.text.trim(),
  //     );
  //
  //     // Print out the user credentials for debugging
  //     print(
  //         "UserCredential: $userCredential and ${userCredential.user?.email} and ${userCredential.user?.uid}");
  //
  //     // Fetch user data from Firestore (check if user exists)
  //     final user = await userRepository.fetchUserDetails();
  //
  //     // If the user does not exist or the user document is empty, show error
  //     if (user.id.isEmpty) {
  //       await GoogleSignIn().signOut();
  //       // Remove the user data from the local storage
  //       //  await AppLocalStorage.reset();
  //       await FirebaseAuth.instance.signOut();
  //       print("User not found");
  //
  //       MySnackBar.showError(
  //           title: 'User not found.', message: 'Please create an account.');
  //       FullScreenLoader.stopLoading();
  //       return;
  //     }
  //
  //     // Print out user data
  //     print("User: $user and ${user.email} and ${user.role}");
  //
  //     // Role-based validation: Check user's role
  //     if (user.role == Role.user) {
  //       AuthRepository.instance.screenRedirect();
  //       MySnackBar.showSuccess(
  //         title: 'Logged in successfully',
  //         message: 'Welcome ${user.userName}',
  //       );
  //     } else {
  //       GoogleSignIn().signOut();
  //       // Remove the user data from the local storage
  //       // await AppLocalStorage.reset();
  //       await FirebaseAuth.instance.signOut();
  //
  //       MySnackBar.showError(
  //           title: 'User not found.', message: 'Please create an account.');
  //     }
  //
  //     // Remove loader and clear the input fields
  //     FullScreenLoader.stopLoading();
  //     emailController.clear();
  //     passwordController.clear();
  //
  //     // Show success message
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
  //   } catch (e, stackTrace) {
  //     print('Stack trace: $stackTrace and error: $e');
  //     FullScreenLoader.stopLoading();
  //     MySnackBar.showError(title: e.toString());
  //   }
  // }

  Future<void> googleSignIn() async {
    Get.put(UserController());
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
        print(
            'User Credential: $userCredential and ${userCredential.user?.email} and ${userCredential.user?.uid}');
        // Fetch user data from Firestore (check if user exists)
        final user = await userRepository.fetchUserDetails();

        // If the user does not exist or the user document is empty, navigate to sign up
        if (user.id.isEmpty) {
          FullScreenLoader.stopLoading();

          await AppLocalStorage.init(userCredential.user!.uid);

          Get.offAllNamed(AppRoutes.signUp, arguments: {
            'isSocialSignIn': true,
            'uid': userCredential.user!.uid,
            'email': userCredential.user!.email ?? '',
            'phone': userCredential.user!.phoneNumber ?? '',
            'name': userCredential.user!.displayName ?? '',
            'photoURL': userCredential.user!.photoURL ?? '',
          });
        } else {
          // Print out user data
          print("User: $user and ${user.email} and ${user.role}");

          // Role-based validation: Check user's role
          if (user.role == Role.user) {
            if (!user.isPhoneVerified) {
              Get.offAllNamed(AppRoutes.phoneAuth, arguments: {
                'email': user.email,
                'phone': user.phone,
              });
            } else {
              AuthRepository.instance.screenRedirect();
              MySnackBar.showSuccess(
                title: 'Logged in successfully',
                message: 'Welcome ${user.userName}',
              );
            }
          } else {
            await GoogleSignIn().signOut();
            FirebaseAuth.instance.signOut();
            MySnackBar.showError(
              title: 'User not found.',
              message: 'Please create an account with the correct role.',
            );
          }

          FullScreenLoader.stopLoading();
          return;
        }
      } else {}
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

  Future<void> facebookSignIn() async {
    Get.put(UserController());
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
        FullScreenLoader.stopLoading();
        return;
      }

      // Facebook Authentication
      final userCredential = await AuthRepository.instance.signInWithFacebook();
      if (userCredential != null) {
        print(
            'Facebook User Credential: $userCredential and ${userCredential.user?.email} and ${userCredential.user?.uid}');

        // Fetch user data from Firestore (check if user exists)
        final user = await userRepository.fetchUserDetails();

        // If the user does not exist or the user document is empty, navigate to sign up
        if (user.id.isEmpty) {
          FullScreenLoader.stopLoading();

          await AppLocalStorage.init(userCredential.user!.uid);

          Get.offAllNamed(AppRoutes.signUp, arguments: {
            'isSocialSignIn': true,
            'uid': userCredential.user!.uid,
            'email': userCredential.user!.email ?? '',
            'phone': userCredential.user!.phoneNumber ?? '',
            'name': userCredential.user!.displayName ?? '',
            'photoURL': userCredential.user!.photoURL ?? '',
          });
        } else {
          print("User: $user and ${user.email} and ${user.role}");

          // Role-based validation Check user's role
          if (user.role == Role.user) {
            if (!user.isPhoneVerified) {
              Get.offAllNamed(AppRoutes.phoneAuth, arguments: {
                'email': user.email,
                'phone': user.phone,
              });
            } else {
              AuthRepository.instance.screenRedirect();
              MySnackBar.showSuccess(
                title: 'Logged in successfully',
                message: 'Welcome ${user.userName}',
              );
            }
          } else {
            await FirebaseAuth.instance.signOut();
            MySnackBar.showError(
              title: 'User not found.',
              message: 'Please create an account with the correct role.',
            );
          }

          FullScreenLoader.stopLoading();
          return;
        }
      } else {
        FullScreenLoader.stopLoading();
      }
    } catch (e, stackTrace) {
      FullScreenLoader.stopLoading();
      print("Error from facebookSignIn: $e and $stackTrace");
      MySnackBar.showError(title: e.toString());
    }
  }
}
