import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:tree_blazz_01/features/dynamic/personalization/address/controller/address_controller.dart';
import 'package:tree_blazz_01/features/dynamic/personalization/address/view/widgets/address_card_widget.dart';
import 'package:tree_blazz_01/features/dynamic/shop/search/widget/search_textfeild.dart';
import 'package:tree_blazz_01/utils/comman/buttons/switch_button_with_subheading.dart';
import 'package:tree_blazz_01/utils/comman/my_textfeild.dart';
import 'package:tree_blazz_01/utils/constant/app_colors.dart';
import 'package:tree_blazz_01/utils/comman/my_appbar.dart';
import 'package:tree_blazz_01/utils/validators/validators.dart';

import '../../../../../../utils/comman/app_toastbar.dart';
import '../../../../../../utils/comman/my_button.dart';
import '../../../../../../utils/comman/my_text.dart';

class AddNewAddresScreen extends StatelessWidget {
  static const String routeName = '/addNewAddress';
  const AddNewAddresScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    final addressController = AddressController.instance;

    return Scaffold(
      appBar: const MyAppBar(text: "Add Address"),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(
            vertical: height * 0.01,
            horizontal: width * 0.045,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              MyTextPoppines(
                text: "Personal Information",
                fontSize: width * 0.036,
                fontWeight: FontWeight.w600,
                color: Colors.black,
              ),
              Form(
                key: addressController.formKey,
                autovalidateMode: AutovalidateMode.onUserInteraction,
                child: Column(
                  children: [
                    MyTextFeild(
                      controller: addressController.userNameController,
                      headingText: 'User Name',
                      validator: Validator.nullValidator,
                      prefixIcon: Iconsax.user_copy,
                    ),
                    MyTextFeild(
                      controller: addressController.phoneNumberController,
                      headingText: 'Phone Number',
                      validator: Validator.validateContactNo,
                      prefixIcon: Icons.phone,
                      isNumberTypeField: true,
                    ),
                  ],
                ),
              ),

              SizedBox(height: height * 0.03),
              // -- Address Information
              MyTextPoppines(
                text: "Address Information",
                fontSize: width * 0.036,
                fontWeight: FontWeight.w600,
                color: Colors.black,
              ),
              SizedBox(height: height * 0.02),
              SearchTextFeild(
                controller: addressController.addressController,
                heading: "Search Address",
                fillColor: AppColor.white,
              ),
              Obx(
                () => Visibility(
                  visible: addressController.addressList.isNotEmpty,
                  child: SizedBox(height: height * 0.02),
                ),
              ),
              Obx(
                () => Visibility(
                  visible: addressController.addressList.isNotEmpty,
                  child: MyTextPoppines(
                    text: "Suggested Address",
                    fontSize: width * 0.03,
                    fontWeight: FontWeight.w500,
                    color: AppColor.darkBlue,
                  ),
                ),
              ),
              SizedBox(height: height * 0.01),
              Obx(
                () => Visibility(
                  visible: addressController.addressList.isNotEmpty,
                  child: ListView.builder(
                    padding: EdgeInsets.zero,
                    shrinkWrap: true,
                    itemCount: addressController.addressList.length,
                    itemBuilder: (context, index) {
                      final address =
                          addressController.addressList[index]['description'];
                      return AddressCard(
                        address: address,
                        onTap: () {
                          addressController.setSelectedAddress(index);
                        },
                      );
                    },
                  ),
                ),
              ),
              SizedBox(height: height * 0.02),
              // -- Set As Default Address
              Obx(
                () => SwitchButtonWithSubHeading(
                  title: "Set as default address",
                  subTitle:
                      "This address will be set as default address for delivery service.",
                  value: addressController.isDefault.value,
                  onChanged: (value) {
                    addressController.isDefault.value = value;
                  },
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
          height: height * 0.07,
          child: CustomButton(
            text: "Save",
            onTap: () => addressController.addAddress(),
          ),
        ),
      ),
    );
  }
}
