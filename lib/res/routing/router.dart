import 'package:flutter/material.dart';
import 'package:tree_blazz_01/fetaures/auth/screen/signin_screen.dart';
import 'package:tree_blazz_01/fetaures/auth/screen/signup_screen.dart';
import 'package:tree_blazz_01/fetaures/home/screens/home_screen.dart';
import 'package:tree_blazz_01/fetaures/products%20collection/screens/products_collection_screen.dart';
import 'package:tree_blazz_01/fetaures/splash/screens/splash_screen.dart';
import 'package:tree_blazz_01/res/comman/app_buttomBar.dart';

import '../../fetaures/cart/screens/cart_screen.dart';
import '../comman/my_text.dart';

Route<dynamic> generateRoute(RouteSettings routeSettings) {
  switch (routeSettings.name) {
    case SignInScreen.routeName:
      return MaterialPageRoute(
        settings: routeSettings,
        builder: (_) => const SignInScreen(),
      );
    case SignUpScreen.routeName:
      return MaterialPageRoute(
        settings: routeSettings,
        builder: (_) => const SignUpScreen(),
      );
    case SplashScreen.routeName:
      return MaterialPageRoute(
        settings: routeSettings,
        builder: (_) => const SplashScreen(),
      );
    case HomeScreen.routeName:
      return MaterialPageRoute(
        settings: routeSettings,
        builder: (_) => const HomeScreen(),
      );
    case AppBottomBar.routeName:
      return MaterialPageRoute(
        settings: routeSettings,
        builder: (_) => const AppBottomBar(),
      );
    case CartScreen.routeName:
      return MaterialPageRoute(
        settings: routeSettings,
        builder: (_) => const CartScreen(),
      );
    default:
      return MaterialPageRoute(
        settings: routeSettings,
        builder: (_) => const Scaffold(
          body: Center(
            child: MyTextPoppines(text: "No routes defined"),
          ),
        ),
      );
  }
}
