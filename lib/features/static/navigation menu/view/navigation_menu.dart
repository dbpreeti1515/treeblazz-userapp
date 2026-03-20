import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:tree_blazz_01/features/shop/cart/controller/cart_controller.dart';
import 'package:tree_blazz_01/features/static/navigation%20menu/controller/navigation_menu_controller.dart';
import 'package:tree_blazz_01/utils/comman/widgets/badge_icon.dart';
import 'package:tree_blazz_01/utils/constant/app_colors.dart';
import 'package:tree_blazz_01/utils/utils.dart';

class NavigationMenu extends StatelessWidget {
  static const String routeName = '/bottomBar';
  final int? selectedIndex;
  const NavigationMenu({
    super.key,
    this.selectedIndex,
  });

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    final controller = Get.isRegistered<NavigationMenuController>()
        ? NavigationMenuController.instance
        : Get.put(NavigationMenuController(preferredIndex: selectedIndex));
    if (selectedIndex != null) {
      controller.preferredIndex = selectedIndex;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        controller.onItemTapped(selectedIndex!);
      });
    }
    final cartController = Get.put(CartController());

    return Scaffold(
      body: Obx(() => controller.pages[controller.selectedIndex.value]),
      bottomNavigationBar: Obx(
        () => Container(
          padding: EdgeInsets.symmetric(
            vertical: height * 0.008,
            horizontal: width * 0.01,
          ),
          decoration: BoxDecoration(
            boxShadow: [
              BoxShadow(
                color: AppColor.greyColor.withValues(alpha: 0.6),
                spreadRadius: 2,
                blurRadius: 10,
                offset: const Offset(0, 2), // changes position of shadow
              ),
            ],
            color: AppColor.white,
          ),
          child: Theme(
            data: Utils.noSplashEffect(context),
            child: SafeArea(
              child: BottomNavigationBar(
                elevation: 0.0,
                items: <BottomNavigationBarItem>[
                  BottomNavigationBarItem(
                    backgroundColor: AppColor.white,
                    icon: Icon(
                      Iconsax.home_copy,
                      color: _getColor(0, controller.selectedIndex.value),
                    ),
                    label: 'Home',
                  ),
                  BottomNavigationBarItem(
                    backgroundColor: AppColor.white,
                    icon: Icon(
                      Iconsax.shop_copy,
                      color: _getColor(1, controller.selectedIndex.value),
                    ),
                    label: 'Store',
                  ),
                  BottomNavigationBarItem(
                    backgroundColor: AppColor.white,
                    icon: Icon(
                      Iconsax.receipt_1_copy,
                      color: _getColor(2, controller.selectedIndex.value),
                    ),
                    label: 'Order',
                  ),
                  BottomNavigationBarItem(
                    backgroundColor: AppColor.white,
                    icon:
                        //  Icon(
                        //   Iconsax.shopping_cart_copy,
                        //   color: _getColor(3, controller.selectedIndex.value),
                        // ),

                        Obx(
                      () => cartController.cartItems.isNotEmpty
                          ? BadgeIcon(
                              text: cartController.cartItems.length.toString(),
                              icon: Iconsax.shopping_cart_copy,
                              iconColor:
                                  _getColor(3, controller.selectedIndex.value),
                            )
                          : Icon(
                              Iconsax.shopping_cart_copy,
                              color:
                                  _getColor(3, controller.selectedIndex.value),
                            ),
                    ),
                    label: 'Cart',
                  ),
                  BottomNavigationBarItem(
                    backgroundColor: AppColor.white,
                    icon: Icon(
                      Iconsax.user_copy,
                      color: _getColor(4, controller.selectedIndex.value),
                    ),
                    label: 'Profile',
                  ),
                ],
                currentIndex: controller.selectedIndex.value,
                onTap: controller.onItemTapped,
                showSelectedLabels: true,
                showUnselectedLabels: true,
                selectedLabelStyle:
                    const TextStyle(fontWeight: FontWeight.w600),
                selectedItemColor: Colors.black,
                selectedFontSize: width * 0.035,
                selectedIconTheme: IconThemeData(size: width * 0.06),
                unselectedItemColor: AppColor.greyColor,
                unselectedFontSize: width * 0.035,
                unselectedIconTheme: IconThemeData(size: width * 0.065),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Color _getColor(int index, int selectedVal) {
    return selectedVal == index ? AppColor.redColor : AppColor.greyColor;
  }
}
