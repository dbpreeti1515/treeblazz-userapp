import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:tree_blazz_01/utils/comman/my_text.dart';
import 'package:tree_blazz_01/utils/constant/app_colors.dart';

class WarningPopup extends StatelessWidget {
  final String title;
  final String message;
  final VoidCallback onConfirm;

  const WarningPopup({
    Key? key,
    required this.title,
    required this.message,
    required this.onConfirm,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    return AlertDialog(
      title: MyTextPoppines(
        text: title,
        fontSize: width * 0.038,
        fontWeight: FontWeight.w600,
      ),
      content: SingleChildScrollView(
        child: ListBody(
          children: <Widget>[
            MyTextPoppines(
              text: message,
              fontSize: width * 0.032,
              fontWeight: FontWeight.w500,
            ),
          ],
        ),
      ),
      actions: <Widget>[
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: MyTextPoppines(
            text: "Cancel",
            fontSize: width * 0.034,
            fontWeight: FontWeight.w500,
            color: AppColor.darkBlue,
          ),
        ),
        TextButton(
          onPressed: () {
            onConfirm();
            Navigator.of(context).pop();
          },
          child: MyTextPoppines(
            text: "OK",
            fontSize: width * 0.034,
            fontWeight: FontWeight.w500,
            color: AppColor.redColor,
          ),
        ),
      ],
    );
  }
}
