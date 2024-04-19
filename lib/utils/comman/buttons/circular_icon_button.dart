import 'package:flutter/material.dart';

class AppCircularIcon extends StatelessWidget {
  final double iconSize;
  final Color backgroundColor;
  final Color iconColor;
  final IconData icon;
  final VoidCallback onTap;
  const AppCircularIcon(
      {super.key,
      required this.iconSize,
      required this.backgroundColor,
      required this.iconColor,
      required this.icon,
      required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        width: iconSize * 1.7,
        height: iconSize * 1.7,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: backgroundColor,
        ),
        child: Icon(
          icon,
          size: iconSize,
          color: iconColor,
        ),
      ),
    );
  }
}
