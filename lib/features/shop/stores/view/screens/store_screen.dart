import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:get/get.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:tree_blazz_01/controllers/user_controller.dart';
import 'package:tree_blazz_01/data/models/store_model.dart';
import 'package:tree_blazz_01/features/personalization/address/controller/address_controller.dart';
import 'package:tree_blazz_01/features/shop/search/widget/search_textfeild.dart';
import 'package:tree_blazz_01/utils/comman/my_appbar.dart';
import 'package:tree_blazz_01/utils/comman/widgets/app_circular_image.dart';
import 'package:tree_blazz_01/utils/constant/app_colors.dart';
import 'package:tree_blazz_01/utils/constant/app_images.dart';

import '../../../../../utils/comman/my_text.dart';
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
    TextEditingController controller = TextEditingController();
    SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.light,
    ));

    return Scaffold(
      // appBar: MyAppBar(
      //   text: "Store Deatil",
      //   onBack: () => Get.offAll(() => Get.back()),
      // ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // SizedBox(height: height * 0.02),
            // -- Store Details
            StoreProfileDetaileCard(store: store),
            // -- Old Desgin
            // Row(
            //   crossAxisAlignment: CrossAxisAlignment.center,
            //   children: [
            //     SizedBox(width: width * 0.04),
            //     AppCircularImage(
            //       width: width * 0.07,
            //       image: store.profilePicture,
            //       isNetworkImage: store.profilePicture.isNotEmpty,
            //     ),
            //     SizedBox(width: width * 0.06),
            //     Column(
            //       crossAxisAlignment: CrossAxisAlignment.start,
            //       children: [
            //         SizedBox(
            //           width: width * 0.75,
            //           child: MyTextPoppines(
            //             text: store.storeName,
            //             fontSize: width * 0.04,
            //             fontWeight: FontWeight.w600,
            //           ),
            //         ),
            //         SizedBox(height: height * 0.006),
            //         SizedBox(
            //           width: width * 0.75,
            //           child: MyTextPoppines(
            //             text: store.storeName,
            //             fontSize: width * 0.028,
            //             color: AppColor.greyColor,
            //             fontWeight: FontWeight.w500,
            //           ),
            //         ),
            //         SizedBox(height: height * 0.012),
            //         RatingBarIndicator(
            //           rating: store.averageRating,
            //           itemBuilder: (context, index) => const Icon(
            //             Icons.star,
            //             color: Colors.amber,
            //           ),
            //           itemCount: 5,
            //           itemSize: width * 0.04,
            //         ),
            //       ],
            //     )
            //   ],
            // ),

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
                    color: Colors.black.withOpacity(0.8),
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const Flexible(flex: 1, child: Divider()),
              ],
            ),
            // SizedBox(height: height * 0.02),
            // Padding(
            //   padding: EdgeInsets.symmetric(
            //     horizontal: width * 0.04,
            //     vertical: height * 0.01,
            //   ),
            //   child: SizedBox(
            //     height: height * 0.06,
            //     child: SearchTextFeild(
            //       controller: controller,
            //       heading: "Search by Product Name or Category",
            //       borderColor: AppColor.transparent,
            //     ),
            //   ),
            // ),
            SizedBox(height: height * 0.02),
            const StoreTabBar(),
            // Expanded(
            //   child: StoreTabBar(),
            // )
          ],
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
        color: AppColor.greyColor.withOpacity(0.2),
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
                        color: AppColor.white.withOpacity(0.8),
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
                  width: width * 0.2,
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
                      text: "(5k)",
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
                          backgroundColor: AppColor.greyColor.withOpacity(0.6),
                        ),
                        Container(
                          height: height * 0.05,
                          width: width * 0.002,
                          color: AppColor.greyColor,
                        ),
                        CircleAvatar(
                          radius: width * 0.012,
                          backgroundColor: AppColor.greyColor.withOpacity(0.6),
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
                        MyTextPoppines(
                          text: store.email,
                          fontSize: width * 0.03,
                          fontWeight: FontWeight.w500,
                          color: AppColor.greyColor,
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
