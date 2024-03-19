import 'package:flutter_native_splash/flutter_native_splash.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:tree_blazz_01/fetaures/dynamic/auth/view/screen/signin_screen.dart';
import 'package:tree_blazz_01/fetaures/static/onboarding/view/screen/on_boarding_screen.dart';

class AuthRepository extends GetxController {
  static AuthRepository get instance => Get.find();

  // variables
  final deviceStorage = GetStorage();

  // Called from main.dart  on app launch
  @override
  void onReady() {
    FlutterNativeSplash.remove();
    screenRedirect();
    super.onReady();
  }

  // Function to share the Relevant Screen
  screenRedirect() async {
    // Local Storage
    deviceStorage.writeIfNull("isFirstTime", true);
    deviceStorage.read("isFirstTime") != true
        ? Get.offAll(() => const SignInScreen())
        : Get.offAll(const OnboardingScreen());
  }

  /*----------------------- Email & Password sign-in -------------------------------*/

  // [Email Authentication] - signIn

  // [Email Authentication] - REGISTER

  // [ReAuthentication] - ReAuthenticate User

  // [Email Verification] - MAIL VERIFICATION

  // [Email Authentication] - FORGET PASSWORD

  /*----------------------- Socail sign-in ------------------------------------------------*/

  // [Google Authentication] - GOOGLE

  // [Facebook Authentication] - FACEBOOK

  /*------------------------ END sign-in ---------------------------------------------------*/

  // [LogoutUser] - valid for any authentication.

  // [Delete User] - Remove user auth & Firebase account.
}
