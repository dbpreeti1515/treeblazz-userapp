import 'package:flutter/material.dart';
import 'package:tree_blazz_01/utils/constant/app_colors.dart';

class RiderReviewTextField extends StatelessWidget {
  final TextEditingController controller;
  const RiderReviewTextField({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    FocusNode myfocus = FocusNode();
    return SizedBox(
      width: width * 0.9,
      height: height * 0.25,
      child: TextFormField(
        onTapOutside: ((event) {
          FocusManager.instance.primaryFocus?.unfocus();
        }),
        focusNode: myfocus,
        controller: controller,
        cursorColor: AppColor.redColor,
        maxLines: 5,
        decoration: InputDecoration(
          floatingLabelBehavior: FloatingLabelBehavior.never,
          filled: true,
          focusColor: Colors.black,
          fillColor: AppColor.greyColor.withValues(alpha: 0.1),
          hintText: "Add a comment",
          hintStyle: TextStyle(
            fontSize: width * 0.038,
            fontWeight: FontWeight.w600,
            color: AppColor.greyColor,
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(width * 0.02),
            borderSide: BorderSide(color: Colors.blue, width: width * 0.004),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(width * 0.02),
            borderSide: const BorderSide(color: Colors.transparent),
          ),
          errorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(width * 0.02),
            borderSide: const BorderSide(color: Colors.red),
          ),
        ),
        onFieldSubmitted: (value) {
          myfocus.unfocus();
        },
      ),
    );
  }
}
