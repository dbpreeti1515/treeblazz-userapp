import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_connect/http/src/utils/utils.dart';
import 'package:image_picker/image_picker.dart';
import 'package:tree_blazz_01/controllers/file_picker_controller.dart';
import 'package:tree_blazz_01/controllers/network_controller.dart';
import 'package:tree_blazz_01/data/models/address_model.dart';
import 'package:tree_blazz_01/data/models/cart_model.dart';
import 'package:tree_blazz_01/data/models/document_verification_model.dart';
import 'package:tree_blazz_01/data/models/user_model.dart';
import 'package:tree_blazz_01/data/repositories/auth_repository.dart';
import 'package:tree_blazz_01/data/repositories/user_repository.dart';
import 'package:tree_blazz_01/features/personalization/address/controller/address_controller.dart';
import 'package:tree_blazz_01/features/authentication/view/screen/verify_email_screen.dart';
import 'package:tree_blazz_01/utils/comman/app_snackbar.dart';
import 'package:tree_blazz_01/utils/constant/app_images.dart';
import 'package:tree_blazz_01/utils/constant/app_text.dart';
import 'package:tree_blazz_01/utils/constant/enum.dart';
import 'package:tree_blazz_01/utils/extensions/extensions.dart';
import 'package:tree_blazz_01/utils/popups/full_screen_loader.dart';
import 'package:tree_blazz_01/utils/utils.dart';
import 'package:uuid/uuid.dart';

class SignupController extends GetxController {
  static SignupController get instance => Get.find();

  final userRepository = Get.put(UserRepository());
  final filepickerController = Get.put(FilePickerController());
  final addressController = Get.put(AddressController());

  /// Variables
  final Rx<bool> _isTNCAccepted = false.obs;
  TextEditingController nameController = TextEditingController();
  TextEditingController phoneController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  TextEditingController confrimPasswordController = TextEditingController();
  final signUpFormKey = GlobalKey<FormState>();
  FocusNode nameNode = FocusNode();
  FocusNode phoneNode = FocusNode();
  FocusNode emailNode = FocusNode();
  FocusNode passwordNode = FocusNode();
  FocusNode confirmPasswordNode = FocusNode();
  FocusNode addressNode = FocusNode();

  /// Getters
  bool get isTNCAccepted => _isTNCAccepted.value;

  // on Terms and Conditions Clicked
  void onTNCTapped() => _isTNCAccepted.value = !_isTNCAccepted.value;

  // SIGNUP
  Future<void> onSignUp(BuildContext context) async {
    try {
      // Start Loading
      FullScreenLoader.openLoadingDialog(
        "We are processing your information...",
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
      if (!signUpFormKey.currentState!.validate()) {
        // Remove Loader
        FullScreenLoader.stopLoading();
        return;
      }

      // Document Validation
      if (filepickerController.document == null) {
        MySnackBar.showWarning(
          title: "Store Document Missing",
          message:
              "before making request please add documents for store verification",
        );
        // Remove Loader
        FullScreenLoader.stopLoading();
        return;
      }

      // Check if Address is Selected or not
      if (addressController.selectedAddress.value == "") {
        // Remove Loader
        FullScreenLoader.stopLoading();
        MySnackBar.showWarning(
          title: "Address Missing",
          message: "Please select address from the suggestions",
        );
        return;
      }

      // Privacy Policy Check
      if (!_isTNCAccepted.value) {
        // Remove Loader
        FullScreenLoader.stopLoading();
        MySnackBar.showWarning(
          title: "Accept Privacy Policy",
          message:
              "In order to create account, you must have to read and accept the Privacy Policy & Terms of Use.",
        );
        return;
      }

      // Get Address Cordinates from the Address
      final coordinates = await addressController.getAddressCordinates();

      // Extract City State Country from the Address
      final fullAddress = Utils.extractAddressComponents(
        addressController.selectedAddress.value,
      );

      // Check if the user is already registered in Firestore with a different role
      // Check if the user already exists in Firestore
      final userDoc = await FirebaseFirestore.instance
          .collection('Users')
          .doc(FirebaseAuth.instance.currentUser!.uid)
          .get();
      final userData = userDoc.data();

      if (userData != null &&
          userData['roles'] != null &&
          userData['roles'].contains('user')) {
        MySnackBar.showWarning(
            title: "Already Registered",
            message: "You have already created a user account.");
        FullScreenLoader.stopLoading();
        return;
      }

      // Register the user (Firebase Authentication)

      // Register user in the Firebase Authentication & Save user data in the Firebase
      final userCredential =
          await AuthRepository.instance.registerWithEmailAndPassword(
        emailController.text.trim(),
        passwordController.text.trim(),
      )
          //     .onError(
          //   (error, stackTrace) {
          //     // Remove Loader
          //     FullScreenLoader.stopLoading();
          //     throw stackTrace;
          //   },
          // )
          ;

      // Upload Documents
      String documentUrl = await userRepository.uploadImage(
        "Users/Files/Documents/",
        XFile(filepickerController.document!.path!),
      );

      // Create User Model
      final newUser = UserModel(
        id: userCredential.user!.uid,
        userName: nameController.text.trim(),
        email: emailController.text.trim(),
        phone: phoneController.text.trim(),
        profilePicture: '',
        address: [
          AddressModel(
            addressId: const Uuid().v4(),
            userName: nameController.text.trim(),
            phoneNumber: phoneController.text.trim(),
            address: fullAddress.address,
            city: fullAddress.city,
            state: fullAddress.state,
            country: fullAddress.country,
            latitude: coordinates.latitude,
            longitude: coordinates.longitude,
            addressType: AddressType.home,
            isDefault: true,
          ),
        ],
        userDocuments: [
          DocumentStatus(
            documentId: '01',
            uploadDate: DateTime.now(),
            downloadUrl: documentUrl,
          ),
        ],
        cart: CartModel.empty(),
        ordersId: [],
        isEmailVerified: false,
        isPhoneVerified: false,
        isBlocked: false,
        role: Role.user,
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
      );

      // Log User Model
      newUser.toString().log("User Model -> onSignup");

      // Save Authenticated user data in the Firebase Firestore
      await userRepository.saveUserRecord(newUser).onError(
        (error, stackTrace) {
          // Remove Loader
          FullScreenLoader.stopLoading();
          throw stackTrace;
        },
      );

      // Remove Loader
      FullScreenLoader.stopLoading();

      // Show Success Message
      MySnackBar.showSuccess(
        title: 'Congratulations',
        message: 'Your account has been created! Verify email to continue.',
      );

      filepickerController.clearAll(); // Clear All Images

      AuthRepository.instance.screenRedirect();

      // Move to Verify Email Screen
      // Get.to(() => VerifyEmailScreen(email: emailController.text.trim()));
    } catch (e, stackTrace) {
      // Remove Loader
      FullScreenLoader.stopLoading();
      // Show some Generic Error to the user'
      MySnackBar.showWarning(title: e.toString());
      FullScreenLoader.stopLoading();
      MySnackBar.showWarning(title: e.toString());
      debugPrintStack(label: "SIGNUP ERROR", stackTrace: stackTrace);
      rethrow; // <- Let it go to Crashlytics with full context
    }
    throw Exception();
  }
}
