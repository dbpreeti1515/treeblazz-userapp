import 'package:flutter/material.dart';
import 'package:tree_blazz_01/fetaures/checkout/screens/order_placed_screen.dart';
import 'package:tree_blazz_01/fetaures/orders/screens/orders_screen.dart';
import 'package:tree_blazz_01/fetaures/splash/screens/splash_screen.dart';
import 'package:tree_blazz_01/fetaures/track%20order/screens/track_order_screen.dart';
import 'package:tree_blazz_01/res/comman/app_buttomBar.dart';

import 'res/routing/router.dart';

void main() {
  runApp(const MyApp());
}

final navigatorKey = GlobalKey<NavigatorState>();

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Tree Blazz',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const SplashScreen(),
      navigatorKey: navigatorKey,
      onGenerateRoute: (settings) => generateRoute(settings),
    );
  }
}
