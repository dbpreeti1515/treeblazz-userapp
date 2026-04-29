import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:tree_blazz_01/features/shop/cart/controller/cart_controller.dart';
import 'package:tree_blazz_01/utils/comman/app_snackbar.dart';
import 'package:tree_blazz_01/utils/comman/my_text.dart';
import 'package:tree_blazz_01/utils/constant/app_colors.dart';

import '../../../../../controllers/user_controller.dart';
import '../../../../../data/models/address_model.dart';
import '../../../../personalization/address/controller/address_controller.dart';
import '../../controller/checkout_controller.dart';

class CheckoutPriceDetailsCard extends StatelessWidget {
  const CheckoutPriceDetailsCard({super.key});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    final cartController = CartController.instance;


    final addressController = AddressController.instance;

    Rx<AddressModel> userState = Rx<AddressModel>(
      UserController.instance.user.value.address.firstWhere(
          (address) => address.isDefault == true,
          orElse: () => AddressModel.empty()),
    );

    // Listen for changes in the address and recalculate tax
    userState.listen((address) {
      if (address.isDefault) {
        // Fetch and apply tax when the address changes
        cartController.fetchAndApplyTax(address.state);
      }
    });
    addressController.selectedAddressModel.listen((address) {
      if (address.isDefault) {
        // Fetch and apply tax when the address changes
        cartController.fetchAndApplyTax(address.state);
      }
    });
    // cartController.calculateServiceFee();

