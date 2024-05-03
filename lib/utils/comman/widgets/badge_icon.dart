import 'package:badges/badges.dart' as badges;
import 'package:flutter/widgets.dart';
import 'package:tree_blazz_01/utils/comman/my_text.dart';
import 'package:tree_blazz_01/utils/constant/app_colors.dart';

class BadgeIcon extends StatelessWidget {
  final String text;
  final IconData icon;
  final Color iconColor;
  const BadgeIcon({
    super.key,
    required this.text,
    required this.icon,
    required this.iconColor,
  });

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    return badges.Badge(
      badgeContent: MyTextPoppines(
        text: text,
        color: AppColor.white,
        fontWeight: FontWeight.w600,
        fontSize: width * 0.03,
      ),
      badgeStyle: const badges.BadgeStyle(
        badgeColor: AppColor.redColor,
        padding: EdgeInsets.all(5),
      ),
      child: Icon(
        icon,
        color: iconColor,
      ),
    );
  }
}
