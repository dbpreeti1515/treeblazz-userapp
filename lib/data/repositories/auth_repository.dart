import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_facebook_auth/flutter_facebook_auth.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:tree_blazz_01/controllers/user_controller.dart';
import 'package:tree_blazz_01/controllers/network_controller.dart';
import 'package:tree_blazz_01/data/datasources/local/storage_utility.dart';
import 'package:tree_blazz_01/data/exceptions/firebase_auth_exception.dart';
import 'package:tree_blazz_01/data/exceptions/firebase_exception.dart';
import 'package:tree_blazz_01/data/exceptions/format_exception.dart';
import 'package:tree_blazz_01/data/exceptions/platform_exception_handler.dart';
import 'package:tree_blazz_01/data/repositories/user_repository.dart';
import 'package:tree_blazz_01/features/authentication/view/screen/signin_screen.dart';
import 'package:tree_blazz_01/features/authentication/view/screen/verify_email_screen.dart';
import 'package:tree_blazz_01/features/static/navigation%20menu/view/navigation_menu.dart';
import 'package:tree_blazz_01/features/static/onboarding/view/screen/on_boarding_screen.dart';
import 'package:tree_blazz_01/features/static/splash/screens/splash_intro_screen.dart';
import 'package:tree_blazz_01/utils/comman/app_snackbar.dart';

class AuthRepository extends GetxController {
  static AuthRepository get instance => Get.find();
  final userController = Get.put(UserController());

  // -- Variables
  final deviceStorage = GetStorage();
  final _auth = FirebaseAuth.instance;

  User? get authUser => _auth.currentUser;

  // -- Called from main.dart  on app launch
  @override
  void onReady() {
    // Redirect to the appropriate screen
    SplashScreen.startTimer();
    super.onReady();
  }

  // -- Function to share the Relevant Screen
  // screenRedirect() async {
  //   final user = _auth.currentUser;
  //   if (user != null) {
  //     print("User is logged in ${user.email} and ${user.uid}");
  //     // If the user is logged in
  //     if (user.emailVerified) {
  //       userController.fetchUserData();
  //       // Initialize User Specific Data
  //       // await AppLocalStorage.init(user.uid);
  //       // If the user's email is verified, navigate to the Navigation Menu
  //       Get.offAll(() => const NavigationMenu());
  //     } else {
  //       // userController.fetchUserData();
  //       // await AppLocalStorage.init(user.uid);
  //       // If the user's email is not verified, navigate to the VerifyEmailScreen
  //       Get.offAll(() => VerifyEmailScreen(email: _auth.currentUser?.email));
  //     }
  //   } else {
  //     // Local Storage
  //     deviceStorage.writeIfNull("isFirstTime", true);
  //     // Check if it's the first time launching the app
  //     deviceStorage.read("isFirstTime") != true
  //         ? Get.offAll(() => const SignInScreen())
  //         : Get.offAll(() => const OnboardingScreen());
  //   }
  // }

  //? ----------------------- Email & Password sign-in -------------------------------*/

  // [EmailAuthentication] - SignIn
  screenRedirect() async {
    final user = _auth.currentUser;

    if (user != null) {
      print("User is logged in ${user.email} and ${user.uid}");

      // If the user is logged in
      if (user.emailVerified) {
        userController.fetchUserData();

        // ✅ Initialize storage for this user
        await AppLocalStorage.init(user.uid);

        Get.offAll(() => const NavigationMenu());
      } else {
        // ✅ Still init storage with UID (unverified user)
        await AppLocalStorage.init(user.uid);

        Get.offAll(() => VerifyEmailScreen(email: _auth.currentUser?.email));
      }
    } else {
      // First-time user
      deviceStorage.writeIfNull("isFirstTime", true);

      // ✅ Initialize with guest bucket
      await AppLocalStorage.init("guest");

      deviceStorage.read("isFirstTime") != true
          ? Get.offAll(() => const SignInScreen())
          : Get.offAll(() => const OnboardingScreen());
    }
  }

