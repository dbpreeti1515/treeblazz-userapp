import 'package:device_preview/device_preview.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:provider/provider.dart';
import 'package:tree_blazz_01/controllers/network_controller.dart';
import 'package:tree_blazz_01/data/repositories/auth_repository.dart';
import 'package:tree_blazz_01/fetaures/dynamic/auth/view/screen/verify_email_screen.dart';
import 'package:tree_blazz_01/fetaures/static/bottom%20bar/view/app_bottomBar.dart';
import 'package:tree_blazz_01/fetaures/static/splash/screens/splash_intro_screen.dart';
import 'package:tree_blazz_01/firebase_options.dart';
import 'package:tree_blazz_01/res/constant/app_colors.dart';

import 'fetaures/dynamic/product/controller/product_controller.dart';
import 'provider/providers.dart';
import 'res/routing/router.dart';

void main() async {
  /// Widget binding
  final WidgetsBinding widgetsBinding =
      WidgetsFlutterBinding.ensureInitialized();

  /// -- GetX Local Storage
  await GetStorage.init();

  /// -- Await Splash until item load
  // FlutterNativeSplash.preserve(widgetsBinding: widgetsBinding);

  /// -- Initialize Firebase & Autheantication Repository
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform)
      //     .then(
      //   (FirebaseApp value) => Get.put(AuthRepository()),
      // )
      ;

  ///
  runApp(
    DevicePreview(
      enabled: false,
      builder: (BuildContext context) => MultiProvider(
        providers: provider,
        child: const MyApp(),
      ),
    ),
  );
}

final navigatorKey = GlobalKey<NavigatorState>();

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      initialBinding: InitialBinding(),
      debugShowCheckedModeBanner: false,
      locale: DevicePreview.locale(context),
      builder: DevicePreview.appBuilder,
      title: 'TB User',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: VerifyEmailScreen(),
      // home: const Scaffold(
      //   backgroundColor: AppColor.white,
      //   body: Center(
      //     child: CircularProgressIndicator(
      //       color: AppColor.redColor,
      //     ),
      //   ),
      // ),
      navigatorKey: navigatorKey,
      onGenerateRoute: (settings) => generateRoute(settings),
    );
  }
}

class InitialBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(ProductController());
    Get.put(NetworkManager());
  }
}
