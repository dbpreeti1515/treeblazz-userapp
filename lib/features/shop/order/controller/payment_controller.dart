// import 'package:flutter/material.dart';
// import 'package:http/http.dart' as http;
// import 'dart:convert';
// import 'dart:typed_data';
// import 'package:crypto/crypto.dart';
// import 'package:intl/intl.dart';
//
// class AeroPayService {
//   static const String apiUrl = "https://staging-api.aeropay.com/token";
//   static const String apiKey = "8e7291d8-d637-40c6-85fa-14883892e884";
//   static const String apiSecret = "dc4d22e3-9f8a-43c6-b8a9-c515aea28850";
//   static const String paymentApiUrl = "https://staging-api.aeropay.com/payment";
//
//   // Function to obtain access token
//   Future<String> getAccessToken() async {
//     try {
//       final response = await http.post(
//         Uri.parse(apiUrl),
//         headers: {'Content-Type': 'application/json'},
//         body: json.encode({
//           'api_key': apiKey,
//           'api_secret': apiSecret,
//           'scope': 'merchant',
//           'id': '1584',
//         }),
//       );
//
//       if (response.statusCode == 200) {
//         final responseBody = json.decode(response.body);
//         String? accessToken = responseBody['token']; // Nullable String
//
//         if (accessToken != null) {
//           print('Access Token: $accessToken');
//           return accessToken;
//         } else {
//           throw Exception('Access token not found in response');
//         }
//       } else {
//         throw Exception('Failed to generate token: ${response.body}');
//       }
//     } catch (e) {
//       print('Error fetching access token: $e');
//       return '';
//     }
//   }
//
//   String generateHashedAuthorizationToken(String token) {
//     var bytes = utf8.encode(token);
//     var sha256Hash = sha256.convert(bytes);
//     return base64.encode(sha256Hash.bytes); // Convert bytes to Base64
//   }
//
//   Future<void> makePayment(String accessToken, double amount, String currency, String paymentMethodId) async {
//     try {
//       // Generate the payment request body
//       String body = json.encode({
//         'amount': amount,
//         'currency': currency,
//         'payment_method_id': paymentMethodId,
//       });
//
//       // Create the Authorization header
//       String authHeader = createAuthorizationHeader(accessToken, body);
//
//       // Send the payment request
//       final response = await http.post(
//         Uri.parse(paymentApiUrl),
//         headers: {
//           'Content-Type': 'application/json',
//           'Authorization': authHeader,  // Use the correct Authorization header
//         },
//         body: body,
//       );
//
//       if (response.statusCode == 200) {
//         print('Payment successful: ${response.body}');
//       } else {
//         print('Payment failed: ${response.body}');
//       }
//     } catch (e) {
//       print('Error making payment: $e');
//     }
//   }
//   String createAuthorizationHeader(String accessToken, String body) {
//     String date = generateDateString();  // 'YYYYMMDD'
//     String amzDate = generateAmzDate();  // 'YYYYMMDDTHHmmssZ'
//
//     String canonicalRequest = createCanonicalRequest('POST', '/payment', {
//       'content-type': 'application/json',
//       'x-amz-date': amzDate,
//     }, body);
//
//     String signature = generateSignature(apiSecret, date, canonicalRequest);
//
//     // Build the Authorization header
//     String authorizationHeader = 'AWS4-HMAC-SHA256 Credential=$apiKey/$date/us-east-1/aeropay/aws4_request, '
//         'SignedHeaders=content-type;x-amz-date, '
//         'Signature=$signature';
//
//     return authorizationHeader;
//   }
//
//
//   // Utility method to convert List<int> to hexadecimal string
//   String bytesToHex(List<int> bytes) {
//     return bytes.map((byte) => byte.toRadixString(16).padLeft(2, '0')).join('');
//   }
//
//   // Generate date string in format yyyyMMdd
//   String generateDateString() {
//     var now = DateTime.now();
//     var formatter = DateFormat('yyyyMMdd');
//     return formatter.format(now); // Returns the date in 'YYYYMMDD' format
//   }
//
//
//   // Generate Date Header in ISO 8601 format
//   String generateDateHeader() {
//     var now = DateTime.now().toUtc();
//     var formatter = DateFormat('yyyyMMddTHHmmss' 'Z');
//     return formatter.format(now);
//   }
//
//   // Generate AWS signature
//   String generateSignature(String secretKey, String date, String canonicalRequest) {
//     // Step 1: Create the signing key
//     var key = utf8.encode("AWS4$secretKey");
//     var dateKey = _hmacSHA256(key, date);
//     var regionKey = _hmacSHA256(dateKey, 'us-east-1');
//     var serviceKey = _hmacSHA256(regionKey, 'aeropay');
//     var signingKey = _hmacSHA256(serviceKey, 'aws4_request');
//
//     // Step 2: Generate the string to sign
//     String stringToSign = 'AWS4-HMAC-SHA256\n${generateAmzDate()}\n$date/us-east-1/aeropay/aws4_request\n' + sha256.convert(utf8.encode(canonicalRequest)).toString();
//
//     // Step 3: Generate the signature using HMAC
//     List<int> signature = _hmacSHA256(signingKey, stringToSign);
//
//     return bytesToHex(signature);
//   }
//
//   String generateAmzDate() {
//     var now = DateTime.now().toUtc();
//     var formatter = DateFormat('yyyyMMddTHHmmss' 'Z');
//     return formatter.format(now); // Returns the date in 'YYYYMMDDTHHmmssZ' format
//   }
//   // HMAC SHA-256 calculation
//   List<int> _hmacSHA256(List<int> key, String data) {
//     var hmac = Hmac(sha256, key);  // SHA-256 HMAC
//     return hmac.convert(utf8.encode(data)).bytes;
//   }
//   String createCanonicalRequest(String method, String path, Map<String, String> headers, String body) {
//     // Create the canonical headers
//     var canonicalHeaders = 'content-type:application/json\nx-amz-date:${generateAmzDate()}\n';
//     var signedHeaders = 'content-type;x-amz-date';
//
//     // The request payload (body) can be a JSON string
//     String payloadHash = sha256.convert(utf8.encode(body)).toString();
//
//     // Build the canonical request
//     String canonicalRequest = '$method\n$path\n\n$canonicalHeaders\n$signedHeaders\n$payloadHash';
//
//     return canonicalRequest;
//   }
//
// }
//
// class PaymentPage extends StatelessWidget {
//   final AeroPayService _aeroPayService = AeroPayService();
//
//   // Handle payment logic
//   void handlePayment() async {
//     try {
//       String accessToken = await _aeroPayService.getAccessToken();
//
//       if (accessToken.isNotEmpty) {
//         double amount = 100.0;
//         String currency = "USD";
//         String paymentMethodId = "example_payment_method_id"; // Replace with actual payment method ID
//         await _aeroPayService.makePayment(accessToken, amount, currency, paymentMethodId);
//       } else {
//         print("Access token is empty. Cannot proceed with payment.");
//       }
//     } catch (e, StackTrace) {
//       print("Failed to get access token");
//       print("Error: $e\n$StackTrace");
//     }
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: Text('Payment Page')),
//       body: Center(
//         child: ElevatedButton(
//           onPressed: handlePayment,
//           child: Text('Make Payment'),
//         ),
//       ),
//     );
//   }
// }
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'dart:typed_data';
import 'package:crypto/crypto.dart';
import 'package:intl/intl.dart';

