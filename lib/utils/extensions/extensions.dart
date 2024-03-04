import 'dart:developer' as dev show log;
import 'package:flutter/material.dart';

extension NavigationExtensions on BuildContext {
  void pushNamedRoute(String routeName) {
    Navigator.pushNamed(this, routeName);
  }
}

// This extension show all the logs on console
// Use it like this -> response.log();
extension Log on Object {
  void log([String tag = 'Log']) => dev.log(toString(), name: tag);
}

extension NavigationExtension on NavigatorState {
  Future pushScreen(Widget screen) async {
    return Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) {
          return screen;
        },
      ),
    );
  }
}

extension PriceFormatting on String {
  String formatPrice() {
    // Add dollar sign in front of the string
    String formattedString = '\$$this';

    // Add .00 at the end of the string
    formattedString += '.00';

    return formattedString;
  }
}
