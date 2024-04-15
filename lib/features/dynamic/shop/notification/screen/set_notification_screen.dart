import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import '../../../../../utils/constant/app_text.dart';

import '../../../../../utils/comman/my_button.dart';
import '../../../../../utils/comman/my_text.dart';
import '../../../../../utils/constant/app_colors.dart';
import '../../../../../utils/comman/my_appbar.dart';

class SetNotificationScreen extends StatelessWidget {
  static const String routeName = '/setNotification';
  const SetNotificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    return Scaffold(
      appBar: const MyAppBar(text: "Set Notifications"),
      body: Padding(
        padding: EdgeInsets.symmetric(
          vertical: height * 0.01,
          horizontal: width * 0.045,
        ),
        child: Column(
          children: [
            SizedBox(height: height * 0.01),
            // Heading
            MyTextPoppines(
              text: AppText.changeNotificationHeading,
              fontSize: width * 0.03,
              fontWeight: FontWeight.w500,
              color: AppColor.greyColor,
              maxLines: 5,
            ),
            SizedBox(height: height * 0.04),
            Container(
              padding: EdgeInsets.symmetric(
                vertical: height * 0.015,
                horizontal: width * 0.03,
              ),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(width * 0.02),
                color: AppColor.greyColor.withOpacity(0.1),
                border: Border.all(
                  color: AppColor.greyColor.withOpacity(0.2),
                ),
              ),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      MyTextSansPro(
                        text: "Push Notification",
                        fontSize: width * 0.048,
                        fontWeight: FontWeight.w500,
                      ),
                      const SwtichButton(),
                    ],
                  ),
                  const Divider(),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      MyTextSansPro(
                        text: "In App Notification",
                        fontSize: width * 0.048,
                        fontWeight: FontWeight.w500,
                      ),
                      const SwtichButton(),
                    ],
                  ),
                ],
              ),
            ),
            // Save Button
            SizedBox(height: height * 0.04),
            CustomButton(
              text: "Update",
              borderRadiuss: 4,
              onTap: () {},
            ),
          ],
        ),
      ),
    );
  }
}

class SwtichButton extends StatefulWidget {
  const SwtichButton({super.key});

  @override
  State<SwtichButton> createState() => _SwtichButtonState();
}

class _SwtichButtonState extends State<SwtichButton> {
  bool light = true;

  @override
  Widget build(BuildContext context) {
    return Switch(
      value: light,
      activeColor: Colors.white,
      activeTrackColor: AppColor.redColor,
      inactiveThumbColor: AppColor.white,
      trackOutlineColor: MaterialStateProperty.all(Colors.transparent),
      materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
      onChanged: (bool value) {
        setState(() {
          light = value;
        });
      },
    );
  }
}
