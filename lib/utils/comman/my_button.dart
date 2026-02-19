import 'package:flutter/material.dart';
import 'package:tree_blazz_01/utils/constant/app_colors.dart';
import 'package:tree_blazz_01/utils/comman/my_text.dart';

class CustomButton extends StatelessWidget {
  final double? vspacing;
  final double? hspacing;
  final String text;
  final double? fontSize;
  final Color? buttonColor;
  final Color? fontColor;
  final VoidCallback onTap;
  final double? borderRadiuss;
  final FontWeight? fontWeight;
  const CustomButton(
      {super.key,
      this.vspacing,
      this.hspacing,
      required this.text,
      this.fontSize,
      this.buttonColor,
      this.fontColor,
      required this.onTap,
      this.borderRadiuss,
      this.fontWeight});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(
          vertical: vspacing ?? height * 0.02,
          horizontal: hspacing ?? width * 0.02,
        ),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(borderRadiuss ?? 10),
          color: buttonColor ?? AppColor.redColor,
        ),
        child: Center(
          child: MyTextSansPro(
            text: text,
            fontSize: fontSize ?? width * 0.045,
            fontWeight: fontWeight ?? FontWeight.w600,
            color: fontColor ?? Colors.white,
          ),
        ),
      ),
    );
  }
}

class CustomBorderButton extends StatelessWidget {
  final double? vspacing;
  final double? hspacing;
  final String text;
  final double? fontSize;
  final Color? borderColor;
  final Color? fontColor;
  final VoidCallback onTap;
  final double? borderRadiuss;
  final FontWeight? fontWeight;
  const CustomBorderButton({
    super.key,
    this.vspacing,
    this.hspacing,
    required this.text,
    this.fontSize,
    this.borderColor,
    this.fontColor,
    required this.onTap,
    this.borderRadiuss,
    this.fontWeight,
  });

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(
          vertical: vspacing ?? height * 0.02,
          horizontal: hspacing ?? width * 0.02,
        ),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(borderRadiuss ?? 4),
          border: Border.all(
            color: borderColor ?? AppColor.redColor.withValues(alpha: 0.4),
          ),
        ),
        child: Center(
          child: MyTextPoppines(
            text: text,
            fontSize: fontSize ?? width * 0.036,
            fontWeight: fontWeight ?? FontWeight.w600,
            color: fontColor ?? AppColor.redColor,
          ),
        ),
      ),
    );
  }
}
