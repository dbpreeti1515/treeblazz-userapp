import 'package:flutter/material.dart';
import 'package:tree_blazz_01/utils/comman/my_text.dart';

import '../../../cart/view/widgets/cart_product_card_widget.dart';

class CheckoutDeliveryShoppingListCard extends StatelessWidget {
  const CheckoutDeliveryShoppingListCard({super.key});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        MyTextSansPro(
          text: "Shopping List",
          fontSize: width * 0.048,
          fontWeight: FontWeight.w600,
        ),
        SizedBox(height: height * 0.01),
        SizedBox(
          height: height * 0.18,
          child: ListView.builder(
            itemCount: 1,
            itemBuilder: (context, index) {
              return const CartItemsCard();
            },
          ),
        ),
      ],
    );
  }
}
