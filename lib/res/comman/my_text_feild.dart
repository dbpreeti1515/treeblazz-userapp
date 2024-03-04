import 'package:flutter/material.dart';
import 'package:tree_blazz_01/res/comman/my_text.dart';

class MyTextFeild extends StatelessWidget {
  final TextEditingController controller;
  final String headingText;
  final String hintText;
  const MyTextFeild(
      {super.key,
      required this.controller,
      required this.headingText,
      required this.hintText});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    OutlineInputBorder lineBorder = OutlineInputBorder(
      borderSide: BorderSide(
        width: width * 0.002,
        color: Colors.black.withOpacity(0.3),
      ),
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(height: height * 0.02),
        MyTextPoppines(
          text: headingText,
          fontSize: width * 0.040,
          color: Colors.black.withOpacity(0.4),
          fontWeight: FontWeight.w600,
        ),
        SizedBox(height: height * 0.01),
        TextFormField(
          controller: controller,
          cursorColor: Colors.black,
          decoration: InputDecoration(
            contentPadding: EdgeInsets.symmetric(
              horizontal: width * 0.03,
              vertical: height * 0.022,
            ),
            hintText: hintText,
            floatingLabelBehavior: FloatingLabelBehavior.never,
            hintStyle: TextStyle(
              fontSize: width * 0.038,
              fontWeight: FontWeight.w600,
            ),
            fillColor: Colors.white,
            border: lineBorder,
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(width * 0.04),
              borderSide: BorderSide(color: Colors.blue, width: width * 0.004),
            ),
            enabledBorder: lineBorder,
            errorBorder: const OutlineInputBorder(
              borderSide: BorderSide(color: Colors.red),
            ),
            focusColor: Colors.black,
          ),
        ),
      ],
    );
  }
}
