import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:tree_blazz_01/utils/comman/my_button.dart';
import 'package:tree_blazz_01/utils/comman/my_text.dart';
import 'package:tree_blazz_01/utils/constant/app_colors.dart';

class AnimationLoaderWidget extends StatelessWidget {
  final String text;
  final String animation;
  final bool? showAction;
  final String? actionText;
  final VoidCallback? onActionTapped;
  const AnimationLoaderWidget({
    super.key,
    required this.text,
    required this.animation,
    this.showAction,
    this.actionText,
    this.onActionTapped,
  });

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    return Center(
      child: Column(
        children: [
          Lottie.asset(animation, width: width * 0.8),
          SizedBox(height: height * 0.02),
          MyTextPoppines(
            text: text,
            fontSize: width * 0.05,
          ),
          SizedBox(height: height * 0.02),
          showAction ?? false
              ? SizedBox(
                  width: width * 0.5,
                  child: CustomBorderButton(
                    borderColor: AppColor.black.withValues(alpha: 0.4),
                    fontColor: AppColor.black.withValues(alpha: 0.8),
                    borderRadiuss: 200,
                    fontSize: width * 0.032,
                    vspacing: height * 0.015,
                    text: actionText!,
                    onTap: onActionTapped!,
                  ),

                  //  OutlinedButton(
                  //   onPressed: onActionTapped,
                  //   child: MyTextPoppines(
                  //     text: actionText!,
                  //   ),
                  // ),
                )
              : const SizedBox(),
        ],
      ),
    );
  }
}
