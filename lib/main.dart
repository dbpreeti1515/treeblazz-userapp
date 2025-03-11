import 'dart:ui';

import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:loader_overlay/loader_overlay.dart';
import 'package:tree_blazz_01/controllers/network_controller.dart';
import 'package:tree_blazz_01/data/repositories/auth_repository.dart';
import 'package:tree_blazz_01/features/static/splash/screens/splash_intro_screen.dart';
import 'package:tree_blazz_01/firebase_options.dart';
import 'package:tree_blazz_01/utils/constant/app_colors.dart';
import 'package:tree_blazz_01/utils/constant/app_sizer.dart';

import 'utils/routing/router.dart';

void main() async {
  /// Widget binding
  WidgetsFlutterBinding.ensureInitialized();

  /// -- GetX Local Storage
  await GetStorage.init();

  /// -- Initialize Firebase & Autheantication Repository
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform)
      .then((FirebaseApp value) => Get.put(AuthRepository()));

  /// -- Initialize Crashlytics
  // Pass all uncaught "fatal" errors from the framework to Crashlytics
  FlutterError.onError = FirebaseCrashlytics.instance.recordFlutterFatalError;
  FlutterError.onError = (errorDetails) {
    FirebaseCrashlytics.instance.recordFlutterFatalError(errorDetails);
  };
  // Pass all uncaught asynchronous errors that aren't handled by the Flutter framework to Crashlytics
  PlatformDispatcher.instance.onError = (error, stack) {
    FirebaseCrashlytics.instance.recordError(error, stack, fatal: true);
    return true;
  };

  /// -- Run Application
  runApp(const MyApp());
}

final navigatorKey = GlobalKey<NavigatorState>();

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    AppRes.init(context);
    return GlobalLoaderOverlay(
      duration: Durations.medium4,
      reverseDuration: Durations.medium4,
      overlayColor: Colors.grey.withOpacity(0.6),
      overlayWidgetBuilder: (_) {
        //ignored progress for the moment
        return const Center(
          child: CircularProgressIndicator(color: AppColor.redColor),
        );
      },
      child: GetMaterialApp(
        initialBinding: InitialBinding(),
        //  debugShowCheckedModeBanner: false,
        title: 'TB User',
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
          useMaterial3: true,
          scaffoldBackgroundColor: AppColor.white,
        ),
        home: const SplashScreen(),
        navigatorKey: navigatorKey,
        onGenerateRoute: (settings) => generateRoute(settings),
      ),
    );
  }
}

class InitialBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(NetworkManager());
  }
}

//-- TODO
/* 16-04 -> Stores + Filter + Featured Products
   17-04 -> Popular Products + Product Details
   18-04 -> Categories Products Based on Categories for Catoegories Screen and Store Screen + WishList
   19-04 -> Cart
   22-04 -> Cart + Checkout
   23-04 -> Orders History + Rating Review Product + Driver
   24-04 -> Search Products + Review All Fetaures
 */

//-- TODO
/* 16-04 -> Featured Products + Popular Products + Product Details -- Done
   17-04 -> Product Details + Filter Store + Show Product Based on Category (Store Screen + Categories Screen) -- Done
   18-04 -> WishList + Cart -- Done
   19-04 -> Cart ( Show added Products in Cart + Show Empty state if no product added in cart ) -- Done
   22-04 -> Checkout ( Add Bottom Sheet for Checkout + Payment Page + Place Order Firebase + Show Order )
   23-04 -> Orders History + Rating Review Product + Driver ( OrderHistory UI + Order Details UI + Integration + Rate Product + Rate Driver + Track Order )
   24-04 -> Search Products + Review All Fetaures
 */