import 'dart:convert';
import 'dart:typed_data';
import 'package:crypto/crypto.dart';
import 'package:intl/intl.dart';
import 'package:http/http.dart' as http;
import 'package:url_launcher/url_launcher.dart';
import 'package:uuid/uuid.dart';

class AeroPayServiceController {
  static const _apiVersion = '2023-07-24';
  final _uuid = Uuid();// ← mandatory
  static const _merchantId = '1584';
  static const String apiKey = "8e7291d8-d637-40c6-85fa-14883892e884";
  static const String apiSecret = "dc4d22e3-9f8a-43c6-b8a9-c515aea28850";
  static const String paymentApiUrl = "https://staging-api.aeropay.com/payment";
  static const _base = 'https://api.sandbox-pay.aero.inc';
  static const String apiUrl = "https://api.sandbox-pay.aero.inc/token"; // Update the API URL if needed

  // Generate Date Header
  String generateTransactionUUID() {
    var uuid = Uuid();
    return uuid.v4();  // Generates a unique UUID
  }

  String generateDateHeader() {
    var now = DateTime.now().toUtc();
    var formatter = DateFormat('yyyyMMddTHHmmss' 'Z');
    return formatter.format(now); // '20250722T123456Z'
  }
  Future<String> getAccessToken() async {
    try {
      final response = await http.post(
        Uri.parse(apiUrl),
        headers: {'Content-Type': 'application/json'},
        body: json.encode({
          'api_key': apiKey,
          'api_secret': apiSecret,
          'scope': 'merchant',
          'id': '1584',
        }),
      );

      if (response.statusCode == 200) {
        final responseBody = json.decode(response.body);
        String? accessToken = responseBody['token']; // Nullable String

        if (accessToken != null) {

          return accessToken;
        } else {
          throw Exception('Access token not found in response');
        }
      } else {
        throw Exception('Failed to generate token: ${response.body}');
      }
    } catch (e) {
      print('Error fetching access token: $e');
      return '';
    }
  }

