import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:get/get.dart';
import 'package:tree_blazz_01/data/models/store_model.dart';
import 'package:tree_blazz_01/features/shop/search/widget/search_textfeild.dart';
import 'package:tree_blazz_01/features/shop/stores/controller/store_controller.dart';
import 'package:tree_blazz_01/features/shop/stores/view/screens/store_screen.dart';
import 'package:tree_blazz_01/utils/comman/my_appbar.dart';
import 'package:tree_blazz_01/utils/comman/image/app_cache_image.dart';
import 'package:tree_blazz_01/utils/constant/app_colors.dart';
import 'package:tree_blazz_01/utils/constant/app_images.dart';
import 'package:tree_blazz_01/utils/comman/my_text.dart';
import 'package:tree_blazz_01/utils/extensions/extensions.dart';

class AllStoreScreen extends StatelessWidget {
  static const String routeName = '/allStore';
  const AllStoreScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    final controller = Get.put(StoreController());
    final storeController = TextEditingController();
    return Scaffold(
      backgroundColor: AppColor.white,
      appBar: const MyAppBarWithoutButton(text: "All Stores"),
      body: RefreshIndicator(
        color: Colors.black,
        backgroundColor: AppColor.white,
        onRefresh: () async {
          controller.fetchStores();
        },
        child: Column(
          children: [
            // Stack(
            //   children: [
            //     Container(
            //       width: width,
            //       height: height * 0.15,
            //       color: const Color.fromARGB(255, 241, 54, 76),
            //     ),
            //     Positioned(
            //       bottom: 20,
            //       right: 140,
            //       child: MyTextPoppines(
            //         text: "All Store",
            //         fontSize: width * 0.07,
            //         color: AppColor.white,
            //         fontWeight: FontWeight.w600,
            //       ),
            //     ),
            //     Positioned(
            //       top: 35,
            //       right: 20,
            //       child: PopupMenuButton(
            //         icon: Icon(
            //           Icons.more_vert,
            //           size: width * 0.06,
            //           color: AppColor.white,
            //         ),
            //         itemBuilder: (BuildContext context) {
            //           return <PopupMenuEntry>[
            //             const PopupMenuItem(
            //               value: 'filter',
            //               child: Text('Filter Stores'),
            //             ),
            //             const PopupMenuItem(
            //               value: 'distance',
            //               child: Text('By Distance'),
            //             ),
            //             const PopupMenuItem(
            //               value: 'rating',
            //               child: Text('By Rating'),
            //             ),
            //           ];
            //         },
            //         onSelected: (value) {
            //           if (value == 'filter') {
            //             // Handle filter action here
            //             // For example, show a dialog or navigate to a filter screen
            //             // For now, let's just print a message
            //             //print('Filter Stores');
            //           }
            //         },
            //       ),
            //     ),
            //   ],
            // ),

            Padding(
              padding: EdgeInsets.symmetric(
                horizontal: width * 0.045,
                vertical: height * 0.02,
              ),
              child: SearchTextFeild(
                controller: storeController,
                heading: "Search Store",
                onChanged: (value) {
                  controller.searchStoresByName(value);
                },
                borderColor: Colors.transparent,
              ),
            ),
            Obx(
              () {
                if (controller.isLoading.value) {
                  return const Center(child: CircularProgressIndicator());
                } else {
                  if (controller.filteredStores.isEmpty) {
                    return Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          SizedBox(height: height * 0.16),
                          Image.asset(
                            AppImages.emptyStore,
                            height: height * 0.12,
                            width: width,
                          ),
                          SizedBox(height: height * 0.02),
                          MyTextPoppines(
                            text: "No Store Found",
                            fontSize: width * 0.032,
                            fontWeight: FontWeight.w600,
                            color: AppColor.black,
                          ),
                          SizedBox(height: height * 0.008),
                          SizedBox(
                            width: width * 0.8,
                            child: MyTextPoppines(
                              text:
                                  "At the moment there are no stores found. Please check back later.",
                              fontSize: width * 0.028,
                              fontWeight: FontWeight.w500,
                              color: AppColor.black.withOpacity(0.6),
                              textAlign: TextAlign.center,
                              height: 1.5,
                            ),
                          ),
                        ],
                      ),
                    );
                  } else {
                    return Expanded(
                      child: ListView.builder(
                        padding: EdgeInsets.zero,
                        itemCount: controller.filteredStores.length,
                        itemBuilder: (context, index) {
                          return StoreCard(
                            store: controller.filteredStores[index],
                            onTap: () => controller.showStoreDetails(
                              controller.filteredStores[index],
                            ),
                          );
                        },
                      ),
                    );
                  }
                }
              },
            )
          ],
        ),
      ),
    );
  }
}

class StoreCard extends StatelessWidget {
  final StoreModel store;
  final VoidCallback onTap;
  const StoreCard({super.key, required this.store, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: EdgeInsets.symmetric(
          vertical: height * 0.02,
          horizontal: width * 0.05,
        ),
        padding: EdgeInsets.symmetric(
          vertical: height * 0.02,
          horizontal: width * 0.015,
        ),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(width * 0.03),
          color: AppColor.scaffoldBg,
          boxShadow: [
            BoxShadow(
              offset: const Offset(5, 5),
              blurRadius: 10,
              spreadRadius: 3,
              color: AppColor.black.withOpacity(0.09),
            ),
          ],
        ),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(width * 0.02),
              child: AppCacheImage(
                width: width * 0.3,
                height: height * 0.14,
                image: store.storeImages[0],
                isNetworkImage: store.storeImages.isNotEmpty,
              ),
            ),
            SizedBox(width: width * 0.03),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  width: width * 0.45,
                  child: MyTextPoppines(
                    text: store.storeName,
                    color: AppColor.black,
                    fontSize: width * 0.036,
                    maxLines: 2,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                SizedBox(height: height * 0.012),
                SizedBox(
                  width: width * 0.4,
                  child: MyTextPoppines(
                    text: store.address[0].address,
                    color: AppColor.black,
                    fontSize: width * 0.03,
                    maxLines: 2,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                SizedBox(height: height * 0.012),
                RatingBarIndicator(
                  rating: store.averageRating,
                  itemBuilder: (context, index) => const Icon(
                    Icons.star,
                    color: Colors.amber,
                  ),
                  itemCount: 5,
                  itemSize: width * 0.04,
                ),
              ],
            ),
            Icon(
              CupertinoIcons.chevron_right,
              size: width * 0.06,
            ),
          ],
        ),
      ),
    );
  }
}
