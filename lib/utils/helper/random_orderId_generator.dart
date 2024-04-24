import 'dart:math';

String generateOrderID(String userId, String storeId, String productId) {
  // Create a Random object
  Random random = Random();

  // Generate a random integer between 100000 and 999999 (inclusive)
  int randomDigits = 100000 + random.nextInt(900000);

  // Take the first 2 characters of user ID
  String userIdShort = userId.substring(0, min(userId.length, 2));

  // Take the first 2 characters of store ID
  String storeIdShort = storeId.substring(0, min(storeId.length, 2));

  // Take the first 2 characters of product ID
  String productIdShort = productId.substring(0, min(productId.length, 2));

  // Concatenate user ID, store ID, product ID, and random digits
  String orderID = userIdShort +
      storeIdShort +
      productIdShort +
      randomDigits.toString(); // Append random digits

  return orderID;
}
