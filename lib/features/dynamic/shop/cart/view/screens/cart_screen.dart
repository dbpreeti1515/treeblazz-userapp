import 'package:flutter/material.dart';
import 'package:tree_blazz_01/utils/constant/app_colors.dart';
import 'package:tree_blazz_01/utils/comman/my_appbar.dart';

import '../../../../../../utils/comman/my_text.dart';
import '../widgets/cart_bottom_sheet_widget.dart';
import '../widgets/cart_product_card_widget.dart';

class CartScreen extends StatelessWidget {
  static const String routeName = '/cart';
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    return Scaffold(
      // backgroundColor: AppColor.scaffoldBg,
      appBar: const MyAppBarWithoutButton(text: "Shopping Cart"),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              padding: EdgeInsets.symmetric(horizontal: width * 0.055),
              itemCount: 3,
              itemBuilder: (context, index) {
                return const CartItemsCard();
              },
            ),
          ),
          // SizedBox(height: height * 0.02),
          // MyTextPoppines(
          //   text: "Add more items",
          //   fontSize: width * 0.04,
          //   fontWeight: FontWeight.w500,
          //   color: AppColor.redColor,
          // ),
          // SizedBox(height: height * 0.02),
        ],
      ),
      bottomNavigationBar: const CartPaymentDetailsBottomCard(),
    );
  }
}