    return Container(
      width: width,
      color: AppColor.white,
      padding: EdgeInsets.symmetric(horizontal: width * 0.05),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: height * 0.02),
          MyTextPoppines(
            text: "Price Details",
            fontSize: width * 0.04,
            fontWeight: FontWeight.w600,
          ),
          SizedBox(height: height * 0.02),
          // Enter Coupon
           Obx(
             () {
               if (cartController.isPromoCodeApplied.value) {
                 cartController.fetchAndApplyTax(userState.value.state);
                 return Container(
                  decoration: BoxDecoration(
                    color: AppColor.green,
                    borderRadius: BorderRadius.circular(width * 0.1),
                  ),
                  padding: EdgeInsets.symmetric(
                    vertical: height * 0.015,
                    horizontal: width * 0.04,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          Icon(
                            Iconsax.verify,
                            color: AppColor.white,
                            size: width * 0.06,
                          ),
                          SizedBox(width: width * 0.02),
                          MyTextPoppines(
                            text: "Coupon Applied",
                            fontSize: width * 0.038,
                            fontWeight: FontWeight.w600,
                            color: AppColor.white,
                          ),
                        ],
                      ),
                      InkWell(
                        onTap: () => cartController.removePromoCode(),
                        child: Icon(
                          Icons.close,
                          color: AppColor.white,
                          size: width * 0.06,
                        ),
                      ),
                    ],
                  ),
                );
               } else {
                return DottedBorder(
                  borderType: BorderType.RRect,
                  radius: Radius.circular(width * 0.02),
                  color: AppColor.greyColor,
                  dashPattern: const [4, 4],
                  strokeWidth: 2,
                  child: Container(
                    padding: EdgeInsets.symmetric(horizontal: width * 0.02),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      mainAxisSize: MainAxisSize.max,
                      children: [
                        Expanded(
                          child: TextFormField(
                            controller: cartController.couponTextController,
                            style: TextStyle(
                              fontSize: width * 0.038,
                              fontWeight: FontWeight.w500,
                              color: AppColor.black,
                            ),
                            decoration: InputDecoration(
                              hintText: "Enter Coupon",
                              border: InputBorder.none,
                              contentPadding: EdgeInsets.symmetric(
                                horizontal: width * 0.03,
                              ),
                            ),
                          ),
                        ),
                        SizedBox(width: width * 0.02),
                        if (cartController.isPromoCodeLoading.value)
                          SizedBox(
                            width: width * 0.06,
                            height: width * 0.06,
                            child: const CircularProgressIndicator(
                              color: AppColor.redColor,
                            ),
                          )
                        else
                          InkWell(
                            onTap: () async {
                              print("🎯 Apply coupon button tapped");
                              
                              if (cartController.couponTextController.text.isEmpty) {
                                print("⚠️ Coupon code is empty");
                                MySnackBar.showWarning(
                                  title: "Empty Code",
                                  message: "Please enter a coupon code",
                                );
                                return;
                              }

                              try {
                                print("🚀 Applying coupon: ${cartController.couponTextController.text}");
                                cartController.isPromoCodeLoading.value = true;
                                
                                await CheckoutController.instance.applyCoupon(
                                  code: cartController.couponTextController.text,
                                  cartAmount: cartController.totalCartAmount.value,
                                  storeId: cartController.cartItems.first.product.storeId,
                                  productIds: cartController.cartItems
                                      .map((e) => e.product.id)
                                      .toList(),
                                );
                                
                                print("✅ Coupon applied: ${CheckoutController.instance.couponMessage.value}");
                                MySnackBar.customToast(
                                  message: CheckoutController.instance.couponMessage.value,
                                );
                              } catch (e) {
                                print("❌ Error applying coupon: $e");
                                MySnackBar.showError(
                                  title: "Error",
                                  message: "Failed to apply coupon: ${e.toString()}",
                                );
                              } finally {
                                cartController.isPromoCodeLoading.value = false;
                              }
                            },
                            borderRadius: BorderRadius.circular(width * 0.02),
                            child: Container(
                              padding: EdgeInsets.symmetric(
                                vertical: height * 0.01,
                                horizontal: width * 0.06,
                              ),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(width * 0.02),
                                color: AppColor.redColor,
                              ),
                              child: Center(
                                child: MyTextSansPro(
                                  text: "Apply",
                                  fontSize: width * 0.038,
                                  fontWeight: FontWeight.w600,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                          )
                      ],
                    ),
                  ),
                );
              }
            },
          ),
          SizedBox(height: height * 0.02),
          // Amount Total Breakdown
          Obx(
            () => buildPriceDetails(
              context: context,
              title: "Subtotal (${cartController.cartItems.length} items)",
              amount: cartController.totalCartAmount.toStringAsFixed(2),
            ),
          ),
          SizedBox(height: height * 0.01),
          Obx(
            () => buildPriceDetails(
              context: context,
              title: "Tax fee",
              amount: cartController.orderTax.toStringAsFixed(2),
            ),
          ),
          SizedBox(height: height * 0.01),
          Obx(
            () => buildPriceDetails(
              context: context,
              title: "Service fee",
              amount: cartController.serviceFee.toStringAsFixed(2),
            ),
          ),
          SizedBox(height: height * 0.01),
          Obx(
            () => buildPriceDetails(
              context: context,
              title: "Shipping fee",
              amount: cartController.orderShipping.toStringAsFixed(2),
            ),
          ),
          SizedBox(height: height * 0.01),
          Obx(
            () => buildPriceDetails(
              context: context,
              title: "Discount",
              amount: cartController.orderDiscount.toStringAsFixed(2),
            ),
          ),
          SizedBox(height: height * 0.01),
          Divider(color: AppColor.greyColor.withValues(alpha: 0.3)),
          SizedBox(height: height * 0.01),
          Obx(
            () => buildPriceDetails(
              context: context,
              title: "Order Total",
              amount: cartController.orderTotal.toStringAsFixed(2),
              isTotal: true,
            ),
          ),
          SizedBox(height: height * 0.01),
          Divider(color: AppColor.greyColor.withValues(alpha: 0.3)),
          SizedBox(height: height * 0.015),
        ],
      ),
    );
  }

  Widget buildPriceDetails({
    required BuildContext context,
    required String title,
    required String amount,
    bool? isTotal,
  }) {
    final width = MediaQuery.of(context).size.width;

    final fontWeight = isTotal ?? false ? FontWeight.w700 : FontWeight.w400;
    final color = isTotal ?? false ? AppColor.redColor : AppColor.black;
    final fontSize = isTotal ?? false ? width * 0.042 : width * 0.038;

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        MyTextSansPro(
          text: title,
          fontSize: fontSize,
          fontWeight: fontWeight,
          color: color,
        ),
        MyTextPoppines(
          text: "\$$amount",
          fontSize: fontSize,
          fontWeight: fontWeight,
          color: color,
        ),
      ],
    );
  }
}
