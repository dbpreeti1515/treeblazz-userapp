import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tree_blazz_01/features/dynamic/shop/cart/view/screens/cart_screen.dart';
import 'package:tree_blazz_01/features/dynamic/shop/home/view/screens/home_screen.dart';
import 'package:tree_blazz_01/features/dynamic/shop/order/view/screens/orders_screen.dart';
import 'package:tree_blazz_01/features/dynamic/personalization/user%20profile/view/screens/profile_screen.dart';

import '../../../dynamic/shop/stores/view/screens/all_store_screen.dart';

class NavigationMenuController extends GetxController {
  final int? preferredIndex;
  NavigationMenuController({this.preferredIndex});
  static NavigationMenuController get instance => Get.find();

  @override
  void onInit() {
    selectedIndex.value = preferredIndex ?? 0;
    pageController = PageController(initialPage: selectedIndex.value);
    super.onInit();
  }

  // Variables
  Rx<int> selectedIndex = 0.obs;
  PageController pageController = PageController();
  // Screens
  List<Widget> pages = [
    const HomeScreen(),
    const AllStoreScreen(),
    const OrdersScreen(),
    const CartScreen(),
    const ProfileScreen(),
  ];

  @override
  void onClose() {
    pageController.dispose();
    super.onClose();
  }

  // Update the current page when Tapped
  void onItemTapped(int index) {
    selectedIndex.value = index;
    pageController.animateToPage(
      index,
      duration: const Duration(milliseconds: 200),
      curve: Curves.easeInOut,
    );
  }

  // On Page Changed
  void onPageChanged(int index) {
    selectedIndex.value = index;
  }
}
