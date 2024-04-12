import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:tree_blazz_01/features/dynamic/address/controller/address_controller.dart';
import 'package:tree_blazz_01/features/dynamic/address/view/widgets/address_card_widget.dart';
import 'package:tree_blazz_01/features/dynamic/search/widget/search_textfeild.dart';
import 'package:tree_blazz_01/utils/comman/my_textfeild.dart';
import 'package:tree_blazz_01/utils/constant/app_colors.dart';
import 'package:tree_blazz_01/utils/comman/my_appbar.dart';
import 'package:tree_blazz_01/utils/popups/warning_popup.dart';
import 'package:tree_blazz_01/utils/validators/validators.dart';

import '../../../../../utils/comman/app_toastbar.dart';
import '../../../../../utils/comman/my_button.dart';
import '../../../../../utils/comman/my_text.dart';

class EditAddressScreen extends StatelessWidget {
  static const String routeName = '/editAddress';
  const EditAddressScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    final addressController = AddressController.instance;

    return Scaffold(
      appBar: const MyAppBar(text: "Update Address"),
      body: Padding(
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
                  ),
                ],
              ),
            ),
            SizedBox(height: height * 0.03),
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
            SizedBox(height: height * 0.04),
            Obx(
              () => MyTextSansPro(
                text: addressController.addressList.isNotEmpty
                    ? "Suggested Address"
                    : "",
                fontSize: width * 0.04,
                fontWeight: FontWeight.w500,
                color: AppColor.darkBlue,
              ),
            ),
            SizedBox(height: height * 0.01),
            Obx(
              () => Expanded(
                child: ListView.builder(
                  itemCount: addressController.addressList.length,
                  itemBuilder: (context, index) {
                    final address =
                        addressController.addressList[index]['description'];
                    return AddressCard(
                      address: address,
                      onTap: () {
                        addressController.setSelectedAddress(address);
                      },
                    );
                  },
                ),
              ),
            ),
            SizedBox(height: height * 0.005),
          ],
        ),
      ),
      bottomNavigationBar: Padding(
        padding: EdgeInsets.symmetric(
          vertical: height * 0.01,
          horizontal: width * 0.045,
        ),
        child: SizedBox(
          height: height * 0.07,
          child: Row(
            children: [
              Expanded(
                child: CustomButton(
                  text: "Update",
                  onTap: () => addressController.updateAddress(),
                ),
              ),
              SizedBox(width: width * 0.02),
              Expanded(
                child: CustomButton(
                  buttonColor: AppColor.black,
                  text: "Delete",
                  onTap: () => showDialog(
                    context: context,
                    builder: (BuildContext context) {
                      return WarningPopup(
                        title: "Delete Address",
                        message:
                            "Are you sure you want to delete this address?",
                        onConfirm: () => addressController.deleteAddress(),
                      );
                    },
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
