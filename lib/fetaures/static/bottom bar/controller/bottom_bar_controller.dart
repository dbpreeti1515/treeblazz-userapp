import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tree_blazz_01/fetaures/dynamic/cart/view/screens/cart_screen.dart';
import 'package:tree_blazz_01/fetaures/dynamic/home/view/screens/home_screen.dart';
import 'package:tree_blazz_01/fetaures/dynamic/order/view/screens/orders_screen.dart';
import 'package:tree_blazz_01/fetaures/dynamic/user%20profile/view/screens/profile_screen.dart';

import '../../../dynamic/all store/view/screens/all_store_screen.dart';

class BottomBarController extends GetxController {
  final int? preferredIndex;
  BottomBarController({this.preferredIndex});

  static BottomBarController get instance => Get.find();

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
  void onInit() {
    pageController = PageController(initialPage: selectedIndex.value);
    super.onInit();
  }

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
