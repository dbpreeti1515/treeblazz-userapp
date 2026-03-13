import 'package:get/get_navigation/src/routes/get_route.dart';
import 'package:tree_blazz_01/features/personalization/address/view/screens/add_address_screen.dart';
import 'package:tree_blazz_01/features/personalization/address/view/screens/add_new_address_screen.dart';
import 'package:tree_blazz_01/features/personalization/address/view/screens/my_address_screen.dart';
import 'package:tree_blazz_01/features/personalization/verification/screen/user_verification_screen.dart';
import 'package:tree_blazz_01/features/shop/stores/view/screens/all_store_screen.dart';
import 'package:tree_blazz_01/features/authentication/view/screen/signin_screen.dart';
import 'package:tree_blazz_01/features/authentication/view/screen/signup_screen.dart';
import 'package:tree_blazz_01/features/shop/checkout/view/screens/checkout_screen.dart';
import 'package:tree_blazz_01/features/shop/checkout/view/screens/order_placed_screen.dart';
import 'package:tree_blazz_01/features/personalization/user%20profile/view/screens/edit_profile_screen.dart';
import 'package:tree_blazz_01/features/shop/notification/screen/set_notification_screen.dart';
import 'package:tree_blazz_01/features/static/faq/screens/faq_screen.dart';
import 'package:tree_blazz_01/features/shop/home/view/screens/home_screen.dart';
import 'package:tree_blazz_01/features/shop/notification/screen/notification_screen.dart';
import 'package:tree_blazz_01/features/shop/order/view/screens/orders_screen.dart';
import 'package:tree_blazz_01/features/personalization/edit%20password/screen/change_password_screen.dart';
import 'package:tree_blazz_01/features/static/onboarding/view/screen/on_boarding_screen.dart';
import 'package:tree_blazz_01/features/static/pages/screens/privacy_policy_screen.dart';
import 'package:tree_blazz_01/features/shop/product/view/screen/product_details_screen.dart';
import 'package:tree_blazz_01/features/shop/rider%20review/screen/rider_review_screen.dart';
import 'package:tree_blazz_01/features/shop/search/screens/search_screen.dart';
import 'package:tree_blazz_01/features/static/splash/screens/splash_intro_screen.dart';
import 'package:tree_blazz_01/features/shop/support/screens/support_screen.dart';
import 'package:tree_blazz_01/features/static/pages/screens/terms_and_conditions_screen.dart';
import 'package:tree_blazz_01/features/shop/order/view/screens/track_order_screen.dart';
import 'package:tree_blazz_01/features/shop/favorite/view/screens/wishlist_screen.dart';
import 'package:tree_blazz_01/features/static/navigation%20menu/view/navigation_menu.dart';
import 'package:tree_blazz_01/features/authentication/view/screen/otp_screen.dart';
import 'package:tree_blazz_01/features/authentication/view/screen/phone_auth_screen.dart';

