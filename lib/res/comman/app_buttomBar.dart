import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:tree_blazz_01/fetaures/all%20store/screens/all_store_screen.dart';
import 'package:tree_blazz_01/fetaures/cart/screens/cart_screen.dart';
import 'package:tree_blazz_01/fetaures/home/screens/home_screen.dart';
import 'package:tree_blazz_01/fetaures/orders/screens/orders_screen.dart';
import 'package:tree_blazz_01/fetaures/user%20profile/screens/profile_screen.dart';
import 'package:tree_blazz_01/fetaures/stores/screens/store_screen.dart';
import 'package:tree_blazz_01/res/comman/app_colors.dart';

class AppBottomBar extends StatefulWidget {
  final int? selectedIndex;
  static const String routeName = '/bottomBar';
  const AppBottomBar({super.key, this.selectedIndex});

  @override
  State<AppBottomBar> createState() => _AppBottomBarState();
}

class _AppBottomBarState extends State<AppBottomBar> {
  late int _selectedIndex;
  @override
  void initState() {
    _selectedIndex = widget.selectedIndex ?? 0;
    _pageController = PageController(initialPage: _selectedIndex);
    super.initState();
  }

  PageController _pageController = PageController();

  List<Widget> pages = [
    const HomeScreen(),
    const AllStoreScreen(),
    const OrdersScreen(),
    const CartScreen(),
    const ProfileScreen(),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
      _pageController.animateToPage(
        index,
        duration: const Duration(milliseconds: 200),
        curve: Curves.easeInOut,
      );
    });
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    return Scaffold(
      body: PageView(
        physics: const NeverScrollableScrollPhysics(), // Disable swiping
        controller: _pageController,
        onPageChanged: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        children: pages,
      ),
      bottomNavigationBar: Container(
        padding: EdgeInsets.symmetric(
          vertical: height * 0.008,
          horizontal: width * 0.01,
        ),
        decoration: BoxDecoration(
          boxShadow: [
            BoxShadow(
              color: AppColor.greyColor.withOpacity(0.6),
              spreadRadius: 2,
              blurRadius: 10,
              offset: const Offset(0, 2), // changes position of shadow
            ),
          ],
          color: AppColor.white,
        ),
        child: BottomNavigationBar(
          elevation: 0.0,
          items: <BottomNavigationBarItem>[
            BottomNavigationBarItem(
              icon: Icon(
                CupertinoIcons.home,
                color: _getColor(0),
              ),
              label: 'Home',
            ),
            BottomNavigationBarItem(
              icon: Icon(
                CupertinoIcons.building_2_fill,
                color: _getColor(1),
              ),
              label: 'Store',
            ),
            BottomNavigationBarItem(
              icon: Icon(
                Icons.receipt,
                color: _getColor(2),
              ),
              label: 'Order',
            ),
            BottomNavigationBarItem(
              icon: Icon(
                CupertinoIcons.shopping_cart,
                color: _getColor(3),
              ),
              label: 'Cart',
            ),
            BottomNavigationBarItem(
              icon: Icon(
                CupertinoIcons.person,
                color: _getColor(4),
              ),
              label: 'Profile',
            ),
          ],
          currentIndex: _selectedIndex,
          onTap: _onItemTapped,
          // Ensure labels are always displayed

          showSelectedLabels: true,
          showUnselectedLabels: true,
          selectedLabelStyle: const TextStyle(fontWeight: FontWeight.w600),
          selectedItemColor: Colors.black,
          selectedFontSize: width * 0.035,
          selectedIconTheme: IconThemeData(size: width * 0.075),
          unselectedItemColor: AppColor.greyColor,
          unselectedFontSize: width * 0.035,
          unselectedIconTheme: IconThemeData(size: width * 0.075),
        ),
      ),
    );
  }

  Color _getColor(int index) {
    return _selectedIndex == index ? AppColor.redColor : AppColor.greyColor;
  }
}
