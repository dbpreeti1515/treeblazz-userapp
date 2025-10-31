import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:tree_blazz_01/utils/constant/app_colors.dart';
import 'package:tree_blazz_01/utils/comman/my_appbar.dart';
import 'package:tree_blazz_01/utils/comman/my_text.dart';
import 'package:tree_blazz_01/utils/comman/my_textfeild.dart';
import 'package:tree_blazz_01/utils/extensions/extensions.dart';

import '../../../../../utils/comman/my_button.dart';

class AddAddressScreen extends StatelessWidget {
  static const String routeName = '/addAddress';
  const AddAddressScreen({super.key});

  @override
  Widget build(BuildContext context) {
    TextEditingController nameController = TextEditingController();
    TextEditingController phoneController = TextEditingController();

    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    return Scaffold(
      backgroundColor: AppColor.scaffoldBg,
      appBar: const MyAppBar(text: "Add Address"),
      body: Padding(
        padding: EdgeInsets.symmetric(
          vertical: height * 0.02,
          horizontal: width * 0.06,
        ),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Map
              Container(
                width: width,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(width * 0.02),
                  color: AppColor.white,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: width,
                      height: height * 0.23,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(width * 0.02),
                        image: const DecorationImage(
                          image: AssetImage("assets/img/g_map_view.jpg"),
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                    Padding(
                      padding: EdgeInsets.symmetric(
                        vertical: height * 0.02,
                        horizontal: width * 0.04,
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          MyTextSansPro(
                            text: "Choose Location",
                            fontSize: width * 0.045,
                            fontWeight: FontWeight.w500,
                            color: AppColor.greyColor,
                          ),
                          InkWell(
                            onTap: () =>
                                context.pushNamedRoute("/addNewAddress"),
                            child: Icon(
                              CupertinoIcons.forward,
                              size: width * 0.06,
                              color: AppColor.greyColor,
                            ),
                          )
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: height * 0.03),
              MyTextSansPro(
                text: "Contact",
                fontSize: width * 0.06,
                fontWeight: FontWeight.w500,
                color: AppColor.darkBlue,
              ),
              MyTextFeild(
                controller: nameController,
                headingText: "Full Name",
                hintText: "John Doe",
                fillColor: AppColor.white,
              ),
              MyTextFeild(
                controller: phoneController,
                headingText: "Phone Number",
                hintText: " +91 75849-45678",
                fillColor: AppColor.white,
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: width * 0.062,
            vertical: height * 0.02,
          ),
          child: SizedBox(
            height: height * 0.07,
            child: CustomButton(
              text: "Continue",
              onTap: () => context.pushNamedRoute("/addNewAddress"),
              vspacing: height * 0.02,
              fontSize: width * 0.043,
            ),
          ),
        ),
      ),
    );
  }
}
