import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:tree_blazz_01/features/personalization/address/controller/address_controller.dart';
import 'package:tree_blazz_01/features/personalization/address/view/screens/my_address_screen.dart';
import 'package:tree_blazz_01/utils/comman/my_button.dart';
import 'package:tree_blazz_01/utils/comman/my_text.dart';
import 'package:tree_blazz_01/utils/comman/widgets/no_item_found.dart';
import 'package:tree_blazz_01/utils/constant/app_colors.dart';
import 'package:tree_blazz_01/utils/constant/app_images.dart';

class CheckoutDeliveryAddressCard extends StatelessWidget {
  const CheckoutDeliveryAddressCard({super.key});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    final addressController = Get.put(AddressController());
    print(addressController.addressList.length);
    return Padding(
      padding: EdgeInsets.symmetric(
        vertical: height * 0.01,
        horizontal: width * 0.045,
      ),
      child: Obx(
        () {
          if (addressController.selectedAddress.value.isEmpty) {
            return Column(
              children: [
                NoItemsFound(
                  spacing: height * 0.01,
                  image: AppImages.emptyAddress,
                  imgSize: width * 0.15,
                  spacingBWItems: height * 0.02,
                  title: "No Address Found",
                  subTitle: "Please add your address to continue shopping.",
                ),
                SizedBox(height: height * 0.02),
                SizedBox(
                  width: width * 0.35,
                  child: CustomBorderButton(
                    fontSize: width * 0.032,
                    vspacing: height * 0.01,
                    fontWeight: FontWeight.w500,
                    text: "Add Address",
                    borderColor: AppColor.greyColor.withValues(alpha: 0.5),
                    onTap: () => Get.to(() => const MyAddressScreen()),
                  ),
                ),
                SizedBox(height: height * 0.02),
              ],
            );
          } else if (addressController
              .selectedAddressModel.value.address.isEmpty) {
            return Column(
              children: [
                NoItemsFound(
                  spacing: height * 0.01,
                  image: AppImages.emptyAddress,
                  imgSize: width * 0.15,
                  spacingBWItems: height * 0.02,
                  title: "No Address Selected",
                  subTitle: "Please Select your address to continue shopping.",
                ),
                SizedBox(height: height * 0.02),
                SizedBox(
                  width: width * 0.35,
                  child: CustomBorderButton(
                    fontSize: width * 0.032,
                    vspacing: height * 0.01,
                    fontWeight: FontWeight.w500,
                    text: "Select Address",
                    borderColor: AppColor.greyColor.withValues(alpha: 0.5),
                    onTap: () => Get.to(() => const MyAddressScreen()),
                  ),
                ),
                SizedBox(height: height * 0.02),
              ],
            );
          } else {
            // if Address is not null and selected
            return Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    MyTextPoppines(
                      text: "Deliver to:",
                      fontSize: width * 0.04,
                      fontWeight: FontWeight.w600,
                    ),
                    CustomBorderButton(
                      fontSize: width * 0.032,
                      vspacing: height * 0.01,
                      hspacing: width * 0.04,
                      fontWeight: FontWeight.w500,
                      text: "Change",
                      borderColor: AppColor.greyColor.withValues(alpha: 0.5),
                      onTap: () => Get.to(() => const MyAddressScreen()),
                    )
                  ],
                ),
                SizedBox(height: height * 0.02),
                Container(
                  width: width,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(width * 0.03),
                    color: AppColor.white,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          SizedBox(
                            width:width*0.7,
                            child: MyTextPoppines(
                              text: addressController
                                  .selectedAddressModel.value.userName!,
                              fontSize: width * 0.045,
                              fontWeight: FontWeight.w600,
                              maxLines: 1,
                            ),
                          ),
                          SizedBox(width: width * 0.04),
                          Container(
                            padding: EdgeInsets.symmetric(
                              vertical: height * 0.006,
                              horizontal: width * 0.03,
                            ),
                            decoration: BoxDecoration(
                                color:
                                    AppColor.greyColor.withValues(alpha: 0.2)),
                            child: MyTextPoppines(
                              text: "HOME",
                              fontSize: width * 0.022,
                              fontWeight: FontWeight.w600,
                              color: AppColor.black.withValues(alpha: 0.6),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: height * 0.02),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Icon(
                            Icons.location_history,
                            size: width * 0.05,
                            color: AppColor.redColor,
                          ),
                          SizedBox(width: width * 0.03),
                          Expanded(
                            child: MyTextPoppines(
                              text: addressController
                                  .selectedAddressModel.value.address,
                              fontSize: width * 0.03,
                              fontWeight: FontWeight.w500,
                              color: AppColor.black,
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: height * 0.015),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Icon(
                            Iconsax.call_copy,
                            size: width * 0.04,
                            color: AppColor.redColor,
                          ),
                          SizedBox(width: width * 0.03),
                          Expanded(
                            child: MyTextPoppines(
                              text: addressController
                                  .selectedAddressModel.value.phoneNumber!,
                              fontSize: width * 0.03,
                              fontWeight: FontWeight.w500,
                              color: AppColor.black,
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: height * 0.015),
                    ],
                  ),
                )
              ],
            );
          }
        },
      ),
    );
  }
}
