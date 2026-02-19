import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tree_blazz_01/features/shop/stores/controller/store_controller.dart';
import 'package:tree_blazz_01/utils/comman/my_text.dart';
import 'package:tree_blazz_01/utils/comman/image/app_cache_image.dart';
import 'package:tree_blazz_01/utils/constant/app_colors.dart';

class FeaturedStoreListView extends StatelessWidget {
  const FeaturedStoreListView({super.key});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    final controller = Get.put(StoreController());
    final stores = controller.stores;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(height: height * 0.02),
        MyTextPoppines(
          text: "Featured Shops",
          fontSize: width * 0.04,
          fontWeight: FontWeight.w600,
        ),
        SizedBox(height: height * 0.025),
        Obx(
          () {
            return SizedBox(
              width: width,
              height: height * 0.12,
              child: ListView.builder(
                padding: EdgeInsets.zero,
                scrollDirection: Axis.horizontal,
                physics: const BouncingScrollPhysics(),
                itemCount: stores.length,
                itemBuilder: (context, index) {
                  final store = stores[index];
                  // final isLoading = controller.activeIndex == index &&
                  //     controller.isLoading.value;
                  return Padding(
                    padding: EdgeInsets.only(right: width * 0.03),
                    child: FeaturedStoreCard(
                      shopName: store.storeName,
                      image: store.profilePicture,
                      onTap: () => controller.showStoreDetails(store),
                    ),
                  );
                },
              ),
            );
          },
        )
      ],
    );
  }
}

class FeaturedStoreCard extends StatelessWidget {
  final String shopName;
  final String image;
  final VoidCallback onTap;
  const FeaturedStoreCard({
    super.key,
    required this.shopName,
    required this.image,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Container(
            width: width * 0.18,
            height: height * 0.085,
            padding: EdgeInsets.all(width * 0.015),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(200),
              border: Border.all(
                color: AppColor.redColor.withValues(alpha: 0.8),
                width: 2,
              ),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(200),
              child: AppCacheImage(
                image: image,
                isNetworkImage: true,
              ),
            ),
          ),
          SizedBox(height: height * 0.01),
          SizedBox(
            width: width * 0.2,
            child: MyTextSansPro(
              text: shopName,
              fontSize: width * 0.035,
              fontWeight: FontWeight.w700,
              maxLines: 1,
              textAlign: TextAlign.center,
            ),
          )
        ],
      ),
    );
  }
}
