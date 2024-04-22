import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tree_blazz_01/features/dynamic/shop/cart/controller/cart_controller.dart';
import 'package:tree_blazz_01/utils/comman/my_text.dart';
import 'package:tree_blazz_01/utils/constant/app_colors.dart';
import 'package:tree_blazz_01/utils/constant/app_images.dart';

import '../../../cart/view/widgets/cart_product_card_widget.dart';

class CheckoutDeliveryShoppingListCard extends StatelessWidget {
  const CheckoutDeliveryShoppingListCard({super.key});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    final cartController = CartController.instance;
    return Padding(
      padding: EdgeInsets.symmetric(
        vertical: height * 0.01,
        horizontal: width * 0.045,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: height * 0.01),
          MyTextPoppines(
            text: "Products",
            fontSize: width * 0.04,
            fontWeight: FontWeight.w600,
          ),
          SizedBox(height: height * 0.026),
          Obx(
            () {
              if (cartController.cartItems.isEmpty) {
                return Column(
                  children: [
                    Image.asset(
                      AppImages.emptyBox,
                      height: height * 0.2,
                      width: width,
                    ),
                    MyTextPoppines(
                      text: "No Product Found..!",
                      fontSize: width * 0.032,
                      fontWeight: FontWeight.w600,
                      color: AppColor.black,
                    ),
                    SizedBox(height: height * 0.04),
                  ],
                );
              } else {
                return ListView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: cartController.cartItems.length,
                  itemBuilder: (context, index) {
                    return CartItemsCard(
                      cartItem: cartController.cartItems[index],
                    );
                  },
                );
              }
            },
          )
        ],
      ),
    );
  }
}
