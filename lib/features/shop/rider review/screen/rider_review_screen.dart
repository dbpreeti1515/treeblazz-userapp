import 'package:flutter/material.dart';
import 'package:tree_blazz_01/features/shop/rider%20review/widget/rider_rating_bar.dart';
import 'package:tree_blazz_01/utils/constant/app_colors.dart';
import 'package:tree_blazz_01/utils/constant/app_images.dart';
import 'package:tree_blazz_01/utils/comman/my_appbar.dart';
import 'package:tree_blazz_01/utils/comman/my_button.dart';

import '../../../../utils/comman/my_text.dart';
import '../widget/rider_textfield.dart';
import '../widget/rider_tipbar.dart';

class RiderReviewScreen extends StatelessWidget {
  static const String routeName = '/riderReview';
  const RiderReviewScreen({super.key});

  @override
  Widget build(BuildContext context) {
    TextEditingController controller = TextEditingController();
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    return Scaffold(
      appBar: const MyAppBar(text: "Rider Review"),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(
            vertical: height * 0.01,
            horizontal: width * 0.045,
          ),
          child: Column(
            children: [
              Align(
                alignment: Alignment.center,
                child: Container(
                  width: width * 0.25,
                  height: height * 0.12,
                  decoration: BoxDecoration(
                    border: Border.all(),
                    shape: BoxShape.circle,
                    image: const DecorationImage(
                      image: AssetImage(AppImages.man),
                    ),
                  ),
                ),
              ),
              SizedBox(height: height * 0.015),
              MyTextSansPro(
                text: "William",
                fontSize: width * 0.065,
                fontWeight: FontWeight.w500,
              ),
              MyTextSansPro(
                text: "Rider",
                fontSize: width * 0.038,
                fontWeight: FontWeight.w500,
              ),
              SizedBox(height: height * 0.015),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CircleAvatar(
                    radius: width * 0.012,
                    backgroundColor: AppColor.green,
                  ),
                  SizedBox(width: width * 0.02),
                  MyTextSansPro(
                    text: "Order Delivered",
                    fontSize: width * 0.04,
                    color: AppColor.green,
                    fontWeight: FontWeight.w600,
                  ),
                ],
              ),
              SizedBox(height: height * 0.03),
              MyTextSansPro(
                text: "Please Rate Delivery",
                fontSize: width * 0.047,
                color: AppColor.black,
                fontWeight: FontWeight.w500,
              ),
              SizedBox(height: height * 0.005),
              RiderRatingBar(
                ratingVal: 4,
                onRatingUpdate: (_) {},
              ),
              SizedBox(height: height * 0.03),
              const RiderReviewTipBar(),
              SizedBox(height: height * 0.03),
              RiderReviewTextField(controller: controller),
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
            height: height * 0.075,
            child: CustomButton(
              text: "Submit",
              onTap: () => Navigator.of(context).pop(),
              vspacing: height * 0.02,
              fontSize: width * 0.05,
            ),
          ),
        ),
      ),
    );
  }
}
