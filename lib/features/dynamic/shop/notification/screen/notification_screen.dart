import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:tree_blazz_01/utils/comman/my_appbar.dart';

import '../../../../../utils/constant/app_colors.dart';
import '../../../../../utils/constant/app_images.dart';
import '../../../../../utils/comman/my_text.dart';

class NotificationScreen extends StatelessWidget {
  static const String routeName = '/notification';
  const NotificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    return Scaffold(
      appBar: const MyAppBar(text: "Notifications"),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: width * 0.045),
        child: Column(
          children: [
            Expanded(
              child: ListView.builder(
                itemCount: 5,
                itemBuilder: (context, index) {
                  return const NotificationsCard();
                },
              ),
            )
          ],
        ),
      ),
    );
  }
}

class NotificationsCard extends StatelessWidget {
  const NotificationsCard({super.key});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    return Container(
      margin: EdgeInsets.symmetric(
        vertical: height * 0.01,
      ),
      padding: EdgeInsets.symmetric(
        vertical: height * 0.014,
        horizontal: width * 0.03,
      ),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(width * 0.03),
        border: Border.all(
          color: AppColor.lightPink,
        ),
        color: Colors.white,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          MyTextPoppines(
            text: "12:00 PM     ",
            fontSize: width * 0.028,
            fontWeight: FontWeight.w600,
            color: AppColor.black,
          ),
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              // Product Img
              Container(
                width: width * 0.19,
                height: height * 0.075,
                decoration: BoxDecoration(
                  color: AppColor.black,
                  // border: Border.all(
                  //   color: AppColor.lightPink,
                  // ),
                  borderRadius: BorderRadius.circular(width * .02),
                  image: const DecorationImage(
                    image: AssetImage(AppImages.organicCBDFlower),
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              SizedBox(width: width * 0.04),
              // Product Details
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  MyTextPoppines(
                    text: "Flowers",
                    fontSize: width * 0.035,
                    fontWeight: FontWeight.w600,
                    color: AppColor.redColor,
                  ),
                  SizedBox(height: height * 0.003),
                  SizedBox(
                    width: width * 0.55,
                    child: MyTextPoppines(
                      text: "Organic CBD Flower Cured with Terpenes",
                      fontSize: width * 0.028,
                      fontWeight: FontWeight.w500,
                      maxLines: 1,
                      color: AppColor.black,
                    ),
                  ),
                  SizedBox(height: height * 0.018),
                ],
              )
            ],
          ),
        ],
      ),
    );
  }
}
