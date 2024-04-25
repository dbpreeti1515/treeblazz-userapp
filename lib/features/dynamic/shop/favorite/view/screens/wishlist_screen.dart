import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tree_blazz_01/features/dynamic/shop/favorite/controller/favorite_controller.dart';
import 'package:tree_blazz_01/features/dynamic/shop/favorite/view/widgets/favorite_item_card.dart';
import 'package:tree_blazz_01/utils/comman/my_appbar.dart';
import 'package:tree_blazz_01/utils/comman/my_text.dart';
import 'package:tree_blazz_01/utils/comman/shimmer/app_shimmer_effect.dart';
import 'package:tree_blazz_01/utils/constant/app_colors.dart';
import 'package:tree_blazz_01/utils/constant/app_images.dart';
import 'package:tree_blazz_01/utils/helper/cloud_helper_functions.dart';

class FavoritesScreen extends StatelessWidget {
  static const String routeName = '/favorite';
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final height = MediaQuery.sizeOf(context).height;
    final controller = Get.put(FavoriteController());
    return Scaffold(
      appBar: const MyAppBar(text: "Favorites"),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: width * 0.045),
          child: Column(
            children: [
              Obx(
                () => FutureBuilder(
                  future: controller.fetchProducts(),
                  builder: (context, snapshot) {
                    final emptyWidget = Column(
                      children: [
                        SizedBox(height: height * 0.18),
                        Image.asset(
                          AppImages.emptyBox,
                          height: height * 0.36,
                          width: width,
                        ),
                        SizedBox(height: height * 0.02),
                        MyTextPoppines(
                          text: "Whoops! Whishlist is Empty",
                          fontSize: width * 0.032,
                          fontWeight: FontWeight.w600,
                        ),
                        SizedBox(height: height * 0.01),
                        MyTextPoppines(
                          text: "Lets add some products",
                          fontSize: width * 0.028,
                          fontWeight: FontWeight.w500,
                          color: AppColor.black.withOpacity(0.6),
                          textAlign: TextAlign.center,
                          height: 1.5,
                        ),
                      ],
                    );
                    // final emptyWidget = AnimationLoaderWidget(
                    //   text: "Whoops! Whishlist is Empty..",
                    //   animation: AppImages.paperPlaneAnimation,
                    //   showAction: true,
                    //   actionText: "Lets add some",
                    //   onActionTapped: () =>
                    //       Get.off(() => const NavigationMenu()),
                    // );
                    final loader = ListView.builder(
                      shrinkWrap: true,
                      itemCount: 8,
                      itemBuilder: (context, index) {
                        return Padding(
                          padding:
                              EdgeInsets.symmetric(vertical: height * 0.01),
                          child: AppShimerEffect(
                              width: width, height: height * 0.12),
                        );
                      },
                    );
                    final widget =
                        AppCloudHelperFunctions.checkMultiRecordState(
                      snapshot: snapshot,
                      loader: loader,
                      nothingFound: emptyWidget,
                    );
                    if (widget != null) return widget;
                    final product = snapshot.data!;
                    return ListView.builder(
                      shrinkWrap: true,
                      itemCount: product.length,
                      itemBuilder: (context, index) {
                        return FavoriteItemCard(
                          product: product[index],
                        );
                      },
                    );
                  },
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
