import 'package:get/get.dart';

class AmountController extends GetxController{
  static String extractStateFromAddress(String fullAddress) {
    // Split the address into parts using commas as the delimiter
    List<String> addressParts = fullAddress.split(',');

    // If the address has more than 2 parts, the second-to-last part is the state
    if (addressParts.length > 2) {
      // Trim leading and trailing spaces, and return the second-to-last item
      return addressParts[addressParts.length - 2].trim();
    } else {
      // Return an empty string or some error message if the address doesn't match expected format
      return '';
    }
  }

}