import '../../features/shop/cart/view/screens/cart_screen.dart';
//
// Route<dynamic> generateRoute(RouteSettings routeSettings) {
//   switch (routeSettings.name) {
//     case SignInScreen.routeName:
//       return MaterialPageRoute(
//         settings: routeSettings,
//         builder: (_) => const SignInScreen(),
//       );
//     case SignUpScreen.routeName:
//       return MaterialPageRoute(
//         settings: routeSettings,
//         builder: (_) => const SignUpScreen(),
//       );
//
//     case HomeScreen.routeName:
//       return MaterialPageRoute(
//         settings: routeSettings,
//         builder: (_) => const HomeScreen(),
//       );
//     case NavigationMenu.routeName:
//       return MaterialPageRoute(
//         settings: routeSettings,
//         builder: (_) => const NavigationMenu(),
//       );
//     case CartScreen.routeName:
//       return MaterialPageRoute(
//         settings: routeSettings,
//         builder: (_) => const CartScreen(),
//       );
//     case CheckoutScreen.routeName:
//       return MaterialPageRoute(
//         settings: routeSettings,
//         builder: (_) => const CheckoutScreen(),
//       );
//     case OrderPlacedScreen.routeName:
//       return MaterialPageRoute(
//         settings: routeSettings,
//         builder: (_) => const OrderPlacedScreen(),
//       );
//     case MyAddressScreen.routeName:
//       return MaterialPageRoute(
//         settings: routeSettings,
//         builder: (_) => const MyAddressScreen(),
//       );
//     case AddAddressScreen.routeName:
//       return MaterialPageRoute(
//         settings: routeSettings,
//         builder: (_) => const AddAddressScreen(),
//       );
//     case AddNewAddresScreen.routeName:
//       return MaterialPageRoute(
//         settings: routeSettings,
//         builder: (_) => const AddNewAddresScreen(),
//       );
//     case EditProfileScreen.routeName:
//       return MaterialPageRoute(
//         settings: routeSettings,
//         builder: (_) => const EditProfileScreen(),
//       );
//     case ChangePasswordScreen.routeName:
//       return MaterialPageRoute(
//         settings: routeSettings,
//         builder: (_) => const ChangePasswordScreen(),
//       );
//     case OrdersScreen.routeName:
//       return MaterialPageRoute(
//         settings: routeSettings,
//         builder: (_) => const OrdersScreen(),
//       );
//
//     case TermsAndConditionsScreen.routeName:
//       return MaterialPageRoute(
//         settings: routeSettings,
//         builder: (_) => const TermsAndConditionsScreen(),
//       );
//     case RiderReviewScreen.routeName:
//       return MaterialPageRoute(
//         settings: routeSettings,
//         builder: (_) => const RiderReviewScreen(),
//       );
//     case SearchScreen.routeName:
//       return MaterialPageRoute(
//         settings: routeSettings,
//         builder: (_) => const SearchScreen(),
//       );
//     case PrivacyAndPolicyScreen.routeName:
//       return MaterialPageRoute(
//         settings: routeSettings,
//         builder: (_) => const PrivacyAndPolicyScreen(),
//       );
//     case SupportScreen.routeName:
//       return MaterialPageRoute(
//         settings: routeSettings,
//         builder: (_) => const SupportScreen(),
//       );
//     case FAQScreen.routeName:
//       return MaterialPageRoute(
//         settings: routeSettings,
//         builder: (_) => FAQScreen(),
//       );
//     case ProductDetailsScreen.routeName:
//       return MaterialPageRoute(
//         settings: routeSettings,
//         builder: (_) => const ProductDetailsScreen(),
//       );
//     case FavoritesScreen.routeName:
//       return MaterialPageRoute(
//         settings: routeSettings,
//         builder: (_) => const FavoritesScreen(),
//       );
//     case NotificationScreen.routeName:
//       return MaterialPageRoute(
//         settings: routeSettings,
//         builder: (_) => const NotificationScreen(),
//       );
//     case SetNotificationScreen.routeName:
//       return MaterialPageRoute(
//         settings: routeSettings,
//         builder: (_) => const SetNotificationScreen(),
//       );
//     // case StoreScreen.routeName:
//     //   return MaterialPageRoute(
//     //     settings: routeSettings,
//     //     builder: (_) => const StoreScreen(),
//     //   );
//     case AllStoreScreen.routeName:
//       return MaterialPageRoute(
//         settings: routeSettings,
//         builder: (_) => const AllStoreScreen(),
//       );
//     case OnboardingScreen.routeName:
//       return MaterialPageRoute(
//         settings: routeSettings,
//         builder: (_) => const OnboardingScreen(),
//       );
//     case UserVerificationScreen.routeName:
//       return MaterialPageRoute(
//         settings: routeSettings,
//         builder: (_) => const UserVerificationScreen(),
//       );
//     default:
//       return MaterialPageRoute(
//         settings: routeSettings,
//         builder: (_) => const Scaffold(
//           body: Center(
//             child: MyTextPoppines(text: "No routes defined"),
//           ),
//         ),
//       );
//   }
// }

