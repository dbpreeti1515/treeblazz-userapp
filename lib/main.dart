import 'dart:ui';

import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:tree_blazz_01/controllers/network_controller.dart';
import 'package:tree_blazz_01/data/repositories/auth_repository.dart';
import 'package:tree_blazz_01/features/static/navigation%20menu/view/navigation_menu.dart';
import 'package:tree_blazz_01/features/static/splash/screens/splash_intro_screen.dart';
import 'package:tree_blazz_01/firebase_options.dart';
import 'package:tree_blazz_01/utils/constant/app_colors.dart';

import 'utils/routing/router.dart';

void main() async {
  /// Widget binding
  WidgetsFlutterBinding.ensureInitialized();

  /// -- GetX Local Storage
  await GetStorage.init();

  /// -- Initialize Firebase & Autheantication Repository
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform)
      .then((FirebaseApp value) => Get.put(AuthRepository()));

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
    return GetMaterialApp(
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
    );
  }
}

class InitialBinding extends Bindings {
  @override
  void dependencies() {
    // Get.put(ProductController());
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


































// import 'dart:convert';

// import 'package:flutter/material.dart';
// import 'package:aerosync_flutter_sdk/aerosync_flutter_sdk.dart';
// import 'package:http/http.dart' as http;
// import 'dart:convert';

// import 'package:tree_blazz_01/utils/extensions/extensions.dart';

// void main() => runApp(UrlLauncherPage());

// class UrlLauncherPage extends StatefulWidget {
//   UrlLauncherPage({super.key});
//   @override
//   UrlLauncherExample createState() => UrlLauncherExample();
// }

// Future<String> createToken() async {
//   final url = 'https://staging-api.aeropay.com/token';
//   final headers = {
//     'Content-Type': 'application/json',
//     'accept': 'application/json',
//   };

//   final body = jsonEncode({
//     "api_key": "8e7291d8-d637-40c6-85fa-14883892e884",
//     "api_secret": "dc4d22e3-9f8a-43c6-b8a9-c515aea28850",
//     "scope": "userForMerchant",
//     "id": 1584,
//     "userId": 1,
//   });

//   try {
//     final response =
//         await http.post(Uri.parse(url), headers: headers, body: body);

//     if (response.statusCode == 200) {
//       print(response.body);
//       // Token created successfully
//       final responseData = jsonDecode(response.body);
//       final token = responseData['token'];
//       print('Token created: $token');
//       return token;
//     } else {
//       // Handle error
//       print('Failed to create token. Status code: ${response.statusCode}');
//       print('Response body: ${response.body}');
//       return "null";
//     }
//   } catch (e) {
//     print('Error creating token: $e');
//     return "null";
//   }
// }

// Future<void> createUser(String token) async {
//   final url = 'https://staging-api.aeropay.com/user';
//   final headers = {
//     'Content-Type': 'application/json',
//     'accept': 'application/json',
//     'authorizationToken': 'Bearer $token',
//   };

//   final body = jsonEncode({
//     'first_name': 'Jane',
//     'last_name': 'Doe',
//     'phone_number': '+11234567890',
//     'email': 'janedoe@aeropay.com',
//   });

//   try {
//     final response =
//         await http.post(Uri.parse(url), headers: headers, body: body);

//     if (response.statusCode == 200) {
//       print(response.body);
//       response.body.toString().log("Response Body");
//       // User created successfully
//       final responseData = jsonDecode(response.body);
//       final userId = responseData['userId'];
//       print('User created with ID: $userId');
//     } else {
//       // Handle error
//       print('Failed to create user. Status code: ${response.statusCode}');
//       print('Response body: ${response.body}');
//     }
//   } catch (e) {
//     print('Error creating user: $e');
//   }
// }

// Future<void> getToken() async {
//   final url =
//       'https://staging-api.aeropay.com/aggregatorCredentials?aggregator=aerosync';
//   final headers = {
//     'Content-Type': 'application/json',
//     'accept': 'application/json',
//     'authorizationToken':
//         'Bearer eyJ0eXAiOiJKV1QiLCJhbGciOiJIUzI1NiJ9.eyJhdXRoIjoiMzAwIiwic3ViIjoibWVyY2hhbnQiLCJqdGkiOiIyZDgyNjA3YS04ZjNhLTQ0NDctYjQ3NS1mOTNkZGVmZTcxNTYiLCJleHAiOjE3MTQzNzg1NDAsInVzZXJuYW1lIjoidXMtZWFzdC0xOjJlMmMxZGM1LTMwYTgtYzM1My00ZTQyLTBlODZlZjQ3ZmJjMyJ9.IKAvmTESNGBsoQvYxKc8_hM7xDw-ex_tLQsrPU5o1nY',
//   };

//   try {
//     final response = await http.get(Uri.parse(url), headers: headers);

//     if (response.statusCode == 200) {
//       print(response.body);

//       final responseData = jsonDecode(response.body);
//     } else {
//       print('Failed to get token. Status code: ${response.statusCode}');
//     }
//   } catch (e) {
//     print('Error getting token: $e');
//   }
// }

// class UrlLauncherExample extends State<UrlLauncherPage> {
//   static const String _title = 'URL Launcher Example';
//   late String _token = "";
//   late String _env = "staging";
//   late String _deeplink = "";
//   late String _consumerId = "";
//   late bool _handleMFA = false;
//   late String _jobId = "";
//   late String _userId = "";
//   Map _style = {};
//   late bool isLoading;

//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       title: _title,
//       home: Scaffold(
//           appBar: AppBar(title: const Text(_title)),
//           body:
//               // isLoading ?
//               LaunchButton(
//             env: _env,
//             token: _token,
//             style: _style,
//             deeplink: _deeplink,
//             consumerId: _consumerId,
//             handleMFA: _handleMFA,
//             jobId: _jobId,
//             userId: _userId,
//           )
//           //  : SizedBox(), // this includes all the button and functionality
//           ),
//     );
//   }

//   @override
//   void initState() {
//     super.initState();
//     isLoading = false;
//   }
// }

// class LaunchButton extends StatelessWidget {
//   var env;
//   var token;
//   var style;
//   var deeplink;
//   var consumerId;
//   var handleMFA;
//   var jobId;
//   var userId;
//   LaunchButton(
//       {Key? key,
//       required this.env,
//       required this.token,
//       required this.style,
//       required this.deeplink,
//       this.consumerId,
//       this.handleMFA,
//       this.jobId,
//       this.userId})
//       : super(key: key);

//   // handle the OnEvent callback from aerosync
//   handleOnEventAerosync(eventType, data) {
//     print("CALLBACK FULLY HANDLED: OnEvent");
//   }

//   // handle the OnSuccess callback from aerosync
//   handleOnSuccessAerosync(eventType, data) {
//     print("CALLBACK FULLY HANDLED: OnSuccess");
//     Map<String, dynamic> successData = jsonDecode(data);
//   }

//   // handle the OnClose callback from aerosync
//   handleOnCloseAerosync(eventType, data) {
//     print("CALLBACK FULLY HANDLED: OnClose");
//   }

//   // handle the OnLoad callback from aerosync
//   handleOnLoadAerosync(eventType, data) {
//     print("CALLBACK FULLY HANDLED: OnLoad");
//   }

//   // handle the OnError callback from aerosync
//   handleOnErrorAerosync(eventType, data) {
//     print("CALLBACK FULLY HANDLED: OnError");
//   }

//   @override
//   Widget build(BuildContext context) {
//     return SafeArea(
//         child: Column(
//       mainAxisAlignment: MainAxisAlignment.center,
//       mainAxisSize: MainAxisSize.min,
//       children: [
//         ElevatedButton(
//           onPressed: createToken,
//           // getToken,

//           //   () => {
//           // Navigator.of(context).push(
//           //   MaterialPageRoute(
//           //     builder: (context) => AerosyncSDKPage(
//           //       env: env,
//           //       token:
//           //           "eyJ0eXAiOiJKV1QiLCJhbGciOiJIUzI1NiJ9.eyJqdGkiOiI2NGU2OWM4Yi1kZTMxLTQ1ZTItODRjMy03M2QwMDc1OWFmM2IiLCJleHAiOjE3MTQzNzkxMDksInVzZXJJZCI6IjhlNmU2YWFhOWI2ODQ1ZDFhZDIyNDUwYmRlYzA1ZTE0IiwidXNlclBhc3N3b3JkIjoiYTZjMzYyZmM1NzM0NGVhY2IwMzBhYWZmMjllZDNmZjIiLCJDbGllbnRJZCI6InRlc3QxIiwiQ2xpZW50TmFtZSI6ImNsaWVudDEiLCJzZXNzaW9uSWQiOiI1OTg1N2RjODdmMTI0NmE1YTVmZGVjZDUyNDUzZjBlYyJ9.2Rk8HLwP-Ct5ol_qWe0hWK5pto7xrnbyBqu6_pNPzk4",
//           //       style: style,
//           //       onEvent: handleOnEventAerosync,
//           //       onSuccess: handleOnSuccessAerosync,
//           //       onClose: handleOnCloseAerosync,
//           //       onLoad: handleOnLoadAerosync,
//           //       onError: handleOnErrorAerosync,
//           //       deeplink: deeplink,
//           //       consumerId: consumerId,
//           //       handleMFA: handleMFA,
//           //       jobId: jobId,
//           //       userId: "1666",
//           //     ),
//           //   ),
//           //)
//           //},
//           child: Text(
//             'Connect',
//             style: TextStyle(fontSize: 20),
//           ),
//         ),
//         ElevatedButton(
//           onPressed: () => createUser(
//               "eyJ0eXAiOiJKV1QiLCJhbGciOiJIUzI1NiJ9.eyJhdXRoIjoiMzAwIiwic3ViIjoibWVyY2hhbnQiLCJqdGkiOiJmMzg1ZmFhOC1kOTJiLTRjZDktOTY0Ni01MWY0ZDE0MDg5ZmUiLCJleHAiOjE3MTQzNzk2OTAsInVzZXJuYW1lIjoidXMtZWFzdC0xOjJlMmMxZGM1LTMwYTgtYzM1My00ZTQyLTBlODZlZjQ3ZmJjMyJ9.vxMvf-6GdqGbToPBDlP3HlB2QTBFVAK-uhcxFpVytVQ"),
//           child: Text(
//             'Connect',
//             style: TextStyle(fontSize: 20),
//           ),
//         ),
//       ],
//     ));
//   }
// }