  Future<UserCredential> signinWithEmailAndPassword(
    String email,
    String password,
  ) async {
    try {
      // Guard against no connectivity to avoid FirebaseAuth network-request-failed
      final bool isConnected = await NetworkManager.instance.isConnected();
      if (!isConnected) {
        throw FirebaseAuthException(
          code: 'network-request-failed',
          message:
              'No internet connection. Please check your network and try again.',
        );
      }
      print('app is logging');
      final credential = await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      print('✅ FirebaseAuth login successful: ${credential.user?.uid}');
      return credential;
    } on FirebaseAuthException catch (e) {
      print("🔥 FirebaseAuthException: ${e.code} - ${e.message}");
      // rethrow the actual FirebaseAuthException so the caller can handle it properly
      rethrow;
    } on FirebaseException catch (e) {
      print("🔥 FirebaseException: ${e.code} - ${e.message}");
      rethrow;
    } on FormatException catch (_) {
      print("⚠️ FormatException occurred");
      throw const FormatExceptionHandler();
    } on PlatformException catch (e) {
      print("⚠️ PlatformException: ${e.code} - ${e.message}");
      rethrow;
    } catch (e) {
      print("💥 Unknown error in signinWithEmailAndPassword: $e");
      throw Exception('An unknown error occurred: $e');
    }
  }

  // [EmailAuthentication] - REGISTER
  // Future<UserCredential> registerWithEmailAndPassword(
  //     String email, String password) async {
  //   try {
  //     return await _auth.createUserWithEmailAndPassword(
  //       email: email,
  //       password: password,
  //     );
  //   } on FirebaseAuthException catch (e) {
  //     throw AppFirebaseAuthException(e.code).message;
  //   } on FirebaseException catch (e) {
  //     throw AppFirebaseException(e.code).message;
  //   } on FormatException catch (_) {
  //     throw const FormatExceptionHandler();
  //   } on PlatformException catch (e) {
  //     throw PlatformExceptionHandler(e.code).message;
  //   } catch (e) {
  //     throw 'An unknown error occurred: $e';
  //   }
  // }
  Future<UserCredential> registerWithEmailAndPassword(
      String email, String password) async {
    try {
      return await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
    } on FirebaseAuthException catch (e) {
      MySnackBar.showError(title: e.message);

      throw AppFirebaseAuthException(e.code);
    } on FirebaseException catch (e) {
      MySnackBar.showError(title: e.message!);
      throw AppFirebaseException(e.code);
    } on FormatExceptionHandler catch (e) {
      MySnackBar.showError(title: e.message);
      throw const FormatExceptionHandler();
    } on PlatformException catch (e) {
      MySnackBar.showError(title: e.message!);
      throw PlatformExceptionHandler(e.code);
    } catch (e) {
      throw Exception('An unknown error occurred: $e');
    }
  }

  // [ReAuthentication] - ReAuthenticate User
  Future<void> reAuthenticate(String email, String password) async {
    try {
      // Create a credential
      AuthCredential credential = EmailAuthProvider.credential(
        email: email,
        password: password,
      );
      // Reauthenticate
      await _auth.currentUser?.reauthenticateWithCredential(credential);
    } on FirebaseAuthException catch (e) {
      throw AppFirebaseAuthException(e.code).message;
    } on FirebaseException catch (e) {
      throw AppFirebaseException(e.code).message;
    } on FormatException catch (_) {
      throw const FormatExceptionHandler();
    } on PlatformException catch (e) {
      throw PlatformExceptionHandler(e.code).message;
    } catch (e) {
      throw 'An unknown error occurred: $e';
    }
  }

