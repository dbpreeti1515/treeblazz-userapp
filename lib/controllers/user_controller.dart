import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tree_blazz_01/controllers/file_picker_controller.dart';
import 'package:tree_blazz_01/controllers/network_controller.dart';
import 'package:tree_blazz_01/data/models/cart_model.dart';
import 'package:tree_blazz_01/data/models/user_model.dart';
import 'package:tree_blazz_01/data/repositories/auth_repository.dart';
import 'package:tree_blazz_01/data/repositories/user_repository.dart';
import 'package:tree_blazz_01/features/authentication/view/screen/signin_screen.dart';
import 'package:tree_blazz_01/features/personalization/user%20profile/view/widgets/re_authenticate_user_login_form.dart';
import 'package:tree_blazz_01/utils/comman/app_snackbar.dart';
import 'package:tree_blazz_01/utils/comman/my_text.dart';
import 'package:tree_blazz_01/utils/constant/app_colors.dart';
import 'package:tree_blazz_01/utils/constant/app_images.dart';
import 'package:tree_blazz_01/utils/constant/app_text.dart';
import 'package:tree_blazz_01/utils/extensions/extensions.dart';
import 'package:tree_blazz_01/utils/popups/full_screen_loader.dart';

class UserController extends GetxController {
  static UserController get instance => Get.find();

  final userRepository = Get.put(UserRepository());
  final filePicker = Get.put(FilePickerController());

  // -- Variables
  final Rx<UserModel> user = UserModel.empty().obs;
  final RxBool userLoading = false.obs;
  Rx updateProfilePictureLoading = false.obs;
  final verifyEmail = TextEditingController();
  final verifyPassword = TextEditingController();
  GlobalKey<FormState> reAuthFormKey = GlobalKey<FormState>();

  /// Fetch User Data
  Future<void> fetchUserData() async {
    try {
      userLoading.value = true;

      final isConnected = await NetworkManager.instance.isConnected();
      if (!isConnected) {
        MySnackBar.customToast(message: AppText.noInternetMessage);
        return;
      }

      final user = await userRepository.fetchUserDetails();
      user.toString().log("User Data : User Controller");
      this.user(user);
      this.user.refresh();
    } catch (e) {
      user(UserModel.empty());
      MySnackBar.showError(title: e.toString());
    } finally {
      userLoading.value = false;
    }
  }

  // Save user Record from any Registration provider
  Future<void> saveUserRecord(UserCredential? userCredential) async {
    try {
      if (userCredential != null) {
        // Map Data
        final user = UserModel(
          id: userCredential.user!.uid,
          userName: userCredential.user!.displayName ?? "",
          email: userCredential.user!.email ?? "",
          phone: userCredential.user!.phoneNumber ?? "",
          profilePicture: userCredential.user!.photoURL ?? "",
          address: [],
          userDocuments: [],
          cart: CartModel.empty(),
          createdAt: DateTime.now(),
          updatedAt: DateTime.now(),
        );

        // Store user data
        await userRepository.saveUserRecord(user);
      }
    } catch (e) {
      MySnackBar.showWarning(
        title: "Data not saved",
        message:
            "Something went wrong while saving your information. You can re-save your data in your Profile.",
      );
    }
  }

