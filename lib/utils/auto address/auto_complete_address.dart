import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:tree_blazz_01/utils/constant/app_urls.dart';

class AddressAutocomplete {
  static Future<List<dynamic>> getSuggestions(
    String input,
    String sessionToken,
  ) async {
    const url = AppUrls.googleAddresUrl;
    const key = AppUrls.kPLACES_API_KEY;
    String request =
        '$url?input=$input&key=$key&sessiontoken=$sessionToken&components';
    try {
      var response = await http.get(Uri.parse(request));
      var data = jsonDecode(response.body);
      print('address suggestion response $data');
      if (response.statusCode == 200) {
        return data['predictions'];
      } else {
        throw Exception("Failed to load suggestions");
      }
    } catch (e) {
      throw Exception("Failed to load suggestions");
    }
  }
}