  // Generate Date String
  String generateDateString() {
    var now = DateTime.now();
    var formatter = DateFormat('yyyyMMdd');
    return formatter.format(now); // '20250722'
  }

  // Convert List<int> to Hex String
  String bytesToHex(List<int> bytes) {
    return bytes.map((byte) => byte.toRadixString(16).padLeft(2, '0')).join('');
  }


  // Create canonical request string
  String createCanonicalRequest(String method, String path, Map<String, String> headers, String body) {
    String canonicalHeaders = 'content-type:application/json\nx-amz-date:${generateDateHeader()}\n';
    String signedHeaders = 'content-type;x-amz-date';
    String payloadHash = sha256.convert(utf8.encode(body)).toString();

    return '$method\n$path\n\n$canonicalHeaders\n$signedHeaders\n$payloadHash';
  }


  // Generate AWS Signature
  String generateSignature(String secretKey, String date, String payload, String canonicalRequest) {
    var key = utf8.encode("AWS4$secretKey");
    var dateKey = _hmacSHA256(key, date);
    var regionKey = _hmacSHA256(dateKey, 'us-east-1');
    var serviceKey = _hmacSHA256(regionKey, 'aeropay');
    var signingKey = _hmacSHA256(serviceKey, 'aws4_request');

    String stringToSign = 'AWS4-HMAC-SHA256\n$generateDateHeader()\n$date/us-east-1/aeropay/aws4_request\n' + sha256.convert(utf8.encode(canonicalRequest)).toString();

    List<int> signature = _hmacSHA256(signingKey, stringToSign);

    return bytesToHex(signature);
  }


  List<int> _hmacSHA256(List<int> key, String data) {
    var hmac = Hmac(sha256, key);  // SHA-256 HMAC
    return hmac.convert(utf8.encode(data)).bytes;

  }
  Future<void> startAeropayPayment({
    required String backendApiUrl, // e.g., "https://yourdomain.com/api/create-aeropay-session"
    required double amount,
    required String currency,
    required String redirectUrl,
  }) async {

    // Step 1: Hit your backend API to get the checkout URL
    final response = await http.post(
      Uri.parse(backendApiUrl),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({
        "amount": amount.toStringAsFixed(2),
        "currency": currency,
        "redirectUrl": redirectUrl,
      }),
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      final checkoutUrl = data['checkoutUrl'];

      // Step 2: Redirect to the Aeropay checkout page in an in-app WebView or browser
      if (await canLaunch(checkoutUrl)) {
        await launch(
          checkoutUrl,
          forceSafariVC: true,     // iOS in-app browser
          forceWebView: true,      // Android in-app webview
          enableJavaScript: true,
        );
      } else {
        throw 'Could not launch Aeropay checkout URL';
      }
    } else {
      throw 'Failed to create payment session: ${response.body}';
    }
  }


  /// Exchanges clientId/clientSecret for a merchant-scoped JWT
  Future<String> getMerchantToken() async {
    final basic = base64Encode(utf8.encode('$apiKey:$apiSecret'));
    final res = await http.post(
      Uri.parse('$_base/token'),
      headers: {
        'Content-Type': 'application/json',
        'X-AP-Version': _apiVersion,
        'Authorization': 'Basic $basic',
      },
      body: jsonEncode({
        'scope': 'merchant',
        'merchantId': _merchantId,
      }),
    );
    if (res.statusCode == 200) {
      return jsonDecode(res.body)['token'];
    } else {
      throw Exception('Token request failed → ${res.body}');
    }
  }

