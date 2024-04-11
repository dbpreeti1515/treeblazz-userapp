import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:tree_blazz_01/utils/constant/app_colors.dart';

import '../../../../../utils/comman/my_text.dart';

class HomeAppBar extends StatelessWidget implements PreferredSizeWidget {
  const HomeAppBar({
    super.key,
  }) : preferredSize = const Size.fromHeight(kToolbarHeight);
  @override
  final Size preferredSize;
  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    return PreferredSize(
      preferredSize: preferredSize,
      child: Column(
        children: [
          AppBar(
            toolbarHeight: preferredSize.height,
            automaticallyImplyLeading: false,
            surfaceTintColor: Colors.transparent,
            backgroundColor: Colors.transparent,
            elevation: 0.0,
            leadingWidth: width / 6.5,
            leading: Padding(
              padding: EdgeInsets.only(left: width / 20, top: height / 64),
              child: InkWell(
                onTap: () => Navigator.pushNamed(context, "/myAddress"),
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(width * 0.036),
                    color: Colors.black,
                  ),
                  child: Icon(
                    CupertinoIcons.location_solid,
                    color: Colors.white,
                    size: width / 16,
                  ),
                ),
              ),
            ),
            title: Padding(
              padding: EdgeInsets.only(top: height * 0.01),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: height * 0.005),
                  MyTextPoppines(
                    text: "Delivery to",
                    fontSize: width * 0.035,
                    fontWeight: FontWeight.w500,
                    color: AppColor.greyColor,
                  ),
                  SizedBox(height: height * 0.001),
                  MyTextPoppines(
                    text: "New York, USA",
                    fontSize: width * 0.045,
                    fontWeight: FontWeight.w500,
                    color: Colors.black,
                  ),
                ],
              ),
            ),
            actions: [
              Padding(
                padding: EdgeInsets.only(top: width * 0.05),
                child: Row(
                  children: [
                    InkWell(
                      onTap: () => Navigator.pushNamed(context, "/favorite"),
                      child: Icon(
                        CupertinoIcons.heart_fill,
                        size: width * 0.07,
                        color: AppColor.greyColor,
                      ),
                    ),
                    SizedBox(width: width * 0.02),
                    InkWell(
                      onTap: () =>
                          Navigator.pushNamed(context, "/notification"),
                      child: Icon(
                        CupertinoIcons.bell_fill,
                        size: width * 0.07,
                        color: AppColor.greyColor,
                      ),
                    ),
                    SizedBox(width: width * 0.04),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
