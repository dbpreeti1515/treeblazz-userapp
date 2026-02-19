import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:get/get.dart';
import 'package:tree_blazz_01/data/models/store_model.dart';
import 'package:tree_blazz_01/features/shop/stores/controller/store_controller.dart';
import 'package:tree_blazz_01/utils/comman/image/app_cache_image.dart';
import 'package:tree_blazz_01/utils/comman/my_text.dart';
import 'package:tree_blazz_01/utils/comman/widgets/no_item_found.dart';
import 'package:tree_blazz_01/utils/constant/app_colors.dart';
import 'package:tree_blazz_01/utils/extensions/extensions.dart';

import 'package:tree_blazz_01/features/static/navigation%20menu/controller/navigation_menu_controller.dart';

class HomePopularStore extends StatelessWidget {
  const HomePopularStore({super.key});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    final controller = Get.put(StoreController());
    final navController = Get.find<NavigationMenuController>();

    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            MyTextSansPro(
              text: "Popular Stores",
              fontSize: width * 0.045,
              fontWeight: FontWeight.w600,
            ),
            GestureDetector(
              onTap: () {
                navController.onItemTapped(1);
              },
              child: MyTextPoppines(
                text: "See All",
                fontSize: width * 0.03,
              ),
            ),
          ],
        ),
        SizedBox(height: height * 0.01),
        Obx(
          () {
            if (controller.isLoading.value) {
              return const Center(child: CircularProgressIndicator());
            } else if (controller.stores.isEmpty) {
              return NoItemsFound(
                spacing: height * 0.02,
                imgSize: width * 0.2,
                spacingBWItems: height * 0.02,
                title: "No Stores Found",
                subTitle: "",
                onTap: () => controller.fetchStores(),
              );
            } else {
              // Use filteredStores if you want to respect search/filter,
              // but for "Popular" (which we might interpret as 'nearest' or specific list),
              // using 'filteredStores' which is sorted by distance in controller is good.
              // However, controller.filteredStores might be empty initially if not set?
              // Controller sets filteredStores = stores on fetch.

              final storesToShow = controller.filteredStores.take(5).toList();

              return ListView.builder(
                padding: EdgeInsets.zero,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: storesToShow.length,
                itemBuilder: (context, index) {
                  return PopularStoreCard(
                    store: storesToShow[index],
                    onTap: () =>
                        controller.showStoreDetails(storesToShow[index]),
                  );
                },
              );
            }
          },
        )
      ],
    );
  }
}

class PopularStoreCard extends StatelessWidget {
  final StoreModel store;
  final VoidCallback onTap;
  const PopularStoreCard({super.key, required this.store, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: EdgeInsets.symmetric(
          vertical: height * 0.008,
          horizontal: width * 0.015,
        ),
        padding: EdgeInsets.symmetric(
          vertical: height * 0.015,
          horizontal: width * 0.02, // Reduced horizontal padding slightly
        ),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(width * 0.03),
          color: AppColor
              .white, // Changed to white to match popular products style usually
          border: Border.all(
            width: 0.6,
            color: AppColor.greyColor.withOpacity(0.3),
          ),
          // boxShadow: [
          //   BoxShadow(
          //     offset: const Offset(2, 2),
          //     blurRadius: 5,
          //     spreadRadius: 1,
          //     color: AppColor.black.withOpacity(0.05),
          //   ),
          // ],
        ),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(width * 0.02),
              child: AppCacheImage(
                width: width * 0.20, // Slightly smaller than StoreCard
                height: width * 0.20,
                image: store.storeImages.isNotEmpty ? store.storeImages[0] : "",
                isNetworkImage: store.storeImages.isNotEmpty,
                fit: BoxFit.cover,
              ),
            ),
            SizedBox(width: width * 0.03),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  MyTextPoppines(
                    text: store.storeName,
                    color: AppColor.black,
                    fontSize: width * 0.038,
                    maxLines: 1,
                    fontWeight: FontWeight.w600,
                  ),
                  SizedBox(height: height * 0.005),
                  if (store.address.isNotEmpty)
                    MyTextPoppines(
                      text: store.address[0].address,
                      color: AppColor.greyColor,
                      fontSize: width * 0.03,
                      maxLines: 2,
                      fontWeight: FontWeight.w500,
                    ),
                  SizedBox(height: height * 0.005),
                  RatingBarIndicator(
                    rating: store.averageRating,
                    itemBuilder: (context, index) => const Icon(
                      Icons.star,
                      color: Colors.amber,
                    ),
                    itemCount: 5,
                    itemSize: width * 0.035,
                  ),
                ],
              ),
            ),
            Icon(
              CupertinoIcons.chevron_right,
              size: width * 0.05,
              color: AppColor.greyColor,
            ),
          ],
        ),
      ),
    );
  }
}
