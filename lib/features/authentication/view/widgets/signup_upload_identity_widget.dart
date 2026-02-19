import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tree_blazz_01/controllers/file_picker_controller.dart';

import '../../../../utils/comman/my_button.dart';
import '../../../../utils/comman/my_text.dart';

class SignupUploadIdentity extends StatelessWidget {
  const SignupUploadIdentity({super.key});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    final controller = FilePickerController.instance;
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: width * 0.01),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: height * 0.02),
          MyTextPoppines(
            text: "Upload identity",
            fontSize: width * 0.038,
            color: Colors.black.withValues(alpha: 0.4),
            fontWeight: FontWeight.w600,
          ),
          SizedBox(height: height * 0.015),
          Obx(
            () => Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Icon(
                      CupertinoIcons.link,
                      size: width * 0.05,
                    ),
                    SizedBox(width: width * 0.02),
                    SizedBox(
                      width: width * 0.4,
                      child: MyTextPoppines(
                        text: controller.document?.name ?? "Select Document",
                        fontSize: width * 0.03,
                        color: Colors.black.withValues(alpha: 0.4),
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
                controller.document == null
                    ? CustomButton(
                        text: "Choose file",
                        fontSize: width * 0.04,
                        hspacing: width * 0.07,
                        vspacing: height * 0.016,
                        onTap: () => controller.pickStoreDocument(),
                      )
                    : CustomButton(
                        text: "Remove file",
                        fontSize: width * 0.04,
                        hspacing: width * 0.07,
                        vspacing: height * 0.016,
                        onTap: () => controller.removePickedDocument(),
                      ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
