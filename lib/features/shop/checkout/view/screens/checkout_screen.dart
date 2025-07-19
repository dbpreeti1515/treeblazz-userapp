import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tree_blazz_01/features/shop/checkout/controller/checkout_controller.dart';
import 'package:tree_blazz_01/features/shop/checkout/view/widgets/checkout_delivery_option_card.dart';
import 'package:tree_blazz_01/features/shop/order/controller/order_controller.dart';
import 'package:tree_blazz_01/utils/comman/my_button.dart';
import 'package:tree_blazz_01/utils/comman/my_text.dart';
import 'package:tree_blazz_01/utils/constant/app_colors.dart';
import 'package:tree_blazz_01/utils/comman/my_appbar.dart';

import '../../../cart/controller/cart_controller.dart';
import '../widgets/checkout_delivery_address_card.dart';
import '../widgets/checkout_payment_method_card.dart';
import '../widgets/checkout_price_details_card.dart';
import '../widgets/checkout_shopping_card.dart';
import '../../../../../controllers/user_controller.dart';
import '../../../../../data/models/address_model.dart';
class CheckoutScreen extends StatelessWidget {
  static const String routeName = '/checkout';
  const CheckoutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    final orderController = Get.put(OrderController());
    final cartController = Get.put(CartController());
    final userController = UserController.instance;

    // Use an Rx to track address changes
    Rx<AddressModel> userState = Rx<AddressModel>(
      userController.user.value.address
          .firstWhere((address) => address.isDefault == true,
          orElse: () => AddressModel.empty()),
    );

    // Listen for changes in the address and recalculate tax

        // Fetch and apply tax when the address changes
       final address = cartController.fetchAndApplyTax(userState.value.state);


    final spacing = Container(
      height: height * 0.02,
      color: AppColor.scaffoldBg,
    );

    return Obx(() {
      return Scaffold(
        appBar: const MyAppBar(text: "Order Summary"),
        body: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Delivery Address
              const CheckoutDeliveryAddressCard(),
              // Shopping list
              spacing,
              const CheckoutDeliveryShoppingListCard(),
              // Delivery option
              spacing,
              const CheckoutDeliveryDeliveryOptionsCard(),
              spacing,
              const CheckoutPriceDetailsCard(),
              spacing,
            ],
          ),
        ),
        bottomNavigationBar: SafeArea(
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: width * 0.05,
              vertical: height * 0.01,
            ),
            child: SizedBox(
              height: height * 0.065,
              child: CustomButton(
                text:
                "Place Order ${cartController.cartItems.isNotEmpty ? "(${cartController.cartItems.length})" : ""}",
                onTap: () {
                  cartController.updateCart();
                  cartController.cartItems.refresh();
                  cartController.loadCartItems();
                  orderController.placeOrder();
                },
              ),
            ),
          ),
        ),
      );
    });
  }
}