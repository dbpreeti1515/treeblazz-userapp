import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tree_blazz_01/features/dynamic/address/controller/address_controller.dart';
import 'package:tree_blazz_01/features/dynamic/address/view/widgets/address_card_widget.dart';
import 'package:tree_blazz_01/features/dynamic/search/widget/search_textfeild.dart';
import 'package:tree_blazz_01/utils/constant/app_colors.dart';
import 'package:tree_blazz_01/utils/comman/my_appbar.dart';

import '../../../../../utils/comman/app_toastbar.dart';
import '../../../../../utils/comman/my_button.dart';
import '../../../../../utils/comman/my_text.dart';

class AddNewAddresScreen extends StatelessWidget {
  static const String routeName = '/addNewAddress';
  const AddNewAddresScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    final addressController = AddressController.instance;

    return Scaffold(
      appBar: const MyAppBar(text: "Update Address"),
      body: Padding(
        padding: EdgeInsets.symmetric(
          vertical: height * 0.02,
          horizontal: width * 0.045,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SearchTextFeild(
              controller: addressController.addressController,
            ),
            SizedBox(height: height * 0.04),
            Obx(
              () => MyTextSansPro(
                text: addressController.addressList.length != 0
                    ? "Suggested Address"
                    : "No Address Found",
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
            SizedBox(height: height * 0.01),
            CustomButton(
              text: "Save",
              onTap: () => addressController.updateAddress(),
              vspacing: height * 0.02,
              fontSize: width * 0.043,
            ),
          ],
        ),
      ),
    );
  }
}