  /// Creates a user, then a payment, re-using the same sandbox JWT
  Future<void> createUserAndPay(double amount) async {
    final token = await getMerchantToken();

    // 1. create user
    final userRes = await http.post(
      Uri.parse('$_base/user'),
      headers: {
        'Content-Type': 'application/json',
        'authorizationToken': 'Bearer $token',
        'X-AP-Version': _apiVersion,
      },
      body: jsonEncode({
        'first_name': 'Preeti',
        'last_name':  'Vishwakarma',
        'phone_number': '+12056777111',
        'email': 'management@cle',
      }),
    );
    if (userRes.statusCode != 200) {
      throw Exception('User creation failed → ${userRes.body}');
    }

    final userUuid = jsonDecode(userRes.body)['user']['aeroPassUserUuid'];

    // 2. transact
    final txnRes = await http.post(
      Uri.parse('$_base/transaction'),
      headers: {
        'Content-Type': 'application/json',
        'authorizationToken': 'Bearer $token',
        'X-AP-Version': _apiVersion,
      },
      body: jsonEncode({
        'amount': amount.toStringAsFixed(2),
        'merchantId': _merchantId,
        'uuid': _uuid.v4(),                // guarantee a fresh UUID each time
        'userUuid': userUuid,              // optional depending on endpoint
      }),
    );

    if (txnRes.statusCode == 200) {
      print('✅ Payment success: ${txnRes.body}');
    } else {
      print('❌ Payment failed: ${txnRes.statusCode} → ${txnRes.body}');
    }
  }

  Future<void> createUser(String token) async {
    const String url = 'https://api.sandbox-pay.aero.inc/user';

    const String apiVersion = '2.5';
    String transactionUUID = generateTransactionUUID();
    String date = generateDateString();
    String merchantId = "1584";
    print(' Merchant ID: $merchantId, Transaction UUID: $transactionUUID, Date: $date  token: $token' );

    final Map<String, dynamic> payload = {
      "first_name": "John",
      "last_name": "Doe",
      "phone_number": "+15559876543",
      "email": "john.doe@testmail.com"


    };
    try {
      final response = await http.post(
        Uri.parse(url),
        headers: {
          'Content-Type': 'application/json',
          'authorizationToken': 'Bearer $token',
          'X-API-Version': apiVersion,
        },
        body: jsonEncode(payload),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);

        print('✅ Success: ${data['user']['aeroPassUserUuid']}');
        await makePayment(56.33, "1584", data['user']['aeroPassUserUuid'], token,date);
      } else {
        print('❌ Failed with status: ${response.statusCode}');
        print('User creation Response body: ${response.body}');
      }
    } catch (e) {
      print('❌ Exception occurred: $e');
    }
  }
  Future<void> makePayment(double amount, String merchantId, String transactionUUID, String accessToken,String date) async {
    try {
      print(' Access token: $accessToken, Amount: $amount, Merchant ID: $merchantId, Transaction UUID: $transactionUUID, Date: $date');


      // Construct the request body
      final body = json.encode({
        'amount': amount.toString(),  // AeroPay expects amount to be a string
        'merchantId': merchantId,
        'uuid': transactionUUID,
      });

      // final response = await http.post(
      //   Uri.parse(paymentApiUrl),
      //   headers: {
      //     'Content-Type': 'application/json',
      //   //  'accept': 'application/json',
      //   //  'Host': 'api.sandbox-pay.aero.inc',
      //   //  'Content-Length': '84',
      //     'X-AP-Version': '2.5',  // Make sure to include the correct API version
      //     'authorizationToken': 'Bearer $accessToken',  // Use Bearer token for Authorization header
      //   },
      //   body: body,
      // );
      final response = await http.post(
        Uri.parse('https://api.sandbox-pay.aero.inc/transaction'),
        headers: {
          'Content-Type': 'application/json',
          'authorizationToken': 'Bearer $accessToken',   // exact key
          'X-AP-Version': '2023-07-24',                 // exact date
        },
        body: jsonEncode({
          'amount': amount.toString(),   // stillstring
          'merchantId': merchantId,
          'uuid': transactionUUID,
        }),
      );


      if (response.statusCode == 200) {
        print('Payment successful: ${response.body}');
      } else {
        print('Payment failed: ${response.body} status code: ${response.statusCode}');
      }
    } catch (e) {
      print('Error making payment: $e');
    }
  }
  void handlePayment(double amount) async {
    try {
      // Fetch access token
      String accessToken = await getAccessToken();

      if (accessToken.isNotEmpty) {
        // Proceed to make payment
        String transactionUUID = generateTransactionUUID();
        String date = generateDateString();
        String merchantId = "1584";  // Replace with actual merchant ID
        // Replace with actual amount

        // Make the payment request

        await createUser(accessToken);
      //  print('Amount: $amount, Merchant ID: $merchantId, Transaction UUID: $transactionUUID, Date: $date ' );
        // await startAeropayPayment(
        //   backendApiUrl: 'https://yourdomain.com/api/create-aeropay-session',
        //   amount: 50.00,
        //   currency: 'USD',
        //   redirectUrl: 'https://pay.aero.inc/?token=$accessToken',
        // );
      } else {
        print("Access token is empty. Cannot proceed with payment.");
      }
    } catch (e) {
      print("Failed to handle payment: $e");
    }
  }
}





