import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:get/get.dart';
import 'package:tree_blazz_01/data/models/store_model.dart';
import 'package:tree_blazz_01/utils/comman/my_appbar.dart';
import 'package:tree_blazz_01/utils/comman/widgets/app_circular_image.dart';
import 'package:tree_blazz_01/utils/constant/app_colors.dart';

import '../../../../../../utils/comman/my_text.dart';
import '../widgets/store_rating_bar.dart';
import '../widgets/store_tabbar_widget.dart';

class StoreDetailScreen extends StatelessWidget {
  static const String routeName = '/storeDetails';
  final StoreModel store;

  const StoreDetailScreen({super.key, required this.store});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    return Scaffold(
      appBar: MyAppBar(
        text: "Store Deatil",
        onBack: () => Get.offAll(() => Get.back()),
      ),
      body: Column(
        children: [
          SizedBox(height: height * 0.02),
          // -- Store Details
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SizedBox(width: width * 0.04),
              AppCircularImage(
                width: width * 0.07,
                image: store.profilePicture,
                isNetworkImage: store.profilePicture.isNotEmpty,
              ),
              SizedBox(width: width * 0.06),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(
                    width: width * 0.75,
                    child: MyTextPoppines(
                      text: store.storeName,
                      fontSize: width * 0.04,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  SizedBox(height: height * 0.006),
                  SizedBox(
                    width: width * 0.75,
                    child: MyTextPoppines(
                      text: store.storeName,
                      fontSize: width * 0.028,
                      color: AppColor.greyColor,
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
              )
            ],
          ),
          SizedBox(height: height * 0.03),
          Expanded(
            child: Container(
              color: const Color.fromARGB(255, 240, 243, 248),
              child: const StoreTabBar(),
            ),
          )
        ],
      ),
    );
  }
}