  // [Email Verification] - MAIL VERIFICATION
  Future<void> sendEmailVerification() async {
    try {
      await _auth.currentUser?.sendEmailVerification();
    } on FirebaseAuthException catch (e) {
      throw AppFirebaseAuthException(e.code).message;
    } on FirebaseException catch (e) {
      throw AppFirebaseException(e.code).message;
    } on FormatException catch (_) {
      throw const FormatExceptionHandler();
    } on PlatformException catch (e) {
      throw PlatformExceptionHandler(e.code).message;
    } catch (e) {
      throw 'An unknown error occurred: $e';
    }
  }

  // [Email Authentication] - FORGET PASSWORD
  Future<void> sendPasswordResetEmail(String email) async {
    try {
      await _auth.sendPasswordResetEmail(
        email: email,
      );
    } on FirebaseAuthException catch (e) {
      throw AppFirebaseAuthException(e.code).message;
    } on FirebaseException catch (e, stackTrace) {
      print("FirebaseException: $e and $stackTrace");
      throw AppFirebaseException(e.code).message;
    } on FormatException catch (_) {
      throw const FormatExceptionHandler();
    } on PlatformException catch (e) {
      throw PlatformExceptionHandler(e.code).message;
    } catch (e) {
      throw 'An unknown error occurred: $e';
    }
  }

  //? ----------------------- Socail sign-in ------------------------------------------------*/

  // [Google Authentication] - GOOGLE
  Future<UserCredential?> signInWIthGoogle() async {
    try {
      // Trigger the authentication flow
      final GoogleSignInAccount? userAccount = await GoogleSignIn().signIn();

      // Obtain the auth details form the request
      final GoogleSignInAuthentication? googleAccount =
          await userAccount?.authentication;

      if (userAccount?.email != null) {
        final methods = await FirebaseAuth.instance
            .fetchSignInMethodsForEmail(userAccount!.email);

        if (methods.isNotEmpty && !methods.contains('google.com')) {
          await GoogleSignIn().signOut();
          throw AppFirebaseAuthException(
              'account-exists-with-different-credential');
        }
      }

      // Create a new credential
      final credentials = GoogleAuthProvider.credential(
        accessToken: googleAccount?.accessToken,
        idToken: googleAccount?.idToken,
      );

      // Once signed in return the UserCredential
      return await _auth.signInWithCredential(credentials);
    } on FirebaseAuthException catch (e, stackTrace) {
      print("FirebaseAuthException: $e and $stackTrace");
      throw AppFirebaseAuthException(e.code).message;
    } on FirebaseException catch (e, stackTrace) {
      print("FirebaseException: $e and $stackTrace");
      throw AppFirebaseException(e.code).message;
    } on FormatException catch (_, stackTrace) {
      print("FormatException: $stackTrace");
      throw const FormatExceptionHandler();
    } on PlatformException catch (e, stackTrace) {
      print("PlatformException: $e and $stackTrace");
      throw PlatformExceptionHandler(e.code).message;
    } catch (e) {
      throw 'An unknown error occurred: $e';
    }
  }

  // [Facebook Authentication] - FACEBOOK
  Future<UserCredential?> signInWithFacebook() async {
    try {
      // Trigger the Facebook Login flow
      final LoginResult result = await FacebookAuth.instance.login(
        permissions: ['email', 'public_profile'],
      );

      if (result.status == LoginStatus.success) {
        // Fetch user profile to get the email
        final userData = await FacebookAuth.instance.getUserData();
        final email = userData['email'] as String?;

        if (email != null) {
          final methods =
              await FirebaseAuth.instance.fetchSignInMethodsForEmail(email);

          if (methods.isNotEmpty && !methods.contains('facebook.com')) {
            await FacebookAuth.instance.logOut();
            throw AppFirebaseAuthException(
                'account-exists-with-different-credential');
          }
        }

        // Create a credential from the access token
        final OAuthCredential credential = FacebookAuthProvider.credential(
          result.accessToken!.tokenString,
        );

        // Sign in to Firebase with the Facebook credential
        return await _auth.signInWithCredential(credential);
      } else if (result.status == LoginStatus.cancelled) {
        throw 'Facebook login was cancelled by the user.';
      } else {
        throw 'Error logging in with Facebook: ${result.message}';
      }
    } on FirebaseAuthException catch (e, stackTrace) {
      print("FirebaseAuthException: $e and $stackTrace");
      throw AppFirebaseAuthException(e.code).message;
    } on FirebaseException catch (e, stackTrace) {
      print("FirebaseException: $e and $stackTrace");
      throw AppFirebaseException(e.code).message;
    } on PlatformException catch (e, stackTrace) {
      print("PlatformException: $e and $stackTrace");
      throw PlatformExceptionHandler(e.code).message;
    } catch (e) {
      throw 'An unknown error occurred during Facebook sign in: $e';
    }
  }

