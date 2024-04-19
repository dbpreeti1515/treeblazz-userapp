import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:tree_blazz_01/features/dynamic/shop/checkout/view/widgets/checkout_delivery_option_card.dart';
import 'package:tree_blazz_01/utils/comman/my_button.dart';
import 'package:tree_blazz_01/utils/comman/my_text.dart';
import 'package:tree_blazz_01/utils/constant/app_colors.dart';
import 'package:tree_blazz_01/utils/comman/my_appbar.dart';

import '../widgets/checkout_delivery_address_card.dart';
import '../widgets/checkout_payment_method_card.dart';
import '../widgets/checkout_screen_bottom_sheet.dart';
import '../widgets/checkout_shopping_card.dart';

class CheckoutScreen extends StatelessWidget {
  static const String routeName = '/checkout';
  const CheckoutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    return Scaffold(
      // backgroundColor: AppColor.scaffoldBg,
      appBar: const MyAppBar(text: "Order Summary"),
      body: Padding(
        padding: EdgeInsets.zero,

        // symmetric(
        //   vertical: height * 0.03,
        //   horizontal: width * 0.06,
        // ),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Delivery Address
              const CheckoutDeliveryAddressCard(),
              // Shopping list
              Container(
                height: height * 0.02,
                color: AppColor.scaffoldBg,
              ),
              const CheckoutDeliveryShoppingListCard(),
              // Delivery option
              Container(
                height: height * 0.02,
                color: AppColor.scaffoldBg,
              ),
              const CheckoutDeliveryDeliveryOptionsCard(),
              Container(
                height: height * 0.02,
                color: AppColor.scaffoldBg,
              ),

              // Payment Mode
              // SizedBox(height: height * 0.03),
              // const CheckoutPaymentMethodCard(),
              //   SizedBox(height: height * 0.33),
              // DottedBorder(
              //   borderType: BorderType.RRect,
              //   radius: Radius.circular(width * 0.04),
              //   color: AppColor.greyColor,
              //   dashPattern: const [4, 4],
              //   strokeWidth: 2,
              //   child: Container(
              //     padding: EdgeInsets.symmetric(vertical: height * 0.006),
              //     margin: EdgeInsets.symmetric(horizontal: width * 0.02),
              //     child: Row(
              //       mainAxisAlignment: MainAxisAlignment.spaceBetween,
              //       children: [
              //         MyTextPoppines(
              //           text: "  Enter Coupon",
              //           fontSize: width * 0.038,
              //           fontWeight: FontWeight.w500,
              //           color: AppColor.black,
              //         ),
              //         CustomButton(
              //           text: "Apply",
              //           onTap: () {},
              //           fontSize: width * 0.038,
              //           hspacing: width * 0.1,
              //           vspacing: height * 0.015,
              //           borderRadiuss: width * 0.04,
              //         )
              //       ],
              //     ),
              //   ),
              // ),
            ],
          ),
        ),
      ),
      // Bill Description
      // bottomSheet: const CheckOutScreenBottomCard(),
    );
  }
}
