import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:get/get.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:tree_blazz_01/data/models/store_model.dart';
import 'package:tree_blazz_01/features/personalization/address/controller/address_controller.dart';
import 'package:tree_blazz_01/utils/comman/image/app_circular_image.dart';
import 'package:tree_blazz_01/utils/constant/app_colors.dart';
import 'package:tree_blazz_01/utils/constant/app_images.dart';

import '../../../../../utils/comman/my_text.dart';
import '../../controller/store_tabbar_controller.dart';
import '../widgets/store_tabbar_widget.dart';

class StoreDetailScreen extends StatelessWidget {
  static const String routeName = '/storeDetails';
  final StoreModel store;

  const StoreDetailScreen({super.key, required this.store});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    final storeTabBarController = Get.put(StoreTabBarController());

    SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.light,
    ));

    return Scaffold(
      body: RefreshIndicator(
        color: Colors.black,
        backgroundColor: AppColor.white,
        onRefresh: () async {
          storeTabBarController.fetchProducts();
          storeTabBarController.fetchCategories();
          storeTabBarController.filterProductsByCategory("All");
          storeTabBarController.changeTabIndex(0);
        },
        child: SingleChildScrollView(
          child: Column(
            children: [
              // -- Store Details

              StoreProfileDetaileCard(store: store),
              SizedBox(height: height * 0.03),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Flexible(flex: 1, child: Divider()),
                  Flexible(
                    flex: 3,
                    child: MyTextPoppines(
                      text: "    MENU    ",
                      fontSize: width * 0.03,
                      color: Colors.black.withValues(alpha: 0.8),
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const Flexible(flex: 1, child: Divider()),
                ],
              ),
              SizedBox(height: height * 0.02),
              const StoreTabBar(),
            ],
          ),
        ),
      ),
    );
  }
}

class StoreProfileDetaileCard extends StatelessWidget {
  const StoreProfileDetaileCard({
    super.key,
    required this.store,
  });

