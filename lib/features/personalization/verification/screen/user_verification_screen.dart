import 'package:flutter/material.dart';
import 'package:tree_blazz_01/controllers/user_controller.dart';
import 'package:tree_blazz_01/features/personalization/verification/widgets/check_user_document_status.dart';
import 'package:tree_blazz_01/utils/comman/my_appbar.dart';
import 'package:tree_blazz_01/utils/comman/my_text.dart';
import 'package:tree_blazz_01/utils/constant/app_colors.dart';
import 'package:tree_blazz_01/utils/constant/app_text.dart';

// Question
// Is we are giving reverification option to the user in the store verification screen?
// Is we need to show all the uploaded documents in the store verification screen?
// if Yes we need to give an option to download and see documents
// Store the file name as well to see file type

class UserVerificationScreen extends StatelessWidget {
  static const String routeName = '/user-verification';
  const UserVerificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    final controller = UserController.instance;
    return Scaffold(
      appBar: const MyAppBar(text: "Doc Verification"),
      body: Padding(
        padding: EdgeInsets.symmetric(
          vertical: height * 0.01,
          horizontal: width * 0.045,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: height * 0.01),
            // Heading
            MyTextPoppines(
              text: AppText.storeVerificationHeading,
              fontSize: width * 0.03,
              fontWeight: FontWeight.w500,
              color: AppColor.greyColor,
              maxLines: 5,
            ),
            SizedBox(height: height * 0.04),
            // Account Settings
            Row(
              children: [
                MyTextPoppines(
                  text: "Verification Status",
                  fontSize: width * 0.036,
                  fontWeight: FontWeight.w600,
                  color: Colors.black,
                ),
              ],
            ),
            SizedBox(height: height * 0.012),
            // Showing the Verification Status
            CheckUserDocStatus.getDocumentStatusContainer(
              controller.user.value.userDocuments,
            ),
            SizedBox(height: height * 0.012),
            MyTextPoppines(
              text:
                  "Admin will verify your details and documents. It may take 24-48 hours.",
              fontSize: width * 0.03,
              fontWeight: FontWeight.w500,
              color: AppColor.greyColor,
              maxLines: 5,
            ),
            // Account Settings
            // MyTextPoppines(
            //   text: "Uploaded Doucments",
            //   fontSize: width * 0.036,
            //   fontWeight: FontWeight.w600,
            //   color: Colors.black,
            // ),
            // List View/Download Uploaded Document
            // Document Card showing status, date, reason, download button
            // Apply for reverification
            SizedBox(height: height * 0.04),
          ],
        ),
      ),
      // bottomNavigationBar: Padding(
      //   padding: EdgeInsets.symmetric(
      //     horizontal: width * 0.062,
      //     vertical: height * 0.02,
      //   ),
      //   child: SizedBox(
      //     height: height * 0.075,
      //     child: // Save Button
      //         CustomButton(
      //       text: "Save",
      //       onTap: () {},
      //     ),
      //   ),
      // ),
    );
  }
}
