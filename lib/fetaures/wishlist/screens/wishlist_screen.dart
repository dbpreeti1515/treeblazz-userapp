import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:provider/provider.dart';
import 'package:tree_blazz_01/fetaures/product%20detailes/widget/add_to_fav_button.dart';
import 'package:tree_blazz_01/res/comman/app_colors.dart';
import 'package:tree_blazz_01/res/comman/my_appbar.dart';
import 'package:tree_blazz_01/res/comman/my_redbutton.dart';
import 'package:tree_blazz_01/utils/extensions/extensions.dart';

import '../../../provider/notifiers/cart_notifier.dart';
import '../../../res/comman/app_images.dart';
import '../../../res/comman/app_toast_bar.dart';
import '../../../res/comman/my_text.dart';

class WishListScreen extends StatelessWidget {
  static const String routeName = '/wishList';
  const WishListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    return Scaffold(
      appBar: const MyAppBar(text: "WishList"),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: width * 0.045),
        child: Column(
          children: [
            Expanded(child: ListView.builder(
              itemBuilder: (context, index) {
                return const WishlistItemCard();
              },
            ))
          ],
        ),
      ),
    );
  }
}

class WishlistItemCard extends StatelessWidget {
  const WishlistItemCard({super.key});

  @override
  Widget build(BuildContext context) {
    final notifer = context.watch<CartNotifier>();

    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    return Container(
      margin: EdgeInsets.symmetric(vertical: height * 0.01),
      padding: EdgeInsets.symmetric(
        vertical: height * 0.015,
        horizontal: width * 0.04,
      ),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(width * 0.02),
        border: Border.all(
          color: AppColor.lightPink,
        ),
        color: Colors.white,
      ),
      child: Row(
        children: [
          // Product Img
          GestureDetector(
            onTap: () => context.pushNamedRoute('/productDetail'),
            child: SizedBox(
              width: width * 0.3,
              child: Image.asset(
                AppImages.organicCBDFlower,
                fit: BoxFit.fitHeight,
              ),
            ),
          ),
          SizedBox(width: width * 0.07),
          // Product Details
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    MyTextPoppines(
                      text: "Flowers",
                      fontSize: width * 0.035,
                      fontWeight: FontWeight.w600,
                      color: AppColor.redColor,
                    ),
                    // Row(
                    //   children: [
                    //     Icon(
                    //       Icons.star,
                    //       color: AppColor.golden,
                    //       size: width * 0.04,
                    //     ),
                    //     SizedBox(width: width * 0.01),
                    //     MyTextPoppines(
                    //       text: "5.0",
                    //       fontSize: width * 0.038,
                    //       fontWeight: FontWeight.w500,
                    //     ),
                    //     SizedBox(width: width * 0.05),
                    //   ],
                    // ),
                  ],
                ),
                SizedBox(height: height * 0.01),
                SizedBox(
                  width: width * 0.4,
                  child: MyTextPoppines(
                    text: "Organic CBD Flower Cured with Terpenes",
                    fontSize: width * 0.032,
                    fontWeight: FontWeight.w500,
                    maxLines: 2,
                  ),
                ),
                SizedBox(height: height * 0.018),
                // Product Details -> Price/Rating
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        "${notifer.initialQuantity * 50}"
                            .priceRow(width * 0.05),
                        SizedBox(width: width * 0.015),
                        MyTextPoppines(
                          text: "g",
                          fontSize: width * 0.03,
                          color: AppColor.redColor,
                          fontWeight: FontWeight.w600,
                        ),
                      ],
                    ),
                    //AddtoFavButton(iconSize: width * 0.06),
                  ],
                ),
                SizedBox(height: height * 0.01),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    CustomButton(
                      text: "Add to Cart",
                      fontSize: width * 0.04,
                      vspacing: height * 0.01,
                      hspacing: width * 0.06,
                      onTap: () {
                        ToastBar.show(
                            context, "Product Successfully added to Card");
                        Navigator.of(context).pop();
                      },
                    ),
                    AddtoFavButton(
                      iconSize: width * 0.08,
                      isWishListed: true,
                    ),
                  ],
                )
              ],
            ),
          )
        ],
      ),
    );
  }
}
