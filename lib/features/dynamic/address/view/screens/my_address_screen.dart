import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:lottie/lottie.dart';
import 'package:tree_blazz_01/controllers/user_controller.dart';
import 'package:tree_blazz_01/features/dynamic/address/controller/address_controller.dart';
import 'package:tree_blazz_01/utils/constant/app_colors.dart';
import 'package:tree_blazz_01/utils/comman/my_appbar.dart';
import 'package:tree_blazz_01/utils/comman/my_button.dart';
import 'package:tree_blazz_01/utils/comman/my_text.dart';
import 'package:tree_blazz_01/utils/constant/app_images.dart';
import 'package:tree_blazz_01/utils/extensions/extensions.dart';

import '../widgets/my_address_addres_card.dart';

class MyAddressScreen extends StatefulWidget {
  final bool? isFromCart;
  static const String routeName = '/myAddress';
  const MyAddressScreen({
    super.key,
    this.isFromCart = false,
  });

  @override
  State<MyAddressScreen> createState() => _MyAddressScreenState();
}

int selectedIndex = -1;

class _MyAddressScreenState extends State<MyAddressScreen> {
  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    final addressController = Get.put(AddressController());
    final userController = UserController.instance;
    return Scaffold(
      appBar: const MyAppBar(text: "Manage addresses"),
      body: Padding(
        padding: EdgeInsets.symmetric(
          vertical: height * 0.01,
          horizontal: width * 0.045,
        ),
        child: Obx(
          () => Column(
            children: [
              userController.user.value.address.isNotEmpty
                  ? Expanded(
                      child: ListView.builder(
                        itemCount: userController.user.value.address.length,
                        itemBuilder: (context, index) {
                          final address =
                              userController.user.value.address[index];
                          return NewAddressCard(
                            address: address,
                            isAddSelected: selectedIndex == index,
                            onIconTap: () {
                              addressController.onUpdateAddressTapped(address);
                            },
                            onTap: () {
                              setState(() => selectedIndex = index);
                            },
                          );
                        },
                      ),
                    )
                  : Column(
                      children: [
                        SizedBox(height: height * 0.12),
                        Image.asset(
                          AppImages.emptyBox,
                          height: height * 0.4,
                          width: width,
                        ),
                        SizedBox(height: height * 0.005),
                        MyTextPoppines(
                          text: "No addressess saved yet",
                          fontSize: width * 0.032,
                          fontWeight: FontWeight.w600,
                          color: AppColor.black,
                        ),
                        SizedBox(height: height * 0.005),
                        MyTextPoppines(
                          text: "Add a new address to continue shopping",
                          fontSize: width * 0.028,
                          fontWeight: FontWeight.w500,
                          color: AppColor.black.withOpacity(0.6),
                        ),
                      ],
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
      ),
      bottomNavigationBar: Padding(
        padding: EdgeInsets.symmetric(
          vertical: height * 0.01,
          horizontal: width * 0.045,
        ),
        child: SizedBox(
            height: widget.isFromCart! ? height * 0.15 : height * 0.07,
            child: Column(
              children: [
                CustomButton(
                  text: "Add New Address",
                  onTap: () => context.pushNamedRoute("/addNewAddress"),
                  // buttonColor: AppColor.black,
                ),
                Visibility(
                  visible: widget.isFromCart!,
                  child: SizedBox(height: height * 0.01),
                ),
                Visibility(
                  visible: widget.isFromCart!,
                  child: CustomButton(
                    text: "Continue",
                    onTap: () => Navigator.of(context).pop(),
                  ),
                )
              ],
            )),
      ),
    );
  }
}
