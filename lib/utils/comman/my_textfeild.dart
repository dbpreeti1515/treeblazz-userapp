import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:tree_blazz_01/utils/constant/app_colors.dart';

class MyTextFeild extends StatelessWidget {
  final TextEditingController controller;
  final String headingText;
  final String? hintText;
  final Color? fillColor;
  final int? maxLines;
  final IconData? prefixIcon;
  final bool? isNumberTypeField;
  final TextInputType? keyboardType;

  final FocusNode? focusNode;
  final Function(String)? onSubmit;
  final String? Function(String?)? validator;
  final bool readOnly;
  const MyTextFeild({
    super.key,
    required this.controller,
    required this.headingText,
    this.hintText,
    this.fillColor,
    this.validator,
    this.focusNode,
    this.onSubmit,
    this.maxLines = 1,
    this.prefixIcon,
    this.isNumberTypeField,
    this.keyboardType,
    this.readOnly = false,
  });

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    OutlineInputBorder lineBorder = OutlineInputBorder(
      borderRadius: BorderRadius.circular(width * 0.02),
      borderSide: BorderSide(
        width: width * 0.002,
        color: Colors.grey.withValues(alpha: 0.4),
      ),
    );

    return Column(
      children: [
        SizedBox(height: height * 0.025),
        TextFormField(
          readOnly: readOnly,
          onTapOutside: (event) => FocusScope.of(context).unfocus(),
          controller: controller,
          cursorColor: Colors.black,
          maxLines: maxLines ?? 1,
          inputFormatters: isNumberTypeField ?? false
              ? [FilteringTextInputFormatter.digitsOnly]
              : [],
          keyboardType: isNumberTypeField ?? false
              ? TextInputType.number
              : keyboardType ?? TextInputType.text,
          textAlign: TextAlign.start,
          maxLength: isNumberTypeField ?? false ? 10 : null,
          decoration: InputDecoration(
            alignLabelWithHint: true,
            contentPadding: EdgeInsets.symmetric(
              horizontal: width * 0.03,
              vertical: height * 0.022,
            ),
            focusColor: Colors.black,
            labelText: headingText,
            labelStyle: TextStyle(
              fontSize: width * 0.038,
              color: AppColor.black.withValues(alpha: 0.6),
              fontWeight: FontWeight.w500,
            ),
            fillColor: fillColor ?? Colors.transparent,
            filled: true,
            border: lineBorder,
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(width * 0.02),
              borderSide: BorderSide(
                color: Colors.blue.shade100,
                width: width * 0.004,
              ),
            ),
            enabledBorder: lineBorder,
            errorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(width * 0.02),
              borderSide: BorderSide(
                color: Colors.red.shade500,
                width: width * 0.004,
              ),
            ),
            prefixIcon: maxLines! <= 1
                ? Icon(
                    prefixIcon ?? Iconsax.direct_right_copy,
                    color: AppColor.black.withValues(alpha: 0.6),
                  )
                : null,
          ),
          validator: validator,
          focusNode: focusNode,
          onFieldSubmitted: onSubmit,
        ),
      ],
    );
  }
}

// class MyTextFeild extends StatelessWidget {
//   final TextEditingController controller;
//   final String headingText;
//   final String hintText;
//   final Color? fillColor;
//   final int? maxLines;

//   final FocusNode? focusNode;
//   final Function(String)? onSubmit;
//   final String? Function(String?)? validator;
//   const MyTextFeild(
//       {super.key,
//       required this.controller,
//       required this.headingText,
//       required this.hintText,
//       this.fillColor,
//       this.validator,
//       this.focusNode,
//       this.onSubmit,
//       this.maxLines});

//   @override
//   Widget build(BuildContext context) {
//     final height = MediaQuery.sizeOf(context).height;
//     final width = MediaQuery.sizeOf(context).width;
//     OutlineInputBorder lineBorder = OutlineInputBorder(
//       borderSide: BorderSide(
//         width: width * 0.002,
//         color: Colors.black.withValues(alpha :0.3),
//       ),
//     );

//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         SizedBox(height: height * 0.02),
//         MyTextPoppines(
//           text: headingText,
//           fontSize: width * 0.040,
//           color: Colors.black.withValues(alpha :0.4),
//           fontWeight: FontWeight.w600,
//         ),
//         SizedBox(height: height * 0.01),
//         TextFormField(
//           onTapOutside: (event) => FocusScope.of(context).unfocus(),
//           controller: controller,
//           cursorColor: Colors.black,
//           maxLines: maxLines ?? 1,
//           decoration: InputDecoration(
//             contentPadding: EdgeInsets.symmetric(
//               horizontal: width * 0.03,
//               vertical: height * 0.022,
//             ),
//             floatingLabelBehavior: FloatingLabelBehavior.never,
//             hintText: hintText,
//             hintStyle: TextStyle(
//               fontSize: width * 0.038,
//               fontWeight: FontWeight.w600,
//             ),
//             fillColor: fillColor ?? Colors.transparent,
//             filled: true,
//             border: lineBorder,
//             focusedBorder: OutlineInputBorder(
//               borderRadius: BorderRadius.circular(width * 0.02),
//               borderSide:
//                   BorderSide(color: Colors.blue.shade200, width: width * 0.004),
//             ),
//             enabledBorder: lineBorder,
//             errorBorder: const OutlineInputBorder(
//               borderSide: BorderSide(color: Colors.red),
//             ),
//             focusColor: Colors.black,
//           ),
//           validator: validator,
//           focusNode: focusNode,
//           onFieldSubmitted: onSubmit,
//         ),
//       ],
//     );
//   }
// }
