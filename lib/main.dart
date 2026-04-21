import 'dart:ui';
import 'package:firebase_app_check/firebase_app_check.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:loader_overlay/loader_overlay.dart';
import 'package:tree_blazz_01/controllers/network_controller.dart';
import 'package:tree_blazz_01/data/repositories/auth_repository.dart';
import 'package:tree_blazz_01/features/static/navigation%20menu/controller/navigation_menu_controller.dart';
import 'package:tree_blazz_01/features/static/splash/screens/splash_intro_screen.dart';
import 'package:tree_blazz_01/firebase_options.dart';
import 'package:tree_blazz_01/services/push_notification_service.dart';
import 'package:tree_blazz_01/utils/constant/app_colors.dart';
import 'data/datasources/local/storage_utility.dart';
import 'utils/routing/router.dart';
import 'package:uuid/uuid.dart';
import 'package:tree_blazz_01/utils/debugging/category_image_debugger.dart';

// void main() async {
//
//
//   /// Widget binding
//   WidgetsFlutterBinding.ensureInitialized();
//   await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform)
//       .then((FirebaseApp value) => Get.put(AuthRepository()));
//
//   /// -- GetX Local Storage
//   await GetStorage.init();
// // Initialize your custom AppLocalStorage with a bucket name
//   await AppLocalStorage.init("treeblazz_storage");
//
//   /// -- Initialize Firebase & Autheantication Repository
//
//   await FirebaseAppCheck.instance.activate(
//     // androidProvider: AndroidProvider.playIntegrity,
//     androidProvider: AndroidProvider.debug,
//
//     appleProvider: AppleProvider.appAttest,
//     webProvider: ReCaptchaV3Provider('your-recaptcha-site-key'),
//   );
//
//   /// -- Initialize Crashlytics
//   // Pass all uncaught "fatal" errors from the framework to Crashlytics
//   FlutterError.onError = FirebaseCrashlytics.instance.recordFlutterFatalError;
//   FlutterError.onError = (errorDetails) {
//     FirebaseCrashlytics.instance.recordFlutterFatalError(errorDetails);
//   };
//   // Pass all uncaught asynchronous errors that aren't handled by the Flutter framework to Crashlytics
//   PlatformDispatcher.instance.onError = (error, stack) {
//     FirebaseCrashlytics.instance.recordError(error, stack, fatal: true);
//     return true;
//   };
//
//   /// -- Run Application
//   runApp(const MyApp());
//
//   // Lock orientation to portrait only
//   await SystemChrome.setPreferredOrientations([
//     DeviceOrientation.portraitUp,
//     DeviceOrientation.portraitDown,
//   ]);
//
// }
//
// //final navigatorKey = GlobalKey<NavigatorState>();
//
// class MyApp extends StatelessWidget {
//   const MyApp({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     AppRes.init(context);
//     return GlobalLoaderOverlay(
//       duration: Durations.medium4,
//       reverseDuration: Durations.medium4,
//       overlayColor: Colors.grey.withValues(alpha :0.6),
//       overlayWidgetBuilder: (_) {
//         //ignored progress for the moment
//         return const Center(
//           child: CircularProgressIndicator(color: AppColor.redColor),
//         );
//       },
//       child: GetMaterialApp(
//         initialBinding: InitialBinding(),
//         debugShowCheckedModeBanner: false,
//         title: 'TB User',
//         theme: ThemeData(
//           colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
//           useMaterial3: true,
//           scaffoldBackgroundColor: AppColor.white,
//         ),
//         home: const SplashScreen(),
//        // navigatorKey: navigatorKey,
//         onGenerateRoute: (settings) => generateRoute(settings),
//       ),
//     );
//   }
// }
//
// class InitialBinding extends Bindings {
//   @override
//   void dependencies() {
//     Get.put(NetworkManager());
//   }
// }

var uuid = const Uuid();

