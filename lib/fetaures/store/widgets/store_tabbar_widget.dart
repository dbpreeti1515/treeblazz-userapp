import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:tree_blazz_01/res/comman/app_colors.dart';
import 'store_product_card_widget.dart';

class StoreTabBar extends StatefulWidget {
  const StoreTabBar({super.key});

  @override
  State<StoreTabBar> createState() => _StoreTabBarState();
}

class _StoreTabBarState extends State<StoreTabBar> {
  /// List of Tab Bar Item
  List<String> items = [
    "Home",
    "Explore",
    "Search",
    "Feed",
  ];

  /// List of body icon
  List<IconData> icons = [
    Icons.home,
    Icons.explore,
    Icons.search,
    Icons.feed,
  ];
  int current = 0;
  PageController pageController = PageController();
  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    return Padding(
      padding: EdgeInsets.only(
        top: height * 0.01,
        left: width * 0.04,
        right: width * 0.04,
      ),
      child: Column(
        children: [
          /// Tab Bar
          SizedBox(
            width: double.infinity,
            height: height * 0.07,
            child: ListView.builder(
              physics: const BouncingScrollPhysics(),
              itemCount: items.length,
              scrollDirection: Axis.horizontal,
              itemBuilder: (ctx, index) {
                return Column(
                  children: [
                    GestureDetector(
                      onTap: () {
                        setState(() {
                          current = index;
                        });
                        pageController.animateToPage(
                          current,
                          duration: const Duration(milliseconds: 200),
                          curve: Curves.ease,
                        );
                      },
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 300),
                        margin: const EdgeInsets.all(5),
                        width: width * 0.3,
                        height: height * 0.05,
                        decoration: BoxDecoration(
                          color: current == index
                              ? AppColor.redColor
                              : const Color.fromARGB(255, 221, 221, 221),
                          borderRadius: BorderRadius.circular(7),
                        ),
                        child: Center(
                          child: Text(
                            items[index],
                            style: GoogleFonts.ubuntu(
                              fontWeight: FontWeight.w500,
                              color: current == index
                                  ? Colors.white
                                  : Colors.black,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                );
              },
            ),
          ),

          /// MAIN BODY
          Expanded(
            child: PageView.builder(
              itemCount: icons.length,
              controller: pageController,
              physics: const NeverScrollableScrollPhysics(),
              itemBuilder: (context, index) {
                return ListView.builder(
                  itemCount: 5,
                  itemBuilder: (context, index) {
                    return const StoreProductCard();
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
