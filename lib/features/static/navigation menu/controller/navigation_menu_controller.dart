import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tree_blazz_01/features/shop/cart/view/screens/cart_screen.dart';
import 'package:tree_blazz_01/features/shop/home/view/screens/home_screen.dart';
import 'package:tree_blazz_01/features/shop/order/view/screens/orders_screen.dart';
import 'package:tree_blazz_01/features/personalization/user profile/view/screens/profile_screen.dart';

import '../../../shop/stores/view/screens/all_store_screen.dart';

class NavigationMenuController extends GetxController {
  int? preferredIndex;
  NavigationMenuController({this.preferredIndex});
  static NavigationMenuController get instance => Get.find();

  @override
  void onInit() {
    selectedIndex.value = preferredIndex ?? 0;
    super.onInit();
  }

  // Variables
  Rx<int> selectedIndex = 0.obs;

  // Screens
  List<Widget> pages = [
    const HomeScreen(),
    const AllStoreScreen(),
    const OrdersScreen(),
    const CartScreen(),
    const ProfileScreen(),
  ];

  // Update the current page when Tapped
  void onItemTapped(int index) {
    selectedIndex.value = index;
  }
}