// void main() async {
//   WidgetsFlutterBinding.ensureInitialized();
//
//   /// Restrict orientation
//   await SystemChrome.setPreferredOrientations([
//     DeviceOrientation.portraitUp,
//     DeviceOrientation.portraitDown,
//   ]);
//
//   /// Initialize local storage
//   await GetStorage.init();
//
//   /// Initialize Firebase
//   await Firebase.initializeApp(
//     options: DefaultFirebaseOptions.currentPlatform,
//   ).then((FirebaseApp value) {
//     Get.put(AuthRepository());
//   });
//
//   /// Initialize Firebase App Check
//   await FirebaseAppCheck.instance.activate(
//     androidProvider: AndroidProvider.debug,
//     appleProvider: AppleProvider.appAttest,
//     webProvider: ReCaptchaV3Provider('recaptcha-v3-site-key'),
//   );
//
//   /// Initialize Crashlytics
//   FlutterError.onError = FirebaseCrashlytics.instance.recordFlutterFatalError;
//   FlutterError.onError = (errorDetails) {
//     FirebaseCrashlytics.instance.recordFlutterFatalError(errorDetails);
//   };
//   PlatformDispatcher.instance.onError = (error, stack) {
//     FirebaseCrashlytics.instance.recordError(error, stack, fatal: true);
//     return true;
//   };
//
//   /// Initialize Notifications
//  // final notificationService = NotificationService();
//   //await notificationService.initializeNotifications();
//
//   runApp(MyApp());
// }
@pragma('vm:entry-point')
Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  // If you're going to use other Firebase services in the background,
  // such as Firestore, make sure you call initializeApp.
  await Firebase.initializeApp();
  print("Handling a background message: ${message.messageId}");
}
void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Restrict orientation
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);

  // Initialize local storage
  await GetStorage.init();
  // Optional: load .env if present (do not crash if missing)
  try {
    await dotenv.load(fileName: ".env");
  } catch (e) {
    debugPrint('dotenv load skipped: $e');
  }
  // Initialize app-local storage with a default bucket to avoid init errors
  await AppLocalStorage.init("treeblazz_storage");

  // Initialize Firebase first
  // Initialize Firebase first
  try {
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );
  } on FirebaseException catch (e) {
    if (e.code == 'duplicate-app') {
      // Ignore this error, as it means the app is already initialized.
      debugPrint("Firebase already initialized: ${e.message}");
    } else {
      rethrow;
    }
  } catch (e) {
    rethrow;
  }

  // ✅ Activate Firebase App Check immediately after Firebase init
  await FirebaseAppCheck.instance.activate(
    androidProvider:
        AndroidProvider.debug, // switch to playIntegrity for release
    appleProvider: AppleProvider.appAttest,
    webProvider: ReCaptchaV3Provider('recaptcha-v3-site-key'),
  );

  // ✅ Only now register repositories dependent on Firebase
  Get.put(AuthRepository());
  Get.put(NetworkManager());

  /// -- Initialize Push Notifications
  await PushNotificationService().initialize();
  // FlutterLocalNotificationsPlugin is managed inside PushNotificationService.


  // Setup Crashlytics
  FlutterError.onError = FirebaseCrashlytics.instance.recordFlutterFatalError;
  PlatformDispatcher.instance.onError = (error, stack) {
    FirebaseCrashlytics.instance.recordError(error, stack, fatal: true);
    return true;
  };

  SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
    statusBarIconBrightness: Brightness.dark,
    statusBarBrightness: Brightness.light,
  ));


  // Migrate category images
  try {
    await CategoryImageDebugger.startImageMigration();
  } catch (e) {
    debugPrint('Migration error main: $e');
  }

  // Finally run the app
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  // late AppLinks _appLinks;
  //
  // @override
  // void initState() {
  //   super.initState();
  //   _initAppLinks(); // Setup deep linking
  // }

  // Future<void> _initAppLinks() async {
  //   _appLinks = AppLinks();
  //
  //   try {
  //     /// Handle initial link when app is launched
  //     final Uri? initialLink = await _appLinks.getInitialLink();
  //     if (initialLink != null) {
  //       _handleIncomingLink(initialLink);
  //     }
  //
  //     /// Listen to incoming links while app is running
  //     _appLinks.uriLinkStream.listen((uri) {
  //       if (uri != null) {
  //         _handleIncomingLink(uri);
  //       }
  //     });
  //   } catch (e) {
  //     debugPrint('Error initializing App Links: $e');
  //   }
  // }

  // void _handleIncomingLink(Uri uri) {
  //   if (uri.path == '/job_detail_screen' && uri.queryParameters['id'] != null) {
  //     Get.to(() => JobDetailScreen(
  //       id: uri.queryParameters['id']!,
  //       applied: false,
  //     ));
  //   } else {
  //     debugPrint('Unhandled deep link: ${uri.toString()}');
  //   }
  // }

  @override
  Widget build(BuildContext context) {
    return GlobalLoaderOverlay(
      overlayColor: Colors.black.withValues(alpha: 0.4),
      overlayWidgetBuilder: (_) =>
          const Center(child: CircularProgressIndicator()),
      child: GetMaterialApp(
        color: Colors.white,
        debugShowCheckedModeBanner: false,
        title: 'TB User',
        theme: ThemeData(
          scaffoldBackgroundColor: Colors.white, // Set default background color
          // colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
          useMaterial3: true,
          primaryColor: AppColor.redColor,
          progressIndicatorTheme: const ProgressIndicatorThemeData(
            color: AppColor.redColor,
          ),
        ),
        initialBinding: InitialBindings(),
        initialRoute: AppRoutes.splash,
        getPages: AppPages.pages,
        home: const SplashScreen(),
      ),
    );
  }
}

class InitialBindings extends Bindings {
  @override
  void dependencies() {
    Get.put(AuthRepository());
    Get.put(NetworkManager());
    Get.put(NavigationMenuController());
  }
}
