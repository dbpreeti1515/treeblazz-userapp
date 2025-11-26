import 'package:flutter/material.dart';
import 'package:tree_blazz_01/utils/comman/my_text.dart';
import 'package:tree_blazz_01/utils/constant/app_colors.dart';

class SwitchButtonWithSubHeading extends StatelessWidget {
  final String title;
  final String subTitle;
  final bool value;
  final Function(bool)? onChanged;

  const SwitchButtonWithSubHeading({
    super.key,
    required this.title,
    required this.subTitle,
    required this.value,
    this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;

    return Padding(
      padding: EdgeInsets.symmetric(vertical: height * 0.01),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              MyTextPoppines(
                text: title,
                fontSize: width * 0.036,
                fontWeight: FontWeight.w600,
                color: Colors.black,
              ),
              Switch(
                value: value,
                activeThumbColor: Colors.white,
                activeTrackColor: AppColor.redColor,
                inactiveThumbColor: AppColor.white,
                trackOutlineColor:
                    WidgetStateProperty.all(Colors.transparent),
                materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                onChanged: onChanged,
              ),
            ],
          ),
          SizedBox(height: height * 0.01),
          MyTextPoppines(
            text: subTitle,
            fontSize: width * 0.03,
            fontWeight: FontWeight.w500,
            color: AppColor.greyColor,
          ),
        ],
      ),
    );
  }
}
