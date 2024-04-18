import 'package:flutter/material.dart';
import 'package:tree_blazz_01/features/dynamic/shop/checkout/view/widgets/checkout_delivery_option_card.dart';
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
      backgroundColor: AppColor.scaffoldBg,
      appBar: const MyAppBar(text: "Checkout"),
      body: Padding(
        padding: EdgeInsets.symmetric(
          vertical: height * 0.03,
          horizontal: width * 0.06,
        ),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Delivery Address
              const CheckoutDeliveryAddressCard(),
              // Shopping list
              SizedBox(height: height * 0.03),
              const CheckoutDeliveryShoppingListCard(),
              // Delivery option
              SizedBox(height: height * 0.03),
              const CheckoutDeliveryDeliveryOptionsCard(),
              // Payment Mode
              // SizedBox(height: height * 0.03),
              // const CheckoutPaymentMethodCard(),
              SizedBox(height: height * 0.33),
            ],
          ),
        ),
      ),
      // Bill Description
      // bottomSheet: const CheckOutScreenBottomCard(),
    );
  }
}
