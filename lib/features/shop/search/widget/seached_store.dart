import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tree_blazz_01/features/shop/search/controller/search_controller.dart';
import 'package:tree_blazz_01/features/shop/stores/controller/store_controller.dart';
import 'package:tree_blazz_01/utils/comman/my_text.dart';
import 'package:tree_blazz_01/utils/comman/widgets/app_cache_image.dart';
import 'package:tree_blazz_01/utils/constant/app_colors.dart';

class ShowSearchStores extends StatelessWidget {
  const ShowSearchStores({super.key});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    final controller = SearchBarController.instance;
    final storeController = StoreController.instance;
    return Obx(
      () {
        final stores = controller.searchStores;
        if (stores.isNotEmpty) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                height: height * 0.02,
                color: AppColor.scaffoldBg,
              ),
              SizedBox(height: height * 0.02),
              MyTextPoppines(
                text: "Searched Stores",
                fontSize: width * 0.04,
                fontWeight: FontWeight.w600,
              ),
              SizedBox(height: height * 0.025),
              ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: stores.length,
                itemBuilder: (context, index) {
                  final product = stores[index];
                  return Padding(
                    padding: EdgeInsets.only(bottom: height * 0.02),
                    child: Row(
                      children: [
                        Expanded(
                          flex: 1,
                          child: Container(
                            width: width * 0.12,
                            height: width * 0.12,
                            padding: EdgeInsets.all(width * 0.03),
                            decoration: const BoxDecoration(
                              color: AppColor.searchBarBg,
                              shape: BoxShape.circle,
                            ),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(100),
                              child: AppCacheImage(
                                image: product.profilePicture,
                                isNetworkImage: true,
                              ),
                            ),
                          ),
                        ),
                        SizedBox(width: width * 0.04),
                        Expanded(
                          flex: 5,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              MyTextPoppines(
                                text: product.storeName,
                                fontSize: width * 0.032,
                                fontWeight: FontWeight.w600,
                              ),
                              SizedBox(height: height * 0.006),
                              MyTextPoppines(
                                text: product.address[0].address,
                                fontSize: width * 0.024,
                                fontWeight: FontWeight.w500,
                                color: AppColor.redColor,
                                maxLines: 1,
                              ),
                            ],
                          ),
                        ),
                        Expanded(
                          flex: 2,
                          child: IconButton(
                            onPressed: () =>
                                storeController.showStoreDetails(product),
                            icon: Icon(
                              CupertinoIcons.arrow_up_right,
                              size: width * 0.05,
                            ),
                          ),
                        )
                      ],
                    ),
                  );
                },
              ),
              SizedBox(height: height * 0.02),
            ],
          );
        } else {
          return const SizedBox();
        }
      },
    );
  }
}
