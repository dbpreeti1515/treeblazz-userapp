import 'package:flutter/material.dart';
import 'package:tree_blazz_01/fetaures/address/screens/add_address_screen.dart';
import 'package:tree_blazz_01/fetaures/address/screens/add_new_address_screen.dart';
import 'package:tree_blazz_01/fetaures/address/screens/my_address_screen.dart';
import 'package:tree_blazz_01/fetaures/auth/screen/signin_screen.dart';
import 'package:tree_blazz_01/fetaures/auth/screen/signup_screen.dart';
import 'package:tree_blazz_01/fetaures/checkout/screens/checkout_screen.dart';
import 'package:tree_blazz_01/fetaures/checkout/screens/order_placed_screen.dart';
import 'package:tree_blazz_01/fetaures/edit%20profile/screen/edit_profile_screen.dart';
import 'package:tree_blazz_01/fetaures/home/screens/home_screen.dart';
import 'package:tree_blazz_01/fetaures/orders/screens/orders_screen.dart';
import 'package:tree_blazz_01/fetaures/password/screen/change_password_screen.dart';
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
    case CheckoutScreen.routeName:
      return MaterialPageRoute(
        settings: routeSettings,
        builder: (_) => const CheckoutScreen(),
      );
    case OrderPlacedScreen.routeName:
      return MaterialPageRoute(
        settings: routeSettings,
        builder: (_) => const OrderPlacedScreen(),
      );
    case MyAddressScreen.routeName:
      return MaterialPageRoute(
        settings: routeSettings,
        builder: (_) => const MyAddressScreen(),
      );
    case AddAddressScreen.routeName:
      return MaterialPageRoute(
        settings: routeSettings,
        builder: (_) => const AddAddressScreen(),
      );
    case AddNewAddresScreen.routeName:
      return MaterialPageRoute(
        settings: routeSettings,
        builder: (_) => const AddNewAddresScreen(),
      );
    case EditProfileScreen.routeName:
      return MaterialPageRoute(
        settings: routeSettings,
        builder: (_) => const EditProfileScreen(),
      );
    case ChangePasswordScreen.routeName:
      return MaterialPageRoute(
        settings: routeSettings,
        builder: (_) => const ChangePasswordScreen(),
      );
    case OrdersScreen.routeName:
      return MaterialPageRoute(
        settings: routeSettings,
        builder: (_) => const OrdersScreen(),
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
