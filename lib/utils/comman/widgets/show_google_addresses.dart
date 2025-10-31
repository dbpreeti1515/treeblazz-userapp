import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tree_blazz_01/features/personalization/address/controller/address_controller.dart';
import 'package:tree_blazz_01/features/personalization/address/view/widgets/address_card_widget.dart';
import 'package:tree_blazz_01/features/shop/search/widget/search_textfeild.dart';
import 'package:tree_blazz_01/utils/comman/buttons/switch_button_with_subheading.dart';
import 'package:tree_blazz_01/utils/constant/app_colors.dart';

import '../../../../../../utils/comman/my_text.dart';

class GoogleAutoCompleteAddressWidget extends StatelessWidget {
  const GoogleAutoCompleteAddressWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final addressController = AddressController.instance;
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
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
          onChanged: (value) => addressController.onChange(),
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
            child:
                // GoogleAutoCompleteAddressWidget(),

                ListView.builder(
              padding: EdgeInsets.zero,
              shrinkWrap: true,
              itemCount: addressController.addressList.length,
              itemBuilder: (context, index) {
                final address =
                    addressController.addressList[index]['description'];
                if (addressController.isAddressFromUS(address)) {
                  return AddressCard(
                    address: address,
                    onTap: () {
                      addressController.selectGoogleAddress(address);
                    },
                  );
                } else {
                  // If the address is not from the US, return an empty container
                  return Container();
                }
              },
            ),
          ),
        ),
      ],
    );
  }
}
