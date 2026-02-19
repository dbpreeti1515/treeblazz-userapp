import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tree_blazz_01/data/models/document_verification_model.dart';
import 'package:tree_blazz_01/utils/comman/my_text.dart';
import 'package:tree_blazz_01/utils/constant/app_colors.dart';

class CheckUserDocStatus {
  // Method to check the document status
  static String checkDocumentStatus(List<DocumentStatus> documents) {
    bool hasVerified = false;
    bool hasRejected = false;

    // Iterate through each document status
    for (var documentStatus in documents) {
      if (documentStatus.verificationStatus ==
          DocumentVerificationStatus.verified) {
        hasVerified = true;
        break;
      }
      if (documentStatus.verificationStatus ==
          DocumentVerificationStatus.rejected) {
        hasRejected = true;
      }
    }

    // Check the conditions
    if (hasVerified) {
      return 'verified';
    } else if (hasRejected) {
      return 'rejected';
    } else {
      return 'pending';
    }
  }

  // Method to get the status container
  static Widget getDocumentStatusContainer(List<DocumentStatus> documents) {
    // Check the document status
    String status = checkDocumentStatus(documents);
    final height = Get.height;
    final width = Get.width;
    // Create and return container based on status
    switch (status) {
      case 'verified':
        return Container(
          padding: EdgeInsets.symmetric(
            horizontal: width * 0.03,
            vertical: height * 0.012,
          ),
          decoration: BoxDecoration(
            color:
                Colors.green.withValues(alpha: 0.2), // Change color if verified
            borderRadius: BorderRadius.circular(10),
          ),
          child: MyTextPoppines(
            text: "Verified",
            fontSize: width * 0.028,
            fontWeight: FontWeight.w600,
            color: Colors.green, // Change color if verified
          ),
        );
      case 'rejected':
        return Container(
          padding: EdgeInsets.symmetric(
            horizontal: width * 0.03,
            vertical: height * 0.012,
          ),
          decoration: BoxDecoration(
            color:
                Colors.red.withValues(alpha: 0.2), // Change color if rejected
            borderRadius: BorderRadius.circular(10),
          ),
          child: MyTextPoppines(
            text: "Rejected",
            fontSize: width * 0.028,
            fontWeight: FontWeight.w600,
            color: Colors.red, // Change color if rejected
          ),
        );
      default:
        return Container(
          padding: EdgeInsets.symmetric(
            horizontal: width * 0.03,
            vertical: height * 0.012,
          ),
          decoration: BoxDecoration(
            color: AppColor.golden
                .withValues(alpha: 0.2), // Default color if pending
            borderRadius: BorderRadius.circular(10),
          ),
          child: MyTextPoppines(
            text: "Pending",
            fontSize: width * 0.028,
            fontWeight: FontWeight.w600,
            color: AppColor.golden, // Default color if pending
          ),
        );
    }
  }
}
