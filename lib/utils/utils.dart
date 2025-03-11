import 'package:flutter/material.dart';
import 'package:geocoding/geocoding.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:intl/intl.dart';
import 'package:tree_blazz_01/data/models/address_model.dart';
import 'package:tree_blazz_01/data/models/document_verification_model.dart';
import 'package:tree_blazz_01/data/models/rating_review_model.dart';
import 'package:tree_blazz_01/utils/comman/my_text.dart';
import 'package:tree_blazz_01/utils/constant/app_colors.dart';
import 'package:tree_blazz_01/utils/constant/enum.dart';
import 'package:tree_blazz_01/utils/extensions/extensions.dart';

class Utils {
  // Private constructor
  Utils._();

  // Function to change the focus from the current textfield to another with keyboard
  static void fieldFocusChange(
    BuildContext context,
    FocusNode current,
    FocusNode nextFocus,
  ) {
    current.unfocus();
    FocusScope.of(context).requestFocus(nextFocus);
  }

  // Function to remove the splash effect when we click
  static ThemeData noSplashEffect(BuildContext context) {
    return Theme.of(context).copyWith(
      splashColor: Colors.transparent,
      highlightColor: Colors.transparent,
    );
  }

  // static String getCategoryString(ProductCategory category) {
  //   switch (category) {
  //     case ProductCategory.flower:
  //       return "Flowers";
  //     case ProductCategory.preroll:
  //       return "Preroll";
  //     case ProductCategory.bong:
  //       return "Bong";
  //     case ProductCategory.pipe:
  //       return "Pipe";
  //     case ProductCategory.vap:
  //       return "Vaporizer";
  //     case ProductCategory.grinders:
  //       return "Grinder";
  //     case ProductCategory.cartridges:
  //       return "Cartridges";
  //     case ProductCategory.edibles:
  //       return "Edibles";
  //     case ProductCategory.smoking:
  //       return "Smoking Accessories";
  //     default:
  //       return "Unknown";
  //   }
  // }

  static String getFormattedDateSimple(int time) {
    DateFormat newFormat = DateFormat("MMMM dd, yyyy");
    return newFormat.format(DateTime.fromMillisecondsSinceEpoch(time));
  }

  // Getting the lat and long form address
  static Future<List<Location>> getCordinates(String address) async {
    return await locationFromAddress(address);
  }

  // Extracting the address components
  static AddressModel extractAddressComponents(String address) {
    // Split the address by comma
    List<String> addressComponents = address.split(", ");

    String city = "";
    String state = "";
    String country = "";

    // Determine the positions of city, state, and country
    int cityIndex =
        addressComponents.length >= 3 ? addressComponents.length - 3 : -1;
    int stateIndex =
        addressComponents.length >= 2 ? addressComponents.length - 2 : -1;
    int countryIndex =
        addressComponents.isNotEmpty ? addressComponents.length - 1 : -1;

    // Assign the values based on positions
    if (cityIndex != -1) city = addressComponents[cityIndex];
    if (stateIndex != -1) state = addressComponents[stateIndex];
    if (countryIndex != -1) country = addressComponents[countryIndex];

    return AddressModel(
      address: address,
      city: city,
      state: state,
      country: country,
    );
  }

  // Calculate the average rating
  static double calculateAverageRating(List<RatingReviewModel> ratings) {
    if (ratings.isEmpty) {
      return 0.0;
    }
    double totalRating = 0.0;
    for (var rating in ratings) {
      try {
        totalRating += double.parse(rating.rating);
      } catch (e) {
        print("Invalid rating encountered: ${rating.rating}");
      }
    }
    return totalRating / ratings.length;
  }

  // Format Date and Time From DateTIme and return string as yesterday, today, or date
  static String formatDateTime(DateTime dateTime) {
    DateTime now = DateTime.now();
    DateTime yesterday = DateTime(now.year, now.month, now.day - 1);
    DateTime today = DateTime(now.year, now.month, now.day);

    if (dateTime.year == now.year &&
        dateTime.month == now.month &&
        dateTime.day == now.day) {
      return "Today";
    } else if (dateTime.year == yesterday.year &&
        dateTime.month == yesterday.month &&
        dateTime.day == yesterday.day) {
      return "Yesterday";
    } else {
      return DateFormat("MMMM dd, yyyy").format(dateTime);
    }
  }

  // Format Date Time from String and Return String "MMMM dd" and "hh:mm am/pm"
  static String formatDateTimeFromString(String dateTime) {
    // Define the format of your input date string
    DateFormat inputFormat = DateFormat("MMMM dd, yyyy HH:mm");

    // Parse the input date string using the defined format
    DateTime date = inputFormat.parse(dateTime);

    // Format the DateTime object into your desired output format
    return "${DateFormat("MMMM dd").format(date)} at ${DateFormat("hh:mm a").format(date)}";

    // print(dateTime);
    // DateTime date = DateTime.parse(dateTime);
    // return "${DateFormat("MMMM dd").format(date)} at ${DateFormat("hh:mm a").format(date)}";
  }

  // Format Date Time from DateTime and Return String "MMMM dd" and "hh:mm am/pm"
  static String formatDateTimeFromDateTime(DateTime dateTime) {
    return "${DateFormat("MMMM dd").format(dateTime)} at ${DateFormat("hh:mm a").format(dateTime)}";
  }

  // Convernt [NewOrderStatus] Emnu into String
  static String getOrderStatusString(NewOrderStatus status) {
    switch (status) {
      case NewOrderStatus.placed:
        return "Placed";
      case NewOrderStatus.readyForPickup:
        return "Ready for Pickup";
      case NewOrderStatus.outForPickup:
        return "Out for Pickup";
      case NewOrderStatus.pickedUpByDriver:
        return "Picked up by Driver";
      case NewOrderStatus.outForDelivery:
        return "Out of Delivery";
      case NewOrderStatus.delivered:
        return "Delivered";
      case NewOrderStatus.cancelled:
        return "Cancelled";
      default:
        return "Unknown";
    }
  }

  static void onErrorHandler(
    Object? error,
    StackTrace stackTrace,
  ) {
    ("$error $stackTrace").log();
  }
}
