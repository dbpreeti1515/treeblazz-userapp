import 'package:device_preview/device_preview.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';
import 'package:tree_blazz_01/fetaures/static/bottom%20bar/view/app_bottomBar.dart';
import 'package:tree_blazz_01/fetaures/static/splash/screens/splash_intro_screen.dart';

import 'fetaures/dynamic/product/controller/product_controller.dart';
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
      home: const AppBottomBar(),
      navigatorKey: navigatorKey,
      onGenerateRoute: (settings) => generateRoute(settings),
    );
  }
}

class InitialBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(ProductController());
  }
}
