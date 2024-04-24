import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:tree_blazz_01/features/dynamic/shop/stores/view/widgets/store_rating_bar.dart';
import 'package:tree_blazz_01/features/static/navigation%20menu/view/navigation_menu.dart';
import 'package:tree_blazz_01/utils/constant/app_colors.dart';
import 'package:tree_blazz_01/utils/constant/app_images.dart';
import 'package:tree_blazz_01/utils/comman/my_button.dart';
import 'package:tree_blazz_01/utils/extensions/extensions.dart';

import '../../../../../../utils/comman/my_appbar.dart';
import '../../../../../../utils/comman/my_text.dart';

class AddToCartBottomSheet extends StatelessWidget {
  const AddToCartBottomSheet({super.key});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    return Container(
      width: width,
      padding: EdgeInsets.symmetric(
        horizontal: width * 0.06,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(width * 0.1),
          topRight: Radius.circular(width * 0.1),
        ),
      ),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            SizedBox(height: height * 0.035),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                SizedBox(width: width * 0.05),
                MyTextPoppines(
                  text: "Choose Amount",
                  fontSize: width * 0.05,
                  fontWeight: FontWeight.w600,
                ),
                InkWell(
                  onTap: () => Navigator.of(context).pop(),
                  child: CircleAvatar(
                    radius: width * 0.035,
                    backgroundColor: AppColor.redColor.withOpacity(0.1),
                    child: Icon(
                      CupertinoIcons.xmark,
                      size: width * 0.04,
                      color: AppColor.redColor,
                    ),
                  ),
                )
              ],
            ),
            SizedBox(height: height * 0.020),
            // Product Details Card
            Container(
              width: width * 0.9,
              padding: EdgeInsets.symmetric(horizontal: width * 0.03),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(width * 0.01),
                color: AppColor.white,
                border: Border.all(
                  width: 0.9,
                  color: AppColor.greyColor.withOpacity(0.4),
                ),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: width * 0.3,
                    color: AppColor.black,
                    child: Image.asset(AppImages.organicCBDFlower),
                  ),
                  SizedBox(width: width * 0.03),
                  // Name + Rating + Quantity + Price
                  Padding(
                    padding: EdgeInsets.symmetric(vertical: height * 0.015),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        MyTextPoppines(
                          text: "Organic CBD",
                          fontSize: width * 0.045,
                          fontWeight: FontWeight.w500,
                        ),
                        SizedBox(height: height * 0.009),
                        BuildRatingBar(
                          ratingVal: 4,
                          title: "4 Rating",
                          onRatingUpdate: (val) {},
                          fontSize: width * 0.03,
                          iconSize: width * 0.04,
                          fontColor: AppColor.black.withOpacity(0.6),
                        ),
                        SizedBox(height: height * 0.015),
                        MyTextPoppines(
                          text: "\$50",
                          fontSize: width * 0.045,
                          fontWeight: FontWeight.w600,
                          color: AppColor.redColor,
                        ),
                        SizedBox(height: height * 0.012),
                        MyTextPoppines(
                          text: "Quantity : 28g",
                          fontSize: width * 0.03,
                          fontWeight: FontWeight.w600,
                          color: const Color.fromARGB(255, 136, 134, 134),
                        ),
                        SizedBox(height: height * 0.012),
                      ],
                    ),
                  )
                ],
              ),
            ),
            SizedBox(height: height * 0.025),
            // Product weight
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                MyTextPoppines(
                  text: "Product Weight",
                  fontSize: width * 0.04,
                  fontWeight: FontWeight.w500,
                ),
                //   const CartIncDecButton(),
              ],
            ),
            SizedBox(height: height * 0.025),
            // Total Amount for the product
            Container(
              padding: EdgeInsets.symmetric(
                horizontal: width * 0.06,
                vertical: height * 0.015,
              ),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(width * 0.006),
                color: AppColor.greyColor.withOpacity(0.35),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  MyTextPoppines(
                    text: " Amount",
                    fontSize: width * 0.045,
                    fontWeight: FontWeight.w500,
                  ),
                  // MyTextPoppines(
                  //   text: "\$${notifer.initialQuantity * 50}",
                  //   fontSize: width * 0.045,
                  //   fontWeight: FontWeight.w600,
                  //   color: AppColor.redColor,
                  // ),
                ],
              ),
            ),
            SizedBox(height: height * 0.015),
            // Add to Cart button
            CustomButton(
              text: "Add to Cart",
              fontSize: width * 0.045,
              vspacing: height * 0.018,
              onTap: () {
                Navigator.of(context).pushScreen(
                  const NavigationMenu(selectedIndex: 3),
                );
              },
            ),
            SizedBox(height: height * 0.035),
          ],
        ),
      ),
    );
  }
}

// class CartIncDecButton extends StatelessWidget {
//   const CartIncDecButton({super.key});

//   @override
//   Widget build(BuildContext context) {
//     final height = MediaQuery.sizeOf(context).height;
//     final width = MediaQuery.sizeOf(context).width;
//     final notifer = context.watch<CartNotifier>();
//     return Container(
//       width: width * 0.35,
//       height: height * 0.06,
//       decoration: BoxDecoration(
//         borderRadius: BorderRadius.circular(width * 0.016),
//         color: AppColor.white,
//         border: Border.all(
//           width: 0.9,
//           color: AppColor.greyColor,
//         ),
//       ),
//       child: Row(
//         mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//         children: [
//           InkWell(
//             onTap: () => notifer.cartQuantityDec(),
//             child: Icon(
//               Icons.remove,
//               size: width * 0.05,
//             ),
//           ),
//           Container(
//             width: width * 0.1,
//             height: height * 0.06,
//             decoration: BoxDecoration(
//               border: Border.all(
//                 width: 0.9,
//                 color: AppColor.greyColor.withOpacity(0.4),
//               ),
//             ),
//             child: Center(
//               child: MyTextPoppines(
//                 text: notifer.initialQuantity.toString(),
//                 fontSize: width * 0.04,
//                 fontWeight: FontWeight.w500,
//               ),
//             ),
//           ),
//           InkWell(
//               onTap: () => notifer.cartQuantityInc(),
//               child: Icon(
//                 Icons.add,
//                 size: width * 0.05,
//               )),
//         ],
//       ),
//     );
//   }
// }
