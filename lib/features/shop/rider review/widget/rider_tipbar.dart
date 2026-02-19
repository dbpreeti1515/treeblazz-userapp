import 'package:flutter/material.dart';
import 'package:tree_blazz_01/utils/constant/app_colors.dart';

import '../../../../utils/comman/my_text.dart';

class RiderReviewTipBar extends StatefulWidget {
  const RiderReviewTipBar({super.key});

  @override
  State<RiderReviewTipBar> createState() => _RiderReviewTipBarState();
}

class _RiderReviewTipBarState extends State<RiderReviewTipBar> {
  int selectedIndex = 0;
  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    List<String> tips = [
      "No Tip",
      "\$5",
      "\$10",
      "\$15",
      "\$20",
    ];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        MyTextPoppines(
          text: "Add Tip",
          fontSize: width * 0.04,
          fontWeight: FontWeight.w500,
        ),
        SizedBox(height: height * 0.015),
        SizedBox(
          height: height * 0.05,
          child: ListView.builder(
            itemCount: tips.length,
            scrollDirection: Axis.horizontal,
            itemBuilder: (context, index) {
              return buildBox(
                selectedIndex == index,
                tips[index],
                onTap: () {
                  setState(() {
                    selectedIndex = index;
                  });
                },
              );
            },
          ),
        )
      ],
    );
  }

  Widget buildBox(bool isSelected, String text, {required VoidCallback onTap}) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;

    return InkWell(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 400),
        margin: EdgeInsets.only(right: width * 0.04),
        padding: EdgeInsets.symmetric(
            vertical: height * 0.01, horizontal: width * 0.035),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(width * 0.015),
          color: isSelected
              ? AppColor.redColor
              : AppColor.greyColor.withValues(alpha: 0.2),
        ),
        child: MyTextPoppines(
          text: text,
          color: isSelected
              ? AppColor.white
              : AppColor.black.withValues(alpha: 0.5),
          fontSize: width * 0.04,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }
}
