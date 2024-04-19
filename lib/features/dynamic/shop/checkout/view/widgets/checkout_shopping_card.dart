import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tree_blazz_01/features/dynamic/shop/cart/controller/cart_controller.dart';
import 'package:tree_blazz_01/utils/comman/my_text.dart';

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
          ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: cartController.cartItems.length,
            itemBuilder: (context, index) {
              return Obx(
                () => CartItemsCard(
                  cartItem: cartController.cartItems[index],
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
