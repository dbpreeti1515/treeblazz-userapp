import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:uuid/uuid.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tree_blazz_01/controllers/file_picker_controller.dart';
import 'package:tree_blazz_01/controllers/network_controller.dart';
import 'package:tree_blazz_01/data/models/address_model.dart';
import 'package:tree_blazz_01/data/models/cart_model.dart';
import 'package:tree_blazz_01/data/models/document_verification_model.dart';
import 'package:tree_blazz_01/data/models/user_model.dart';
import 'package:tree_blazz_01/data/repositories/auth_repository.dart';
import 'package:tree_blazz_01/data/repositories/user_repository.dart';
import 'package:tree_blazz_01/features/personalization/address/controller/address_controller.dart';
import 'package:tree_blazz_01/utils/comman/app_snackbar.dart';
import 'package:tree_blazz_01/utils/constant/app_images.dart';
import 'package:tree_blazz_01/utils/constant/app_text.dart';
import 'package:tree_blazz_01/utils/constant/enum.dart';
import 'package:tree_blazz_01/utils/extensions/extensions.dart';
import 'package:tree_blazz_01/utils/popups/full_screen_loader.dart';
import 'package:tree_blazz_01/utils/utils.dart';
import 'package:tree_blazz_01/utils/routing/router.dart';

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

  RxBool isSocialSignIn = false.obs;
  String socialUid = '';
  String socialPhotoUrl = '';

  @override
  void onInit() {
    super.onInit();
    final args = Get.arguments;
    if (args != null && args['isSocialSignIn'] == true) {
      isSocialSignIn.value = true;
      socialUid = args['uid'] ?? '';
      emailController.text = args['email'] ?? '';
      nameController.text = args['name'] ?? '';
      phoneController.text = args['phone'] ?? '';
      socialPhotoUrl = args['photoURL'] ?? '';
    }
  }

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
          title: "Document Missing",
          message:
              "before creating account, please upload your document for verification.",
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
          title: "Accept Privacy Policy & Terms of Use",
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

      // Check Restricted Location
      // Remove digits (zip code) and trim to get the state name or code
      final stateCode =
          fullAddress.state.replaceAll(RegExp(r'[0-9]'), '').trim();

      if (stateCode.isEmpty) {
        FullScreenLoader.stopLoading();
        MySnackBar.showWarning(
          title: "Address Error",
          message: "Could not identify state from address.",
        );
        return;
      }

      final stateQuery = await FirebaseFirestore.instance
          .collection('StateTaxRates')
          .where('stateCode', isEqualTo: stateCode)
          .get();

      final stateDoc = await FirebaseFirestore.instance
          .collection('StateTaxRates')
          .doc(stateCode)
          .get();

      if (stateQuery.docs.isEmpty && !stateDoc.exists) {
        FullScreenLoader.stopLoading();
        MySnackBar.showWarning(
          title: "Restricted Location",
          message: "This is Restrict Location",
        );
        return;
      }

      // Check if the user is already registered in Firestore with a different role
      // Check if the user already exists in Firestore
      if (FirebaseAuth.instance.currentUser != null) {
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
      }

      //Register the user (Firebase Authentication)

      String uid;
      if (isSocialSignIn.value) {
        uid = socialUid;
      } else {
        // Register user in the Firebase Authentication & Save user data in the Firebase
        final userCredential =
            await AuthRepository.instance.registerWithEmailAndPassword(
          emailController.text.trim(),
          passwordController.text.trim(),
        );
        uid = userCredential.user!.uid;
      }

      // Upload Documents
      // String documentUrl = await userRepository.uploadImage(
      //   "Users/Files/Documents/",
      //   XFile(filepickerController.document!.path!),
      // );

      // Create User Model
      final newUser = UserModel(
        id: uid,
        userName: nameController.text.trim(),
        email: emailController.text.trim(),
        phone: phoneController.text.trim(),
        profilePicture: isSocialSignIn.value ? socialPhotoUrl : '',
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
            downloadUrl: 'documentUrl',
          ),
        ],
        cart: CartModel.empty(),
        ordersId: [],
        isEmailVerified: isSocialSignIn.value ? true : false,
        isPhoneVerified: false,
        isBlocked: false,
        aeropayUserId: '',
        role: Role.user,
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
      );

      // Log User Model
      newUser.toString().log("User Model -> onSignup");

      // Save Authenticated user data in the Firebase Firestore
      await userRepository.saveUserRecord(newUser);

      // Remove Loader
      FullScreenLoader.stopLoading();
      // Show Success Message
      // MySnackBar.showSuccess(
      //   title: 'Congratulations',
      //   message: 'Your account has been created! Verify email to continue.',
      // );

      filepickerController.clearAll(); // Clear All Images

      // Start Phone Verification
      String phoneNumber = phoneController.text.trim();
      if (!phoneNumber.startsWith('+')) {
        // Assuming +91 as per user snippet if not provided
        phoneNumber = '+91$phoneNumber';
        log("Phone Number: $phoneNumber");
      }

      await FirebaseAuth.instance.verifyPhoneNumber(
        phoneNumber: phoneNumber,
        verificationCompleted: (PhoneAuthCredential credential) async {
          // Auto-verification if supported
        },
        verificationFailed: (FirebaseAuthException e) {
          MySnackBar.showError(
              title: "Verification Failed", message: e.message);
        },
        codeSent: (String vId, int? resendToken) {
          Get.toNamed(AppRoutes.otp, arguments: {
            'phone': phoneNumber, // Pass the formatted phone
            'verificationId': vId,
            'email': emailController.text.trim()
          });
        },
        codeAutoRetrievalTimeout: (String vId) {},
      );

      // AuthRepository.instance.screenRedirect();

      // Move to Verify Email Screen
      // Get.to(() => VerifyEmailScreen(email: emailController.text.trim()));
    } catch (e, stackTrace) {
      // Remove Loader
      FullScreenLoader.stopLoading();
      // Show some Generic Error to the user'

      // MySnackBar.showWarning(title: e.toString());
      debugPrintStack(label: "SIGNUP ERROR", stackTrace: stackTrace);
      rethrow; // <- Let it go to Crashlytics with full context
    }
  }
}
