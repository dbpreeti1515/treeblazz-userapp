import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../../res/comman/my_text.dart';

class BuildProfileCard extends StatelessWidget {
  final String heading;
  final VoidCallback onTap;
  final Color? headingColor;
  final bool? isArrow;
  const BuildProfileCard({
    super.key,
    required this.heading,
    required this.onTap,
    this.headingColor,
    this.isArrow,
  });

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    return InkWell(
      onTap: onTap,
      child: Container(
        width: width,
        height: height * 0.09,
        margin: EdgeInsets.only(bottom: height * 0.02),
        decoration: BoxDecoration(
          color: const Color.fromARGB(255, 241, 241, 241),
          borderRadius: BorderRadius.circular(10),
          border: Border.all(
            color: const Color.fromARGB(255, 192, 190, 190),
          ),
        ),
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: width * 0.03),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              MyTextPoppines(
                text: heading,
                fontSize: width * 0.04,
                fontWeight: FontWeight.w600,
                color: headingColor ?? Colors.black,
              ),
              isArrow ?? true
                  ? Icon(
                      CupertinoIcons.forward,
                      size: width * 0.08,
                    )
                  : const SizedBox(),
            ],
          ),
        ),
      ),
    );
  }
}
