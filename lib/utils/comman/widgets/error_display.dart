import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:tree_blazz_01/utils/comman/my_button.dart';
import 'package:tree_blazz_01/utils/comman/my_text.dart';
import 'package:tree_blazz_01/utils/constant/app_colors.dart';
import 'package:tree_blazz_01/utils/constant/app_sizer.dart';

import '../../constant/app_svgs.dart';

class ErrorDisplay extends StatelessWidget {
  final VoidCallback onTap;
  final String errorMessage;
  final double? boxHeight;

  const ErrorDisplay(
      {super.key,
      required this.onTap,
      required this.errorMessage,
      this.boxHeight});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;

    return SizedBox(
      width: width,
      height: boxHeight ?? height * 0.6,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          SvgPicture.asset(
            AppSvg.error,
            width: width * 0.15,
          ),
          SizedBox(height: height * 0.02),
          MyTextPoppines(
            text: 'Oops! Something Went Wrong.',
            fontWeight: FontWeight.w700,
            fontSize: AppSizer.fontSize16,
          ),
          if (errorMessage != "") ...[
            SizedBox(height: height * 0.005),
            SizedBox(
              width: width * 0.6,
              child: MyTextPoppines(
                text: errorMessage,
                textAlign: TextAlign.center,
                fontSize: AppSizer.fontSize11,
                fontWeight: FontWeight.w600,
                color: Colors.grey,
                maxLines: 3,
              ),
            ),
          ],
          SizedBox(height: height * 0.02),
          SizedBox(
            height: height * 0.04,
            width: width * 0.35,
            child: CustomButton(
              text: "Retry".toUpperCase(),
              buttonColor: AppColor.redColor,
              fontColor: AppColor.white,
              onTap: onTap,
              hspacing: width * 0.05,
              vspacing: height * 0.00,
              fontSize: AppSizer.fontSize10,
            ),
          ),
        ],
      ),
    );
  }
}
