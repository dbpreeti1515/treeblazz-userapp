import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tree_blazz_01/controllers/user_controller.dart';
import 'package:tree_blazz_01/features/personalization/address/controller/address_controller.dart';
import 'package:tree_blazz_01/utils/comman/my_appbar.dart';
import 'package:tree_blazz_01/utils/comman/my_button.dart';
import 'package:tree_blazz_01/utils/comman/my_text.dart';
import 'package:tree_blazz_01/utils/comman/widgets/no_item_found.dart';
import 'package:tree_blazz_01/utils/constant/app_colors.dart';
import 'package:tree_blazz_01/utils/constant/app_images.dart';

import '../widgets/my_address_addres_card.dart';

class MyAddressScreen extends StatelessWidget {
  final bool? isFromCart;
  static const String routeName = '/myAddress';
  const MyAddressScreen({
    super.key,
    this.isFromCart = false,
  });

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    final addressController = Get.put(AddressController());
    final userController = UserController.instance;
    return Scaffold(
      appBar: const MyAppBar(text: "Manage Addresses"),
      body: Padding(
        padding: EdgeInsets.symmetric(
          vertical: height * 0.01,
          horizontal: width * 0.045,
        ),
        child: Column(
          children: [
            userController.user.value.address.isNotEmpty
                ? Obx(
                    () => Expanded(
                      child: ListView.builder(
                        itemCount: userController.user.value.address.length,
                        itemBuilder: (context, index) {
                          final address =
                              userController.user.value.address[index];
                          return Obx(
                            () => NewAddressCard(
                              address: address,
                              isAddSelected:
                                  addressController.selectedIndex.value ==
                                      index,
                              onIconTap: () => addressController
                                  .onUpdateAddressTapped(address),
                              onTap: () =>
                                  addressController.selectUserAddress(index),
                            ),
                          );
                        },
                      ),
                    ),
                  )
                : NoItemsFound(
                    spacing: height * 0.12,
                    title: "No addressess saved yet",
                    subTitle: "Add a new address to continue shopping",
                  ),

            SizedBox(height: height * 0.02),
            // -- Default Address Helper Text
            Visibility(
              visible: userController.user.value.address.isNotEmpty,
              child: Container(
                padding: EdgeInsets.symmetric(
                  horizontal: width * 0.045,
                  vertical: height * 0.018,
                ),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(width * 0.03),
                  color: AppColor.scaffoldBg,
                ),
                child: MyTextPoppines(
                  text:
                      "Default address is the address where your order will be delivered by default. You can change the default address by selecting another address.",
                  fontSize: width * 0.026,
                  height: 1.5,
                  color: AppColor.black,
                  fontWeight: FontWeight.w600,
                  maxLines: 3,
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(
            vertical: height * 0.01,
            horizontal: width * 0.045,
          ),
          child: SizedBox(
            height: height * 0.07,
            child: CustomButton(
              text: "Add New Address",
              onTap: () => addressController.onAddAddressTapped(),
            ),
          ),
        ),
      ),
    );
  }
}
