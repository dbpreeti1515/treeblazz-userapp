import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:tree_blazz_01/utils/constant/app_colors.dart';

class SearchTextFeild extends StatelessWidget {
  final TextEditingController controller;
  final Function(String)? onChanged;
  final String? heading;
  final Color? fillColor;
  final Color? borderColor;
  const SearchTextFeild({
    super.key,
    required this.controller,
    this.onChanged,
    this.heading = "Search for popular products and stores",
    this.fillColor = const Color.fromARGB(255, 244, 245, 247),
    this.borderColor = const Color.fromARGB(178, 158, 158, 158),
  });

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    return TextFormField(
      controller: controller,
      cursorColor: Colors.black,
      decoration: InputDecoration(
        contentPadding: EdgeInsets.symmetric(
          vertical: height * 0.02,
          horizontal: width * 0.04,
        ),
        floatingLabelBehavior: FloatingLabelBehavior.never,
        filled: true,
        focusColor: Colors.black,
        fillColor: fillColor,
        hintText: heading,
        hintStyle: TextStyle(
          fontSize: width * 0.038,
          color: AppColor.black.withValues(alpha: 0.6),
          fontWeight: FontWeight.w500,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(width * 0.04),
          borderSide: BorderSide(color: Colors.blue, width: width * 0.004),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(width * 0.04),
          borderSide: BorderSide(
            color: borderColor!,
          ),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(width * 0.04),
          borderSide: const BorderSide(color: Colors.red),
        ),
        prefixIcon: Icon(
          CupertinoIcons.search,
          size: width * 0.06,
          color: AppColor.black.withValues(alpha: 0.6),
        ),
      ),
      onChanged: onChanged,
    );
  }
}

// class SearchTextFeild extends StatelessWidget {
//   final TextEditingController controller;
//   const SearchTextFeild({super.key, required this.controller});

//   @override
//   Widget build(BuildContext context) {
//     final height = MediaQuery.sizeOf(context).height;
//     final width = MediaQuery.sizeOf(context).width;
//     return SizedBox(
//       width: width * 0.9,
//       height: height * 0.065,
//       child: TextFormField(
//         controller: controller,
//         cursorColor: Colors.black,
//         decoration: InputDecoration(
//           floatingLabelBehavior: FloatingLabelBehavior.never,
//           filled: true,
//           focusColor: Colors.black,
//           fillColor: const Color.fromARGB(255, 244, 245, 247),
//           hintText: "Search for popular products and stores",
//           hintStyle: TextStyle(
//             fontSize: width * 0.038,
//             fontWeight: FontWeight.w600,
//             color: AppColor.greyColor,
//           ),
//           focusedBorder: OutlineInputBorder(
//             borderRadius: BorderRadius.circular(width * 0.04),
//             borderSide: BorderSide(color: Colors.blue, width: width * 0.004),
//           ),
//           enabledBorder: OutlineInputBorder(
//             borderRadius: BorderRadius.circular(width * 0.04),
//             borderSide: const BorderSide(color: Colors.transparent),
//           ),
//           errorBorder: OutlineInputBorder(
//             borderRadius: BorderRadius.circular(width * 0.04),
//             borderSide: const BorderSide(color: Colors.red),
//           ),
//           prefixIcon: Icon(
//             CupertinoIcons.search,
//             size: width * 0.06,
//             color: AppColor.greyColor,
//           ),
//         ),
//       ),
//     );
//   }
// }
