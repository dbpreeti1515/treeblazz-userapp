import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:tree_blazz_01/features/dynamic/search/widget/search_textfeild.dart';
import 'package:tree_blazz_01/res/constant/app_colors.dart';
import 'package:tree_blazz_01/res/comman/my_appbar.dart';

import '../../../../../res/comman/app_toastbar.dart';
import '../../../../../res/comman/my_button.dart';
import '../../../../../res/comman/my_text.dart';

class AddNewAddresScreen extends StatelessWidget {
  static const String routeName = '/addNewAddress';
  const AddNewAddresScreen({super.key});

  @override
  Widget build(BuildContext context) {
    TextEditingController searchController = TextEditingController();
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    return Scaffold(
      backgroundColor: AppColor.scaffoldBg,
      appBar: const MyAppBar(text: "Add New Address"),
      body: Padding(
        padding: EdgeInsets.symmetric(
          vertical: height * 0.02,
          horizontal: width * 0.06,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SearchTextFeild(
              controller: searchController,
            ),
            SizedBox(height: height * 0.04),
            MyTextSansPro(
              text: "Suggested Address",
              fontSize: width * 0.05,
              fontWeight: FontWeight.w500,
              color: AppColor.darkBlue,
            ),
            SizedBox(height: height * 0.01),
            Expanded(
              child: ListView.builder(
                itemCount: 4,
                itemBuilder: (context, index) {
                  return const AddressCard();
                },
              ),
            ),
            SizedBox(height: height * 0.01),
            CustomButton(
              text: "Add Address",
              onTap: () {
                ToastBar.show(context, "Address Added Sucessfully");
                Navigator.of(context).pop();
                Navigator.of(context).pop();
              },
              vspacing: height * 0.02,
              fontSize: width * 0.043,
            ),
          ],
        ),
      ),
    );
  }
}

class AddressCard extends StatelessWidget {
  const AddressCard({super.key});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    return Container(
      margin: EdgeInsets.symmetric(vertical: height * 0.007),
      padding: EdgeInsets.symmetric(
        vertical: height * 0.015,
        horizontal: width * 0.035,
      ),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(width * 0.02),
        color: AppColor.white,
      ),
      child: Row(
        children: [
          Icon(
            CupertinoIcons.location_solid,
            size: width * 0.06,
          ),
          SizedBox(width: width * 0.02),
          SizedBox(
            width: width * 0.7,
            child: MyTextSansPro(
              text:
                  "13, 13th Cross 4th Main, Opp S R Nagar Telephone Exchange, Sampangirama Nagar",
              color: AppColor.black.withOpacity(0.8),
              fontSize: width * 0.035,
              maxLines: 10,
            ),
          ),
        ],
      ),
    );
  }
}