  // Delete Account Warning
  void deleteAccountWarningPopup() {
    // Show popup with delete account message and two buttons (cancel and delete)
    Get.defaultDialog(
      backgroundColor: AppColor.lightBlue,
      contentPadding: const EdgeInsets.all(16),
      titlePadding: const EdgeInsets.only(top: 12),
      title: "Delete Account",
      titleStyle: const TextStyle(color: AppColor.black, fontSize: 16),
      content: const MyTextPoppines(
        text:
            "Are you sure you want to delete your account permanantly? This action is not reversible and all of your data will be removed permanantly.",
        fontSize: 12,
        maxLines: 5,
        height: 1.6,
        textAlign: TextAlign.center,
      ),
      confirm: ElevatedButton(
        onPressed: () => deleteAccount(),
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColor.redColor,
        ),
        child: const MyTextPoppines(
          text: "Delete",
          color: AppColor.white,
        ),
      ),
      cancel: OutlinedButton(
        onPressed: () => Navigator.of(Get.overlayContext!).pop(),
        child: const MyTextPoppines(
          text: "Cancel",
          color: AppColor.black,
        ),
      ),
    );
  }

  // Delete User Account
  Future<void> deleteAccount() async {
    try {
      // Start Loading
      FullScreenLoader.openLoadingDialog(
        "Processing...",
        AppImages.loadingAnimation,
      );

      // Check Internet connectivity
      final isConnected = await NetworkManager.instance.isConnected();
      if (!isConnected) {
        MySnackBar.customToast(
          message: AppText.noInternetMessage,
        );
        FullScreenLoader.stopLoading(); // Remove Loader
        return;
      }

      // First re-authenticate user
      final auth = AuthRepository.instance;
      final provider =
          auth.authUser!.providerData.map((e) => e.providerId).first;
      if (provider.isNotEmpty) {
        // No Verify Auth Email
        if (provider == 'google.com') {
          await auth.signInWIthGoogle();
          await auth.deleteAccount();
          FullScreenLoader.stopLoading(); // Remove Loader
          Get.offAll(() => const SignInScreen());
        } else if (provider == "password") {
          FullScreenLoader.stopLoading(); // Remove Loader
          Get.offAll(() => const ReAuthLoginForm());
        }
      }
    } catch (e) {
      FullScreenLoader.stopLoading(); // Remove Loader
      MySnackBar.showWarning(title: e.toString());
    }
  }

  // Re-Authenticate User before deleting account
  Future<void> reAuthenticateUser() async {
    try {
      // Start Loading
      FullScreenLoader.openLoadingDialog(
        "Processing...",
        AppImages.loadingAnimation,
      );

      // Check Internet connectivity
      final isConnected = await NetworkManager.instance.isConnected();
      if (!isConnected) {
        MySnackBar.customToast(
          message: AppText.noInternetMessage,
        );
        FullScreenLoader.stopLoading(); // Remove Loader
        return;
      }

      // Form Validation
      if (!reAuthFormKey.currentState!.validate()) {
        FullScreenLoader.stopLoading(); // Remove Loader
        return;
      }

      // Re-Authenticate User
      await AuthRepository.instance.reAuthenticate(
        verifyEmail.text.trim(),
        verifyPassword.text.trim(),
      );

      final user = UserController.instance.user.value;

      // Remove User Profile Image and Documents form Firebase Storage
      // -- Profile Image
      await userRepository.deleteImage(user.profilePicture);
      // -- Document
      for (final image in user.userDocuments) {
        await userRepository.deleteImage(image.downloadUrl);
      }

      // Delete Account
      await AuthRepository.instance.deleteAccount();

      FullScreenLoader.stopLoading(); // Remove Loader

      MySnackBar.showSuccess(
        title: "User Deleted Successfully",
        message: "Your account has been deleted successfully.",
      );
      Get.offAll(() => const SignInScreen());
    } catch (e) {
      FullScreenLoader.stopLoading(); // Remove Loader
      MySnackBar.showWarning(title: e.toString());
    }
  }

  // Upload Profile Image
  Future<void> uploadProfileImage() async {
    try {
      // Start Loading
      updateProfilePictureLoading.value = true;
      // Check Internet connectivity
      final isConnected = await NetworkManager.instance.isConnected();
      if (!isConnected) {
        // Stop Loading
        updateProfilePictureLoading.value = false;
        MySnackBar.customToast(
          message: AppText.noInternetMessage,
        );
        return;
      }

      await filePicker.pickSingleImage();

      // If no images was picked
      if (filePicker.image == null) {
        updateProfilePictureLoading.value = false; // Remove Loader
        MySnackBar.showError(
          title: "Failed to Upload Image",
          message: 'Please select an image to upload.',
        );
        return;
      }

      // Upload Image And Get Url
      final imageUrl = await userRepository.uploadImage(
        "Users/Images/Profile/",
        filePicker.image!,
      );

      // Update User Image Record
      Map<String, dynamic> data = {"profilePicture": imageUrl};
      await userRepository.updateSingleField(data);
      user.value.profilePicture = imageUrl;
      user.refresh();

      // Show Success Message
      MySnackBar.showSuccess(
        title: "Congratulations",
        message: "Profile picture has been updated successfully.",
      );

      // Clear All Images
      filePicker.clearAll();
    } catch (e) {
      // Show some Generic Error to the user'
      MySnackBar.showError(title: e.toString());
    } finally {
      updateProfilePictureLoading.value = false;
    }
  }
}


