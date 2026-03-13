import 'package:flutter/material.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:tree_blazz_01/data/models/address_model.dart';
import 'package:tree_blazz_01/utils/comman/my_text.dart';
import 'package:tree_blazz_01/utils/constant/app_colors.dart';

class OrderDetailAddressCard extends StatelessWidget {
  final AddressModel deliveryAddress;
  const OrderDetailAddressCard({super.key, required this.deliveryAddress});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;

    return Padding(
      padding: EdgeInsets.symmetric(
        vertical: height * 0.01,
        horizontal: width * 0.045,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: height * 0.01),
          MyTextPoppines(
            text: "Delivery At",
            fontSize: width * 0.04,
            fontWeight: FontWeight.w600,
          ),
          SizedBox(height: height * 0.02),
          Container(
            width: width,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(width * 0.03),
              color: AppColor.white,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    SizedBox(
                      width:width * 0.7,
                      child: MyTextPoppines(
                        text: deliveryAddress.userName!,
                        fontSize: width * 0.045,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    SizedBox(width: width * 0.04),
                    Container(
                      padding: EdgeInsets.symmetric(
                        vertical: height * 0.006,
                        horizontal: width * 0.03,
                      ),
                      decoration: BoxDecoration(
                          color: AppColor.greyColor.withValues(alpha: 0.2)),
                      child: MyTextPoppines(
                        text: "HOME",
                        fontSize: width * 0.022,
                        fontWeight: FontWeight.w600,
                        color: AppColor.black.withValues(alpha: 0.6),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: height * 0.02),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(
                      Icons.location_history,
                      size: width * 0.05,
                      color: AppColor.redColor,
                    ),
                    SizedBox(width: width * 0.03),
                    Expanded(
                      child: MyTextPoppines(
                        text: deliveryAddress.address.isNotEmpty
                            ? deliveryAddress.address
                            : "${deliveryAddress.city} ${deliveryAddress.state}",
                        fontSize: width * 0.03,
                        fontWeight: FontWeight.w500,
                        color: AppColor.black,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: height * 0.015),
                if (deliveryAddress.phoneNumber != null &&
                    deliveryAddress.phoneNumber!.isNotEmpty)
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Icon(
                        Iconsax.call_copy,
                        size: width * 0.04,
                        color: AppColor.redColor,
                      ),
                      SizedBox(width: width * 0.03),
                      Expanded(
                        child: MyTextPoppines(
                          text: deliveryAddress.phoneNumber!,
                          fontSize: width * 0.03,
                          fontWeight: FontWeight.w500,
                          color: AppColor.black,
                        ),
                      ),
                    ],
                  ),
                SizedBox(height: height * 0.015),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
