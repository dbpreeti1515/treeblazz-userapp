import 'package:flutter/material.dart';
import 'package:tree_blazz_01/res/comman/app_colors.dart';
import 'package:tree_blazz_01/res/comman/my_appbar.dart';
import 'package:tree_blazz_01/res/comman/my_redbutton.dart';
import 'package:tree_blazz_01/res/comman/my_text.dart';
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
    return Scaffold(
      backgroundColor: AppColor.scaffoldBg,
      appBar: const MyAppBar(text: "My Address"),
      body: Padding(
        padding: EdgeInsets.symmetric(
          vertical: height * 0.02,
          horizontal: width * 0.06,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            MyTextPoppines(
              text: "All Address",
              fontSize: width * 0.045,
              fontWeight: FontWeight.w600,
            ),
            SizedBox(height: height * 0.01),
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
              onTap: () => context.pushNamedRoute("/addAddress"),
              vspacing: height * 0.02,
              fontSize: width * 0.043,
              buttonColor: AppColor.black,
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
