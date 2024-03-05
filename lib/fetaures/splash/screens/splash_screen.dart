import 'package:flutter/material.dart';
import 'package:tree_blazz_01/fetaures/splash/screens/splash_screen_01.dart';
import 'package:tree_blazz_01/fetaures/splash/screens/splash_screen_02.dart';
import 'package:tree_blazz_01/fetaures/splash/screens/splash_screen_03.dart';

import '../../../res/comman/my_text.dart';

class SplashScreen extends StatefulWidget {
  static const String routeName = '/splash';
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late final TabController _tabController;
  int index = 0;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(
      length: screens.length,
      initialIndex: index,
      vsync: this,
    );

    // Add a listener to the tab controller to update the index when the user slides
    _tabController.addListener(() {
      setState(() {
        index = _tabController.index;
      });
    });
  }

  @override
  void dispose() {
    super.dispose();
    _tabController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;

    return Scaffold(
      body: Stack(
        alignment: Alignment.center,
        children: [
          TabBarView(
            controller: _tabController,
            children: screens,
          ),
          Positioned(
            bottom: height * 0.05,
            child: InkWell(
              onTap: () {
                setState(() {
                  index = 0;
                  _tabController.animateTo(index);
                });
              },
              child: TabPageSelector(
                controller: _tabController,
                selectedColor: Colors.black,
                borderStyle: BorderStyle.solid,
                indicatorSize: index == 0 ? 0.1 : 19,
              ),
            ),
          ),
          index != 2
              ? Positioned(
                  top: 50,
                  right: 10,
                  child: InkWell(
                    onTap: () => Navigator.pushNamed(context, "/signin"),
                    child: const MyTextPoppines(
                      text: "Skip",
                      color: Colors.black,
                      fontSize: 20,
                    ),
                  ),
                )
              : Positioned(
                  top: 50,
                  right: 10,
                  child: InkWell(
                    onTap: () => Navigator.pushNamed(context, "/signin"),
                    child: const MyTextPoppines(
                      text: "Next",
                      fontWeight: FontWeight.w600,
                      color: Colors.black,
                      fontSize: 20,
                    ),
                  ),
                ),
        ],
      ),
    );
  }
}

List<Widget> screens = const [
  SplashScreen01(),
  SplashScreen02(),
  SplashScreen03()
];
