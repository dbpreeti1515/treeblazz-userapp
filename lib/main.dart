import 'package:device_preview/device_preview.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tree_blazz_01/fetaures/all%20store/screens/all_store_screen.dart';
import 'package:tree_blazz_01/fetaures/notification/screen/notification_screen.dart';
import 'package:tree_blazz_01/fetaures/product%20detailes/screen/product_details_screen.dart';
import 'package:tree_blazz_01/fetaures/splash/screens/splash_intro_screen.dart';
import 'package:tree_blazz_01/fetaures/splash/screens/splash_screen.dart';
import 'package:tree_blazz_01/res/comman/app_buttomBar.dart';

import 'provider/providers.dart';
import 'res/routing/router.dart';

void main() {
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
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      locale: DevicePreview.locale(context),
      builder: DevicePreview.appBuilder,
      title: 'Tree Blazz',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const SplashIntroScreen(),
      navigatorKey: navigatorKey,
      onGenerateRoute: (settings) => generateRoute(settings),
    );
  }
}
