import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tree_blazz_01/features/dynamic/address/controller/address_controller.dart';
import 'package:tree_blazz_01/utils/constant/app_colors.dart';
import 'package:tree_blazz_01/utils/comman/my_appbar.dart';
import 'package:tree_blazz_01/utils/comman/my_button.dart';
import 'package:tree_blazz_01/utils/comman/my_text.dart';
import 'package:tree_blazz_01/utils/extensions/extensions.dart';

import '../widgets/my_address_addres_card.dart';

class MyAddressScreen extends StatefulWidget {
  final bool? isFromCart;
  static const String routeName = '/myAddress';
  const MyAddressScreen({
    super.key,
    this.isFromCart,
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
    return Scaffold(
      //  backgroundColor: AppColor.scaffoldBg,
      appBar: const MyAppBar(text: "Manage addresses"),
      body: Padding(
        padding: EdgeInsets.symmetric(
          vertical: height * 0.01,
          horizontal: width * 0.045,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            MyTextPoppines(
              text: "Default",
              fontSize: width * 0.028,
              fontWeight: FontWeight.w500,
              color: AppColor.redColor,
            ),
            MyTextSansPro(
              text: "Banglore-45300",
              fontSize: width * 0.04,
              fontWeight: FontWeight.w600,
            ),
            SizedBox(
              width: width * 0.6,
              child: MyTextSansPro(
                text:
                    "13, 13th Cross 4th Main, Opp S R Nagar Telephone Exchange, Sampangirama Nagar",
                fontSize: width * 0.035,
                color: AppColor.greyColor,
                fontWeight: FontWeight.w500,
                maxLines: 10,
              ),
            ),
            SizedBox(height: height * 0.02),
            Expanded(
              child: ListView.builder(
                itemCount: 4,
                itemBuilder: (context, index) {
                  return MyAddressAddressCard(
                    isAddSelected: selectedIndex == index,
                    onTap: () {
                      setState(() => selectedIndex = index);
                    },
                  );
                },
              ),
            ),
            SizedBox(height: height * 0.02),
            CustomButton(
              text: "Add New Address",
              onTap: () => context.pushNamedRoute("/addNewAddress"),
              // buttonColor: AppColor.black,
            ),
            widget.isFromCart ?? false
                ? SizedBox(height: height * 0.01)
                : const SizedBox(),
            widget.isFromCart ?? false
                ? CustomButton(
                    text: "Continue",
                    onTap: () => Navigator.of(context).pop(),
                    vspacing: height * 0.02,
                    fontSize: width * 0.043,
                  )
                : const SizedBox(),
          ],
        ),
      ),
    );
  }
}
