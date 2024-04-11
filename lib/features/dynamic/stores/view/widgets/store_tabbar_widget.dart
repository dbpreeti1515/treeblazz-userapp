import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:tree_blazz_01/utils/constant/app_colors.dart';
import 'store_product_card_widget.dart';

class StoreTabBar extends StatefulWidget {
  const StoreTabBar({super.key});

  @override
  State<StoreTabBar> createState() => _StoreTabBarState();
}

class _StoreTabBarState extends State<StoreTabBar> {
  int current = 0;
  PageController pageController = PageController();

  /// List of Tab Bar Item
  List<String> items = [
    "Featured",
    "Pipes",
    "Bong",
    "Vap",
  ];

  /// List of body icon
  List<IconData> icons = [
    Icons.home,
    Icons.explore,
    Icons.search,
    Icons.feed,
  ];

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    return Padding(
      padding: EdgeInsets.symmetric(
        vertical: height * 0.02,
        horizontal: width * 0.02,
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
                        setState(() => current = index);
                        pageController.animateToPage(
                          current,
                          duration: const Duration(milliseconds: 200),
                          curve: Curves.ease,
                        );
                      },
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 300),
                        margin: const EdgeInsets.all(5),
                        padding: EdgeInsets.symmetric(
                            vertical: height * 0.01, horizontal: width * 0.05),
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
                              fontSize: width * 0.042,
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
          SizedBox(height: height * 0.015),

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
