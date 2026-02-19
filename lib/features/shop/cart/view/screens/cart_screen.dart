import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tree_blazz_01/features/shop/cart/controller/cart_controller.dart';
import 'package:tree_blazz_01/utils/comman/my_appbar.dart';
import 'package:tree_blazz_01/utils/comman/my_text.dart';
import 'package:tree_blazz_01/utils/constant/app_colors.dart';
import 'package:tree_blazz_01/utils/constant/app_images.dart';

import '../widgets/cart_bottom_sheet_widget.dart';
import '../widgets/cart_product_card_widget.dart';

class CartScreen extends StatelessWidget {
  static const String routeName = '/cart';
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    final controller = CartController.instance;
    return Scaffold(
      // backgroundColor: AppColor.scaffoldBg,
      appBar: const MyAppBarWithoutButton(text: "Shopping Cart"),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Obx(
              () {
                if (controller.cartItems.isEmpty) {
                  return Column(
                    children: [
                      SizedBox(height: height * 0.14),
                      Image.asset(
                        AppImages.emptyBox,
                        height: height * 0.34,
                        width: width,
                      ),
                      SizedBox(height: height * 0.02),
                      MyTextPoppines(
                        text: "Empty Cart..!",
                        fontSize: width * 0.042,
                        fontWeight: FontWeight.w600,
                        color: AppColor.black,
                      ),
                      SizedBox(height: height * 0.01),
                      SizedBox(
                        width: width * 0.7,
                        child: MyTextPoppines(
                          text:
                              "Looks like you haven't added any product to your cart yet.",
                          fontSize: width * 0.03,
                          fontWeight: FontWeight.w500,
                          color: AppColor.black.withValues(alpha: 0.6),
                          textAlign: TextAlign.center,
                          height: 1.5,
                        ),
                      ),
                    ],
                  );
                } else {
                  final cart = controller.cartItems;
                  return ListView.builder(
                    shrinkWrap: true,
                    padding: EdgeInsets.symmetric(horizontal: width * 0.055),
                    itemCount: controller.cartItems.length,
                    physics: const BouncingScrollPhysics(),
                    itemBuilder: (context, index) {
                      return CartItemsCard(cartItem: cart[index]);
                    },
                  );
                }
              },
            ),
            SizedBox(height: height * 0.02),
            Obx(
              () => Visibility(
                visible: controller.cartItems.isNotEmpty,
                child: const CartPaymentDetailsBottomCard(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
