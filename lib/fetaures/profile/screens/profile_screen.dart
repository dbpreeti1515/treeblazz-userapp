import 'package:flutter/material.dart';
import 'package:tree_blazz_01/res/comman/app_colors.dart';
import 'package:tree_blazz_01/res/comman/app_images.dart';
import 'package:tree_blazz_01/res/comman/my_appbar.dart';

import '../../../res/comman/my_text.dart';
import '../widgets/profile_card_widget.dart';

class ProfileScreen extends StatelessWidget {
  static const String routeName = '/profile';
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;

    List<String> profileOptions = [
      "Delivery Address",
      "Change Password",
      "Help",
      "Change Password",
      "Terms and Conditions",
      "Privacy Polices",
      "FAQ",
      "Rate Our Application",
      "Sign Out"
    ];
    return Scaffold(
      appBar: const MyAppBar(text: "Profile"),
      body: Padding(
        padding: EdgeInsets.symmetric(
          vertical: height * 0.03,
          horizontal: width * 0.045,
        ),
        child: Column(
          children: [
            // Profile details
            Container(
              width: width,
              height: height * 0.13,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                color: const Color.fromARGB(255, 209, 209, 209),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: width * 0.03),
                        child: CircleAvatar(
                          radius: width * 0.09,
                          backgroundImage: AssetImage(AppImages.man),
                        ),
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(height: height * 0.028),
                          MyTextPoppines(
                            text: "Jhon Doe",
                            fontSize: width * 0.048,
                            fontWeight: FontWeight.w600,
                          ),
                          SizedBox(height: height * 0.008),
                          MyTextPoppines(
                            text: "+1252051511",
                            fontSize: width * 0.035,
                            fontWeight: FontWeight.w500,
                            color: const Color.fromARGB(255, 134, 133, 133),
                          ),
                        ],
                      ),
                    ],
                  ),
                  Padding(
                    padding: EdgeInsets.only(right: width * 0.03),
                    child: CircleAvatar(
                      radius: width * 0.065,
                      backgroundColor: Colors.white,
                      child: Icon(
                        Icons.edit,
                        size: width * 0.065,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: height * 0.03),
            Expanded(
              child: ListView.builder(
                itemCount: profileOptions.length,
                itemBuilder: (context, index) {
                  return BuildProfileCard(
                    heading: profileOptions[index],
                    onTap: () {},
                    headingColor: index == 8 ? AppColor.redColor : Colors.black,
                    isArrow: index == 8 ? false : true,
                  );
                },
              ),
            )
          ],
        ),
      ),
    );
  }
}
