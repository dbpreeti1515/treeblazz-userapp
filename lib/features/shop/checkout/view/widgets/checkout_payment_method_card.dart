import 'package:flutter/material.dart';
import 'package:tree_blazz_01/utils/constant/app_colors.dart';
import 'package:tree_blazz_01/utils/comman/my_text.dart';

class CheckoutPaymentMethodCard extends StatelessWidget {
  const CheckoutPaymentMethodCard({super.key});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        MyTextSansPro(
          text: "Payment Method",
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
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Icon(
                    Icons.credit_card,
                    size: width * 0.1,
                    color: AppColor.black,
                  ),
                  SizedBox(width: width * 0.04),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      MyTextSansPro(
                        text: "Amber Pearson",
                        fontSize: width * 0.045,
                        fontWeight: FontWeight.w600,
                      ),
                      SizedBox(height: height * 0.005),
                      MyTextSansPro(
                        text: "4563 XXXX XXXX 2988",
                        fontSize: width * 0.04,
                        fontWeight: FontWeight.w500,
                        color: AppColor.greyColor,
                      ),
                    ],
                  ),
                ],
              ),
              Icon(
                Icons.edit,
                size: width * 0.06,
                color: AppColor.greyColor,
              ),
            ],
          ),
        ),
      ],
    );
  }
}
