import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tree_blazz_01/features/shop/stores/controller/store_tabbar_controller.dart';
import 'package:tree_blazz_01/utils/comman/my_text.dart';
import 'package:tree_blazz_01/utils/comman/product%20card/horizontal_product_card.dart';
import 'package:tree_blazz_01/utils/comman/widgets/no_item_found.dart';
import 'package:tree_blazz_01/utils/constant/app_colors.dart';
import 'package:tree_blazz_01/utils/helper/fading_listview.dart';

class StoreTabBar extends StatelessWidget {
  const StoreTabBar({super.key});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    final controller = Get.put(StoreTabBarController());
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: width * 0.02),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // -- Category TabBar
          Obx(
            () {
              final current = controller.tabIndex.value;
              return SizedBox(
                height: height * 0.06,
                child: ListView.builder(
                  shrinkWrap: true,
                  scrollDirection: Axis.horizontal,
                  physics: const BouncingScrollPhysics(),
                  itemCount: controller.categories.length,
                  itemBuilder: (_, index) {
                    return Column(
                      children: [
                        GestureDetector(
                          onTap: () => controller.changeTabIndex(index),
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 300),
                            margin: const EdgeInsets.all(5),
                            padding: EdgeInsets.symmetric(
                              vertical: height * 0.01,
                              horizontal: width * 0.05,
                            ),
                            decoration: BoxDecoration(
                              // color: current == index
                              //     ? const Color.fromARGB(255, 253, 15, 43)
                              //     : AppColor.containerGreyBorder,
                              border: Border.all(
                                color: current == index
                                    ? const Color.fromARGB(255, 253, 15, 43)
                                    : AppColor.greyColor.withValues(alpha: 0.6),
                              ),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Center(
                              child: MyTextPoppines(
                                text: controller.categories[index].name,
                                fontSize: width * 0.034,
                                fontWeight: FontWeight.bold,
                                color: current == index
                                    ? AppColor.redColor
                                    : Colors.black.withValues(alpha: 0.6),
                              ),
                            ),
                          ),
                        ),
                      ],
                    );
                  },
                ),
              );
            },
          ),
          // -- Product Lising
          Obx(() {
            final pageController = controller.pageController;
            // -- Loading State
            if (controller.isProductLoading.value) {
              return const Center(
                child: Padding(
                  padding: EdgeInsets.only(top: 140),
                  child: CircularProgressIndicator(
                    color: AppColor.redColor,
                  ),
                ),
              );
            }
            // -- Empty State
            else if (controller.filteredProducts.isEmpty) {
              return Column(
                children: [
                  NoItemsFound(
                    spacing: height * 0.1,
                    imgSize: height * 0.2,
                    title: "No Products found in this category",
                    subTitle: "Please check back later for more products",
                  ),
                  SizedBox(height: height * 0.15),
                ],
              );
            }
            // -- Product List
            else {
              return SizedBox(
                height: height * 0.8,
                child: PageView.builder(
                  itemCount: controller.categories.length,
                  controller: pageController,
                  physics: const NeverScrollableScrollPhysics(),
                  itemBuilder: (context, index) {
                    return FadingListView(
                      child: ListView.builder(
                        shrinkWrap: true,
                        itemCount: controller.filteredProducts.length,
                        physics: const BouncingScrollPhysics(),
                        itemBuilder: (context, index) {
                          return HorizontalProductCard(
                            backgorundColor: AppColor.white,
                            product: controller.filteredProducts[index],
                          );
                        },
                      ),
                    );
                  },
                ),
              );
            }
          }),
        ],
      ),
    );
  }
}
