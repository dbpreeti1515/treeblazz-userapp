import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tree_blazz_01/controllers/user_controller.dart';
import 'package:tree_blazz_01/utils/comman/my_button.dart';
import 'package:tree_blazz_01/utils/comman/shimmer/app_shimmer_effect.dart';
import 'package:tree_blazz_01/utils/constant/app_colors.dart';

import '../../../../../utils/comman/my_text.dart';

class HomeAppBar extends StatelessWidget {
  final bool innerBoxIsScrolled;
  const HomeAppBar({super.key, required this.innerBoxIsScrolled});
  @override
  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    final userController = UserController.instance;

    return SliverAppBar(
      backgroundColor: AppColor.white,
      floating: true,
      toolbarHeight: height * 0.07,
      forceElevated: innerBoxIsScrolled,
      snap: true,
      automaticallyImplyLeading: false,
      surfaceTintColor: Colors.transparent,
      leadingWidth: width / 6.5,
      leading: Padding(
        padding: EdgeInsets.only(
          left: width / 20,
          top: height / 64,
          bottom: 2,
        ),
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
            SizedBox(height: height * 0.002),
            // -- Address
            Obx(
              () {
                if (userController.user.value.address.isNotEmpty) {
                  return MyTextPoppines(
                    text: userController.user.value.address[0].address,
                    fontSize: width * 0.036,
                    fontWeight: FontWeight.w600,
                    maxLines: 1,
                  );
                } else if (userController.userLoading.value) {
                  return AppShimerEffect(
                    width: width,
                    height: height * 0.02,
                    radius: 0,
                  );
                } else {
                  return GestureDetector(
                    onTap: () => Navigator.pushNamed(context, "/myAddress"),
                    child: Row(
                      children: [
                        MyTextPoppines(
                          text: "No Address Found",
                          fontSize: width * 0.032,
                          fontWeight: FontWeight.w600,
                        ),
                        SizedBox(width: width * 0.02),
                        CustomBorderButton(
                          hspacing: width * 0.03,
                          fontSize: width * 0.022,
                          vspacing: height * 0.002,
                          text: "Add",
                          onTap: () =>
                              Navigator.pushNamed(context, "/myAddress"),
                        )
                      ],
                    ),
                  );
                }
              },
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
                onTap: () => Navigator.pushNamed(context, "/favorites"),
                child: Icon(
                  CupertinoIcons.heart_fill,
                  size: width * 0.07,
                  color: AppColor.greyColor,
                ),
              ),
              SizedBox(width: width * 0.02),
              InkWell(
                onTap: () => Navigator.pushNamed(context, "/notification"),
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
    );
  }
}
