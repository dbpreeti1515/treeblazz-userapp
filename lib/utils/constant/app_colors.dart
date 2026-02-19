import 'package:flutter/material.dart';
import 'package:tree_blazz_01/utils/constant/enum.dart';

class AppColor {
  //static const rColor = Color(0xFF);
  // static const greyColor = Color(0xFFA3A3A3);

  // static const redColor = Color(0xFFC90921);
  static const redColor = Color(0xFFF40911);
  static const greyColor = Color(0xFFA3A3A3);
  static const lightBlue = Color(0xFFF2F5F9);
  static const lightBlueBg = Color(0xFFF7F9FC);
  static const darkBlue = Color(0xFF0F3167);
  static const lightPink = Color(0xFFFBECEE);
  static const white = Color(0xFFFFFFFF);
  static const black = Colors.black;
  static const golden = Color(0xFFFF8C00);
  static const scaffoldBg = Color(0xFFF7F9FC);
  static const green = Color(0xFF29AE61);

  //
  static const transparent = Colors.transparent;

  // background
  static const containerGreyBg = Color(0xFFF8F8F8);

  // Text colors
  static const textDarkBlue = Color(0xFF596F79);

  // Border color
  static final containerGreyBorder = greyColor.withValues(alpha: 0.3);

  // State colors
  static const Color warningColor = Color(0xFFFFD700); // Yellow
  static const Color errorColor = Color(0xFFB00020); // Red
  static const Color successColor = Color(0xFF008000); // Green

  // SearchBarBg
  static const Color searchBarBg = Color.fromARGB(255, 244, 245, 247);

  // Convernt [NewOrderStatus] Emnu into Colors acc to Enum
  static Color getOrderStatusColor(NewOrderStatus status) {
    switch (status) {
      case NewOrderStatus.placed:
        return const Color(0xFF29AE61);
      case NewOrderStatus.packed && NewOrderStatus.outForDelivery:
        return Colors.blue; // Example color
      case NewOrderStatus.processed:
        return Colors.orange; // Example color
      // case NewOrderStatus.outForDelivery:
      //   return Colors.yellow; // Example color
      case NewOrderStatus.outForDelivery:
        return Colors.purple; // Example color
      case NewOrderStatus.delivered:
        return Colors.green; // Example color
      case NewOrderStatus.cancelledByUser && NewOrderStatus.cancelledBySeller:
        return Colors.red; // Example color
      default:
        return Colors.grey; // Example color for unknown status
    }
  }
}
