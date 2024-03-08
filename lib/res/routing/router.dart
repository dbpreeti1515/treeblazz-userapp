import 'package:flutter/material.dart';
import 'package:tree_blazz_01/fetaures/address/screens/add_address_screen.dart';
import 'package:tree_blazz_01/fetaures/address/screens/add_new_address_screen.dart';
import 'package:tree_blazz_01/fetaures/address/screens/my_address_screen.dart';
import 'package:tree_blazz_01/fetaures/all%20store/screens/all_store_screen.dart';
import 'package:tree_blazz_01/fetaures/auth/screen/signin_screen.dart';
import 'package:tree_blazz_01/fetaures/auth/screen/signup_screen.dart';
import 'package:tree_blazz_01/fetaures/checkout/screens/checkout_screen.dart';
import 'package:tree_blazz_01/fetaures/checkout/screens/order_placed_screen.dart';
import 'package:tree_blazz_01/fetaures/edit%20profile/screen/edit_profile_screen.dart';
import 'package:tree_blazz_01/fetaures/faq/screens/faq_screen.dart';
import 'package:tree_blazz_01/fetaures/home/screens/home_screen.dart';
import 'package:tree_blazz_01/fetaures/notification/screen/notification_screen.dart';
import 'package:tree_blazz_01/fetaures/orders/screens/orders_screen.dart';
import 'package:tree_blazz_01/fetaures/password/screen/change_password_screen.dart';
import 'package:tree_blazz_01/fetaures/privacy%20and%20policy/privacy_policy_screen.dart';
import 'package:tree_blazz_01/fetaures/product%20detailes/screen/product_details_screen.dart';
import 'package:tree_blazz_01/fetaures/rider%20review/screen/rider_review_screen.dart';
import 'package:tree_blazz_01/fetaures/search/screens/search_screen.dart';
import 'package:tree_blazz_01/fetaures/splash/screens/splash_screen.dart';
import 'package:tree_blazz_01/fetaures/stores/screens/store_screen.dart';
import 'package:tree_blazz_01/fetaures/support/screens/support_screen.dart';
import 'package:tree_blazz_01/fetaures/t&c/screens/terms_and_conditions_screen.dart';
import 'package:tree_blazz_01/fetaures/track%20order/screens/track_order_screen.dart';
import 'package:tree_blazz_01/fetaures/wishlist/screens/wishlist_screen.dart';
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
    case TrackOrderScreen.routeName:
      return MaterialPageRoute(
        settings: routeSettings,
        builder: (_) => const TrackOrderScreen(),
      );
    case TermsAndConditionsScreen.routeName:
      return MaterialPageRoute(
        settings: routeSettings,
        builder: (_) => const TermsAndConditionsScreen(),
      );
    case RiderReviewScreen.routeName:
      return MaterialPageRoute(
        settings: routeSettings,
        builder: (_) => const RiderReviewScreen(),
      );
    case SearchScreen.routeName:
      return MaterialPageRoute(
        settings: routeSettings,
        builder: (_) => const SearchScreen(),
      );
    case PrivacyAndPolicyScreen.routeName:
      return MaterialPageRoute(
        settings: routeSettings,
        builder: (_) => const PrivacyAndPolicyScreen(),
      );
    case SupportScreen.routeName:
      return MaterialPageRoute(
        settings: routeSettings,
        builder: (_) => const SupportScreen(),
      );
    case FAQScreen.routeName:
      return MaterialPageRoute(
        settings: routeSettings,
        builder: (_) => FAQScreen(),
      );
    case ProductDetailsScreen.routeName:
      return MaterialPageRoute(
        settings: routeSettings,
        builder: (_) => const ProductDetailsScreen(),
      );
    case WishListScreen.routeName:
      return MaterialPageRoute(
        settings: routeSettings,
        builder: (_) => const WishListScreen(),
      );
    case NotificationScreen.routeName:
      return MaterialPageRoute(
        settings: routeSettings,
        builder: (_) => const NotificationScreen(),
      );
    case StoreScreen.routeName:
      return MaterialPageRoute(
        settings: routeSettings,
        builder: (_) => const StoreScreen(),
      );
    case AllStoreScreen.routeName:
      return MaterialPageRoute(
        settings: routeSettings,
        builder: (_) => const AllStoreScreen(),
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
