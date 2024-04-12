import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:tree_blazz_01/data/models/address_model.dart';
import 'package:tree_blazz_01/utils/constant/app_colors.dart';
import 'package:tree_blazz_01/utils/comman/my_button.dart';
import 'package:tree_blazz_01/utils/comman/my_text.dart';

class MyAddressAddressCard extends StatelessWidget {
  final bool isAddSelected;
  final VoidCallback onTap;
  const MyAddressAddressCard(
      {super.key, required this.isAddSelected, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    return Container(
      padding: EdgeInsets.symmetric(
        vertical: height * 0.025,
        horizontal: width * 0.04,
      ),
      margin: EdgeInsets.symmetric(vertical: height * 0.01),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(width * 0.02),
        color: AppColor.scaffoldBg,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          InkWell(
            onTap: onTap,
            child: Container(
              width: width * 0.05,
              height: height * 0.03,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: isAddSelected
                      ? AppColor.redColor
                      : AppColor.greyColor.withOpacity(0.5),
                ),
              ),
              child: isAddSelected
                  ? Center(
                      child: CircleAvatar(
                        radius: width * 0.015,
                        backgroundColor: AppColor.redColor,
                      ),
                    )
                  : null,
            ),
          ),
          SizedBox(width: width * 0.04),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                MyTextSansPro(
                  text: "Banglore-45300",
                  fontSize: width * 0.045,
                  fontWeight: FontWeight.w600,
                ),
                SizedBox(height: height * 0.02),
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
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    CustomButton(
                      text: "Edit",
                      onTap: () {},
                      vspacing: height * 0.008,
                      hspacing: width * 0.07,
                      fontSize: width * 0.04,
                      buttonColor: AppColor.white,
                      fontColor: AppColor.redColor,
                      borderRadiuss: width * 0.004,
                    ),
                    CustomButton(
                      text: "Delete",
                      onTap: () {},
                      vspacing: height * 0.008,
                      hspacing: width * 0.06,
                      fontSize: width * 0.04,
                      buttonColor: AppColor.white,
                      fontColor: AppColor.black,
                      borderRadiuss: width * 0.004,
                    )
                  ],
                )
              ],
            ),
          )
        ],
      ),
    );
  }
}

class NewAddressCard extends StatefulWidget {
  final bool isAddSelected;
  final VoidCallback onTap;
  final AddressModel address;
  final VoidCallback onIconTap;
  const NewAddressCard({
    super.key,
    required this.isAddSelected,
    required this.onTap,
    required this.address,
    required this.onIconTap,
  });

  @override
  State<NewAddressCard> createState() => _NewAddressCardState();
}

class _NewAddressCardState extends State<NewAddressCard> {
  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    return GestureDetector(
      onTap: widget.onTap,
      child: Container(
        padding: EdgeInsets.symmetric(
          vertical: height * 0.02,
          horizontal: width * 0.04,
        ),
        margin: EdgeInsets.symmetric(vertical: height * 0.01),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(width * 0.02),
          color: AppColor.scaffoldBg,
          border: Border.all(
            color:
                widget.isAddSelected ? AppColor.redColor : Colors.transparent,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            // -- Default Address + Selected Address
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Visibility(
                  visible: widget.address.isDefault,
                  child: MyTextPoppines(
                    text: "Default",
                    fontSize: width * 0.028,
                    fontWeight: FontWeight.w500,
                    color: AppColor.redColor,
                  ),
                ),
                Visibility(
                  visible: widget.isAddSelected,
                  child: Container(
                    padding: EdgeInsets.symmetric(
                      vertical: height * 0.005,
                      horizontal: width * 0.05,
                    ),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(40),
                      color: AppColor.redColor,
                    ),
                    child: MyTextPoppines(
                      text: "Selected",
                      fontSize: width * 0.024,
                      fontWeight: FontWeight.w600,
                      color: AppColor.white,
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: height * 0.01),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Row(
                    //   children: [
                    //     Icon(Iconsax.user_copy, size: width * 0.065),
                    //     SizedBox(width: width * 0.03),
                    //     Column(
                    //       crossAxisAlignment: CrossAxisAlignment.start,
                    //       children: [
                    MyTextPoppines(
                      text: widget.address.userName!.isNotEmpty
                          ? widget.address.userName!
                          : "Null",
                      fontSize: width * 0.036,
                      fontWeight: FontWeight.w600,
                    ),
                    // SizedBox(height: height * 0.008),
                    // MyTextPoppines(
                    //   text: widget.address.phoneNumber!.isNotEmpty
                    //       ? widget.address.phoneNumber!
                    //       : "",
                    //   fontSize: width * 0.03,
                    //   fontWeight: FontWeight.w600,
                    // ),
                    //       ],
                    //     ),
                    //   ],
                    // ),
                    SizedBox(height: height * 0.01),
                    // Row(
                    //   children: [
                    //     Icon(Iconsax.location_copy, size: width * 0.05),
                    //     SizedBox(width: width * 0.05),
                    SizedBox(
                      width: width * 0.6,
                      child: MyTextPoppines(
                        text: widget.address.address,
                        fontSize: width * 0.028,
                        color: const Color.fromARGB(255, 136, 136, 136),
                        fontWeight: FontWeight.w500,
                        maxLines: 4,
                      ),
                    ),
                  ],
                ),
                //   ],
                // ),
                InkWell(
                  onTap: widget.onIconTap,
                  child: SizedBox(
                    width: width * 0.15,
                    height: height * 0.05,
                    child:
                        Icon(CupertinoIcons.chevron_right, size: width * 0.05),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
