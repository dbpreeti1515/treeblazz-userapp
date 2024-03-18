import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tree_blazz_01/res/constant/app_colors.dart';

import '../../../../../provider/notifiers/cart_notifier.dart';
import '../../../../../res/comman/my_text.dart';

class CartIncDecButtonStyle1 extends StatelessWidget {
  const CartIncDecButtonStyle1({super.key});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    final notifer = context.watch<CartNotifier>();
    return Container(
      width: width * 0.35,
      height: height * 0.06,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(width * 0.016),
        color: AppColor.white,
        border: Border.all(
          width: 0.9,
          color: AppColor.greyColor,
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          InkWell(
            onTap: () => notifer.cartQuantityDec(),
            child: Icon(
              Icons.remove,
              size: width * 0.05,
            ),
          ),
          Container(
            width: width * 0.1,
            height: height * 0.06,
            decoration: BoxDecoration(
              border: Border.all(
                width: 0.9,
                color: AppColor.greyColor.withOpacity(0.4),
              ),
            ),
            child: Center(
              child: MyTextPoppines(
                text: notifer.initialQuantity.toString(),
                fontSize: width * 0.04,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          InkWell(
              onTap: () => notifer.cartQuantityInc(),
              child: Icon(
                Icons.add,
                size: width * 0.05,
              )),
        ],
      ),
    );
  }
}

class CartIncDecButtonStyle2 extends StatelessWidget {
  const CartIncDecButtonStyle2({super.key});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final notifer = context.watch<CartNotifier>();

    return Row(
      children: [
        InkWell(
          onTap: () => notifer.cartQuantityDec(),
          child: CircleAvatar(
            radius: width * 0.022,
            backgroundColor: AppColor.redColor.withOpacity(0.1),
            child: Icon(
              Icons.remove,
              size: width * 0.032,
              color: AppColor.redColor,
            ),
          ),
        ),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: width * 0.013),
          child: MyTextPoppines(
            text: notifer.initialQuantity.toString(),
            fontSize: width * 0.045,
            color: AppColor.redColor,
            fontWeight: FontWeight.w600,
          ),
        ),
        InkWell(
          onTap: () => notifer.cartQuantityInc(),
          child: CircleAvatar(
            radius: width * 0.022,
            backgroundColor: AppColor.redColor,
            child: Icon(
              Icons.add,
              size: width * 0.032,
              color: AppColor.white,
            ),
          ),
        ),
        SizedBox(width: width * 0.05),
      ],
    );
  }
}
