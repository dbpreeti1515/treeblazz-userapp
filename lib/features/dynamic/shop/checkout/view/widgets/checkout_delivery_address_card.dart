import 'package:flutter/material.dart';
import 'package:tree_blazz_01/features/dynamic/personalization/address/view/screens/my_address_screen.dart';
import 'package:tree_blazz_01/utils/constant/app_colors.dart';
import 'package:tree_blazz_01/utils/comman/my_text.dart';
import 'package:tree_blazz_01/utils/extensions/extensions.dart';

class CheckoutDeliveryAddressCard extends StatelessWidget {
  const CheckoutDeliveryAddressCard({super.key});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        MyTextSansPro(
          text: "Delivery Address",
          fontSize: width * 0.048,
          fontWeight: FontWeight.w600,
        ),
        SizedBox(height: height * 0.02),
        Container(
          width: width,
          padding: EdgeInsets.symmetric(
            vertical: height * 0.02,
            horizontal: width * 0.045,
          ),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(width * 0.03),
            color: AppColor.white,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  MyTextPoppines(
                    text: "Home",
                    fontSize: width * 0.04,
                    fontWeight: FontWeight.w600,
                  ),
                  InkWell(
                    onTap: () {
                      Navigator.of(context).pushScreen(
                        const MyAddressScreen(
                          isFromCart: true,
                        ),
                      );
                    },
                    //  onTap: () => context.pushNamedRoute("/myAddress"),
                    child: Icon(
                      Icons.edit,
                      size: width * 0.05,
                      color: AppColor.greyColor,
                    ),
                  ),
                ],
              ),
              SizedBox(height: height * 0.012),
              MyTextPoppines(
                text: "Amber Pearson (+91-86395385)",
                fontSize: width * 0.032,
                fontWeight: FontWeight.w500,
                color: AppColor.greyColor,
              ),
              SizedBox(height: height * 0.005),
              MyTextPoppines(
                text: "72th Church Gate, Mumbai",
                fontSize: width * 0.032,
                fontWeight: FontWeight.w500,
                color: AppColor.greyColor,
              ),
            ],
          ),
        ),
      ],
    );
  }
}
