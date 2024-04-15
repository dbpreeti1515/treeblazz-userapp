import 'package:flutter/material.dart';
import 'package:tree_blazz_01/features/dynamic/personalization/address/view/screens/add_address_screen.dart';
import 'package:tree_blazz_01/features/dynamic/personalization/address/view/screens/add_new_address_screen.dart';
import 'package:tree_blazz_01/features/dynamic/personalization/address/view/screens/my_address_screen.dart';
import 'package:tree_blazz_01/features/dynamic/shop/stores/view/screens/all_store_screen.dart';
import 'package:tree_blazz_01/features/dynamic/authentication/view/screen/signin_screen.dart';
import 'package:tree_blazz_01/features/dynamic/authentication/view/screen/signup_screen.dart';
import 'package:tree_blazz_01/features/dynamic/shop/checkout/view/screens/checkout_screen.dart';
import 'package:tree_blazz_01/features/dynamic/shop/checkout/view/screens/order_placed_screen.dart';
import 'package:tree_blazz_01/features/dynamic/personalization/edit%20profile/view/screen/edit_profile_screen.dart';
import 'package:tree_blazz_01/features/dynamic/shop/notification/screen/set_notification_screen.dart';
import 'package:tree_blazz_01/features/static/faq/screens/faq_screen.dart';
import 'package:tree_blazz_01/features/dynamic/shop/home/view/screens/home_screen.dart';
import 'package:tree_blazz_01/features/dynamic/shop/notification/screen/notification_screen.dart';
import 'package:tree_blazz_01/features/dynamic/shop/order/view/screens/orders_screen.dart';
import 'package:tree_blazz_01/features/dynamic/personalization/edit%20password/screen/change_password_screen.dart';
import 'package:tree_blazz_01/features/static/onboarding/view/screen/on_boarding_screen.dart';
import 'package:tree_blazz_01/features/static/privacy%20and%20policy/privacy_policy_screen.dart';
import 'package:tree_blazz_01/features/dynamic/shop/product/view/screen/product_details_screen.dart';
import 'package:tree_blazz_01/features/dynamic/shop/rider%20review/screen/rider_review_screen.dart';
import 'package:tree_blazz_01/features/dynamic/shop/search/screens/search_screen.dart';
import 'package:tree_blazz_01/features/static/splash/screens/splash_intro_screen.dart';
import 'package:tree_blazz_01/features/dynamic/shop/stores/view/screens/store_screen.dart';
import 'package:tree_blazz_01/features/dynamic/shop/support/screens/support_screen.dart';
import 'package:tree_blazz_01/features/static/t&c/screens/terms_and_conditions_screen.dart';
import 'package:tree_blazz_01/features/dynamic/shop/order/view/screens/track_order_screen.dart';
import 'package:tree_blazz_01/features/dynamic/shop/favorite/view/screens/wishlist_screen.dart';
import 'package:tree_blazz_01/features/static/navigation%20menu/view/navigation_menu.dart';

import '../../features/dynamic/shop/cart/view/screens/cart_screen.dart';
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

    case HomeScreen.routeName:
      return MaterialPageRoute(
        settings: routeSettings,
        builder: (_) => const HomeScreen(),
      );
    case NavigationMenu.routeName:
      return MaterialPageRoute(
        settings: routeSettings,
        builder: (_) => const NavigationMenu(),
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
    case FavoritesScreen.routeName:
      return MaterialPageRoute(
        settings: routeSettings,
        builder: (_) => const FavoritesScreen(),
      );
    case NotificationScreen.routeName:
      return MaterialPageRoute(
        settings: routeSettings,
        builder: (_) => const NotificationScreen(),
      );
    case SetNotificationScreen.routeName:
      return MaterialPageRoute(
        settings: routeSettings,
        builder: (_) => const SetNotificationScreen(),
      );
    // case StoreScreen.routeName:
    //   return MaterialPageRoute(
    //     settings: routeSettings,
    //     builder: (_) => const StoreScreen(),
    //   );
    case AllStoreScreen.routeName:
      return MaterialPageRoute(
        settings: routeSettings,
        builder: (_) => const AllStoreScreen(),
      );
    case OnboardingScreen.routeName:
      return MaterialPageRoute(
        settings: routeSettings,
        builder: (_) => const OnboardingScreen(),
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