  final StoreModel store;

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    final addressController = Get.put(AddressController());
    return Container(
      width: width,
      height: height * 0.54,
      decoration: BoxDecoration(
        color: AppColor.greyColor.withValues(alpha: 0.2),
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(width * 0.08),
          bottomRight: Radius.circular(width * 0.08),
        ),
        image: DecorationImage(
          image: NetworkImage(
            store.storeImages[0],
          ),
          onError: (exception, stackTrace) => const AssetImage(
            AppImages.imageNotFound,
          ),
          fit: BoxFit.cover,
          filterQuality: FilterQuality.high,
        ),
      ),
      child: Column(
        children: [
          SizedBox(height: height * 0.02),
          // App Bar
          Padding(
            padding: EdgeInsets.symmetric(
              horizontal: width * 0.04,
              vertical: height * 0.02,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                InkWell(
                  onTap: () => Get.back(),
                  child: Container(
                    width: width * 0.09,
                    height: height * 0.05,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(width * 0.01),
                      color: AppColor.lightBlue,
                    ),
                    child: Icon(
                      Icons.arrow_back_ios_new,
                      color: AppColor.darkBlue,
                      size: width / 22,
                    ),
                  ),
                ),
                Container(
                  width: width * 0.14,
                  height: width * 0.14,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: AppColor.white,
                    border: Border.all(
                      width: 3,
                      color: AppColor.white,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: AppColor.white.withValues(alpha: 0.8),
                        spreadRadius: 5,
                        blurRadius: 20,
                      ),
                    ],
                  ),
                  child: AppCircularImage(
                    image: store.profilePicture,
                    isNetworkImage: store.profilePicture.isNotEmpty,
                  ),
                ),
                // CircleAvatar(
                //   radius: width * 0.07,
                //   backgroundColor: AppColor.greyColor,
                //   backgroundImage: NetworkImage(store.profilePicture),
                // ),
                CircleAvatar(
                  radius: width * 0.05,
                  backgroundColor: AppColor.transparent,
                ),
              ],
            ),
          ),
          // Store Card
          Container(
            width: width,
            margin: EdgeInsets.symmetric(horizontal: width * 0.045),
            padding: EdgeInsets.symmetric(
              vertical: height * 0.02,
              horizontal: width * 0.04,
            ),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(width * 0.055),
              color: AppColor.white,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // -- AppLogo
                Image.asset(
                  AppImages.appLogo,
                  width: width * 0.3,
                ),
                SizedBox(height: height * 0.005),
                // -- Store Name
                SizedBox(
                  width: width * 0.75,
                  child: MyTextPoppines(
                    text: store.storeName,
                    fontSize: width * 0.036,
                    fontWeight: FontWeight.bold,
                    maxLines: 2,
                    height: 1.5,
                  ),
                ),
                // -- Store Rating
                SizedBox(height: height * 0.01),
                Row(
                  children: [
                    CircleAvatar(
                      radius: width * 0.022,
                      backgroundColor: const Color.fromARGB(255, 2, 112, 48),
                      child: Center(
                        child: Icon(
                          Icons.star,
                          color: AppColor.white,
                          size: width * 0.03,
                        ),
                      ),
                    ),
                    SizedBox(width: width * 0.02),
                    RatingBarIndicator(
                      itemBuilder: (context, index) {
                        return const Icon(
                          Icons.star,
                          color: Colors.amber,
                        );
                      },
                      itemCount: 5,
                      itemSize: width * 0.036,
                      rating: 4.5,
                    ),
                    SizedBox(width: width * 0.02),
                    MyTextPoppines(
                      text: "(5k+ ratings)",
                      fontSize: width * 0.028,
                      fontWeight: FontWeight.w600,
                    ),
                  ],
                ),
                // -- Store Address
                SizedBox(height: height * 0.02),
                Row(
                  children: [
                    Column(
                      children: [
                        CircleAvatar(
                          radius: width * 0.012,
                          backgroundColor:
                              AppColor.greyColor.withValues(alpha: 0.6),
                        ),
                        Container(
                          height: height * 0.05,
                          width: width * 0.002,
                          color: AppColor.greyColor,
                        ),
                        CircleAvatar(
                          radius: width * 0.012,
                          backgroundColor:
                              AppColor.greyColor.withValues(alpha: 0.6),
                        ),
                      ],
                    ),
                    SizedBox(width: width * 0.03),
                    Column(
                      children: [
                        // -- Your Address
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            MyTextPoppines(
                              text: "Your Address",
                              fontSize: width * 0.03,
                              fontWeight: FontWeight.bold,
                            ),
                            SizedBox(height: height * 0.005),
                            SizedBox(
                              width: width * 0.75,
                              child: MyTextPoppines(
                                text: addressController
                                    .selectedAddressModel.value.address,
                                color: AppColor.greyColor,
                                fontSize: width * 0.03,
                                fontWeight: FontWeight.w500,
                                maxLines: 1,
                                height: 1.5,
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: height * 0.02),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            MyTextPoppines(
                              text: "Outlet Address",
                              fontSize: width * 0.03,
                              fontWeight: FontWeight.bold,
                            ),
                            SizedBox(height: height * 0.005),
                            SizedBox(
                              width: width * 0.75,
                              child: MyTextPoppines(
                                text: store.address[0].address,
                                color: AppColor.greyColor,
                                fontSize: width * 0.03,
                                fontWeight: FontWeight.w500,
                                maxLines: 1,
                                height: 1.5,
                              ),
                            ),
                          ],
                        ),
                      ],
                    )
                  ],
                ),
                SizedBox(height: height * 0.02),
                const Divider(),
                SizedBox(height: height * 0.005),
                // -- Contact Details
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Icon(
                          Iconsax.direct_copy,
                          size: width * 0.04,
                          color: AppColor.greyColor,
                        ),
                        SizedBox(width: width * 0.02),
                        SizedBox(
                          width: width * 0.45,
                          child: MyTextPoppines(
                            text: store.email,
                            fontSize: width * 0.03,
                            fontWeight: FontWeight.w500,
                            color: AppColor.greyColor,
                            maxLines: 1,
                          ),
                        ),
                      ],
                    ),
                    Row(
                      children: [
                        Icon(
                          Iconsax.call_copy,
                          size: width * 0.04,
                          color: AppColor.greyColor,
                        ),
                        SizedBox(width: width * 0.02),
                        MyTextPoppines(
                          text: store.mobile,
                          fontSize: width * 0.03,
                          fontWeight: FontWeight.w500,
                          color: AppColor.greyColor,
                        ),
                      ],
                    ),
                  ],
                ),
                SizedBox(height: height * 0.005),
                const Divider()
              ],
            ),
          )
        ],
      ),
    );
  }
}
