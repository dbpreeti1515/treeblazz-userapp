import 'package:firebase_app_check/firebase_app_check.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:loader_overlay/loader_overlay.dart';



import '../controllers/network_controller.dart';
import '../data/repositories/auth_repository.dart';
import '../features/shop/order/controller/order_controller.dart';
import '../features/static/splash/screens/splash_intro_screen.dart';
import '../firebase_options.dart';
import '../services/push_notification_service.dart';
import '../utils/constant/app_colors.dart';
import '../utils/constant/app_sizer.dart';


@pragma('vm:entry-point')
Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  // If you're going to use other Firebase services in the background,
  // such as Firestore, make sure you call initializeApp.
  await Firebase.initializeApp();
  print("Handling a background message: ${message.messageId}");
}
void main() async {
  /// -- Widget binding
  WidgetsFlutterBinding.ensureInitialized();

  /// -- GetX Local Storage
  await GetStorage.init();

  /// -- Initialize Firebase & Autheantication Repository
  // Optional: load .env if present (do not crash if missing)
  try {
    await dotenv.load(fileName: ".env");
  } catch (e) {
    debugPrint('dotenv load skipped: $e');
  }

  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform)
      .then(
        (FirebaseApp value) => Get.put(AuthRepository()),
  );
  FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);


  await FirebaseAppCheck.instance.activate(
    androidProvider: AndroidProvider.playIntegrity,
    //     // Use debug provider during development. Switch to playIntegrity for release builds.
    // androidProvider: AndroidProvider.debug,
    appleProvider: AppleProvider.appAttest,
    webProvider: ReCaptchaV3Provider('your-recaptcha-site-key'),
  );

  /// -- Initialize Push Notifications
  await PushNotificationService().initialize();
  // FlutterLocalNotificationsPlugin is managed inside PushNotificationService.


  SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
    statusBarIconBrightness: Brightness.dark,
    statusBarBrightness: Brightness.light,
  ));

  /// -- Our App Starts From Here.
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
      overlayColor: Colors.grey.withValues(alpha: 0.6),
      overlayWidgetBuilder: (_) {
        //ignored progress for the moment
        return const Center(
          child: CircularProgressIndicator(color: AppColor.redColor),
        );
      },
      child: GetMaterialApp(
        initialBinding: InitialBinding(),
        debugShowCheckedModeBanner: false,
        // locale: DevicePreview.locale(context),
        // builder: DevicePreview.appBuilder,
        title: 'TB Driver',
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: AppColor.redColor),
          useMaterial3: true,
          scaffoldBackgroundColor: AppColor.white,
          textSelectionTheme: TextSelectionThemeData(
            cursorColor: AppColor.redColor,
            selectionColor: AppColor.redColor.withValues(alpha: 0.3),
            selectionHandleColor: AppColor.redColor,
          ),
          appBarTheme: const AppBarTheme(
            backgroundColor: Colors.transparent,
            systemOverlayStyle: SystemUiOverlayStyle(
              statusBarColor: Colors.transparent,
              statusBarIconBrightness: Brightness.dark,
              statusBarBrightness: Brightness.light,
            ),
          ),
        ),
        home: const SplashScreen(),
        navigatorKey: navigatorKey,
       // onGenerateRoute: (settings) => generateRoute(settings),
        builder: (context, child) {
          return AnnotatedRegion<SystemUiOverlayStyle>(
            value: const SystemUiOverlayStyle(
              statusBarColor: Colors.transparent,
              statusBarIconBrightness: Brightness.dark,
              statusBarBrightness: Brightness.light,
            ),
            child: child ?? const SizedBox.shrink(),
          );
        },
      ),
    );
  }
}

class generateRoute {
}

class InitialBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(NetworkManager());
    Get.put(OrderController());
  }
}
