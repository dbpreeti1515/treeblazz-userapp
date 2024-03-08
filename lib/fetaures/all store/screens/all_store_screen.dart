import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/widgets.dart';
import 'package:tree_blazz_01/res/comman/app_colors.dart';
import 'package:tree_blazz_01/res/comman/app_images.dart';
import 'package:tree_blazz_01/res/comman/my_appbar.dart';
import 'package:tree_blazz_01/res/comman/my_text.dart';

class AllStoreScreen extends StatelessWidget {
  static const String routeName = '/allStore';
  const AllStoreScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    return Scaffold(
      appBar: const MyAppBar(text: "AllStore"),
      body: Padding(
        padding: EdgeInsets.symmetric(
          vertical: height * 0.02,
          horizontal: width * 0.045,
        ),
        child: Column(
          children: [
            MyTextPoppines(
              text: "Our Stores",
              fontSize: width * 0.05,
              fontWeight: FontWeight.w600,
              color: AppColor.redColor,
            ),
            StoreCard()
          ],
        ),
      ),
    );
  }
}

class StoreCard extends StatelessWidget {
  const StoreCard({super.key});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    return Container(
      padding: EdgeInsets.symmetric(
        vertical: height * 0.01,
        horizontal: width * .01,
      ),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(width * 0.03),
        color: AppColor.black,
      ),
      child: Column(
        children: [
          Positioned(
            bottom: 0,
            child: MyTextPoppines(
              text: "Madbrain Veg Store",
              color: AppColor.white,
              fontSize: width * 0.04,
            ),
          )
        ],
      ),
    );
  }
}