class AppPages {
  static final pages = [
    GetPage(name: AppRoutes.splash, page: () => const SplashScreen()),
    GetPage(name: AppRoutes.signIn, page: () => const SignInScreen()),
    GetPage(name: AppRoutes.signUp, page: () => const SignUpScreen()),
    GetPage(name: AppRoutes.home, page: () => const HomeScreen()),
    GetPage(name: AppRoutes.navigationMenu, page: () => const NavigationMenu()),
    GetPage(name: AppRoutes.cart, page: () => const CartScreen()),
    GetPage(name: AppRoutes.checkout, page: () => const CheckoutScreen()),
    GetPage(name: AppRoutes.orderPlaced, page: () => const OrderPlacedScreen()),
    GetPage(name: AppRoutes.myAddress, page: () => const MyAddressScreen()),
    GetPage(name: AppRoutes.addAddress, page: () => const AddAddressScreen()),
    GetPage(
        name: AppRoutes.addNewAddress, page: () => const AddNewAddresScreen()),
    GetPage(name: AppRoutes.editProfile, page: () => const EditProfileScreen()),
    GetPage(
        name: AppRoutes.changePassword,
        page: () => const ChangePasswordScreen()),
    GetPage(name: AppRoutes.orders, page: () => const OrdersScreen()),
    GetPage(
        name: AppRoutes.terms, page: () => const TermsAndConditionsScreen()),
    GetPage(name: AppRoutes.riderReview, page: () => const RiderReviewScreen()),
    GetPage(name: AppRoutes.search, page: () => const SearchScreen()),
    GetPage(
        name: AppRoutes.privacyPolicy,
        page: () => const PrivacyAndPolicyScreen()),
    GetPage(name: AppRoutes.support, page: () => const SupportScreen()),
    GetPage(name: AppRoutes.faq, page: () => const FAQScreen()),
    GetPage(
        name: AppRoutes.productDetails,
        page: () => const ProductDetailsScreen()),
    GetPage(name: AppRoutes.favorites, page: () => const FavoritesScreen()),
    GetPage(
        name: AppRoutes.notification, page: () => const NotificationScreen()),
    GetPage(
        name: AppRoutes.setNotification,
        page: () => const SetNotificationScreen()),
    GetPage(name: AppRoutes.allStores, page: () => const AllStoreScreen()),
    GetPage(name: AppRoutes.onboarding, page: () => const OnboardingScreen()),
    GetPage(
        name: AppRoutes.userVerification,
        page: () => const UserVerificationScreen()),
    GetPage(
      name: AppRoutes.trackOrder,
      page: () => const TrackOrderScreen(orderId: ''),
    ),
    GetPage(
      name: AppRoutes.trackOrder,
      page: () => const TrackOrderScreen(orderId: ''),
    ),
    GetPage(name: AppRoutes.otp, page: () => const OtpScreen()),
    GetPage(name: AppRoutes.phoneAuth, page: () => const PhoneAuthScreen()),
  ];
}

class AppRoutes {
  static const splash = '/splash';
  static const signIn = '/sign-in';
  static const signUp = '/sign-up';
  static const home = '/home';
  static const navigationMenu = '/navigation-menu';
  static const cart = '/cart';
  static const checkout = '/checkout';
  static const orderPlaced = '/order-placed';
  static const myAddress = '/myAddress';
  static const addAddress = '/add-address';
  static const addNewAddress = '/add-new-address';
  static const editProfile = '/editProfile';
  static const changePassword = '/changePassword';
  static const orders = '/orders';
  static const terms = '/tandc';
  static const riderReview = '/rider-review';
  static const search = '/search';
  static const privacyPolicy = '/privacy';
  static const support = '/support';
  static const faq = '/faq';
  static const productDetails = '/product-details';
  static const favorites = '/favorites';
  static const notification = '/notification';
  static const setNotification = '/setNotification';
  static const allStores = '/all-stores';
  static const onboarding = '/onboarding';
  static const userVerification = '/user-verification';
  static const trackOrder = '/track-order';
  static const otp = '/otp';
  static const phoneAuth = '/phone-auth';
}