  // [LogoutUser] - valid for any authentication.
  Future<void> logout() async {
    try {
      await GoogleSignIn().signOut();
      // Remove the user data from the local storage
      await AppLocalStorage.reset();
      // Re-initialize guest storage so controllers don't crash on auth screens
      await AppLocalStorage.init("guest");
      await FirebaseAuth.instance.signOut();
      Get.offAll(() => const SignInScreen());
    } on FirebaseAuthException catch (e) {
      throw AppFirebaseAuthException(e.code).message;
    } on FirebaseException catch (e) {
      throw AppFirebaseException(e.code).message;
    } on FormatException catch (_) {
      throw const FormatExceptionHandler();
    } on PlatformException catch (e) {
      throw PlatformExceptionHandler(e.code).message;
    } catch (e) {
      throw 'An unknown error occurred: $e';
    }
  }

  Future<void> logoutFromVirfyScreen() async {
    try {
      await GoogleSignIn().signOut();
      await FirebaseAuth.instance.signOut();
      Get.offAll(() => const SignInScreen());
    } on FirebaseAuthException catch (e) {
      throw AppFirebaseAuthException(e.code).message;
    } on FirebaseException catch (e) {
      throw AppFirebaseException(e.code).message;
    } on FormatException catch (_) {
      throw const FormatExceptionHandler();
    } on PlatformException catch (e) {
      throw PlatformExceptionHandler(e.code).message;
    } catch (e) {
      throw 'An unknown error occurred: $e';
    }
  }

  // [Delete User] - Remove user auth & Firebase account.
  Future<void> deleteAccount() async {
    try {
      await UserRepository.instance.removeUserRecord(_auth.currentUser!.uid);
      await _auth.currentUser?.delete();
      Get.offAll(() => const SignInScreen());
    } on FirebaseAuthException catch (e) {
      throw AppFirebaseAuthException(e.code).message;
    } on FirebaseException catch (e) {
      throw AppFirebaseException(e.code).message;
    } on FormatException catch (_) {
      throw const FormatExceptionHandler();
    } on PlatformException catch (e) {
      throw PlatformExceptionHandler(e.code).message;
    } catch (e) {
      throw 'An unknown error occurred: $e';
    }
  }

  // [Change Password] - Change user password
  Future<void> changePassword(String oldPassword, newPassword) async {
    try {
      // Create a credential
      AuthCredential credential = EmailAuthProvider.credential(
        email: _auth.currentUser!.email!,
        password: oldPassword,
      );
      // Verifing User and If Verified Updating Password
      await _auth.currentUser?.reauthenticateWithCredential(credential).then(
            (value) =>
                _auth.currentUser?.updatePassword(newPassword).then((value) {
              // Redirecting
              Get.back();
            }),
          );
    } on FirebaseAuthException catch (e) {
      throw AppFirebaseAuthException(e.code).message;
    } on FirebaseException catch (e) {
      throw AppFirebaseException(e.code).message;
    } on FormatException catch (_) {
      throw const FormatExceptionHandler();
    } on PlatformException catch (e) {
      throw PlatformExceptionHandler(e.code).message;
    } catch (e) {
      throw 'An unknown error occurred: $e';
    }
  }
}
