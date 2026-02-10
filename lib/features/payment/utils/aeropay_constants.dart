/// Aeropay API Constants and Configuration
///
/// This file contains all API endpoints, merchant IDs, and configuration
/// constants used throughout the Aeropay payment integration.
class AeropayConstants {
  AeropayConstants._();

  // ============================================================================
  // API Configuration
  // ============================================================================

  /// Base URL for Aeropay API (sandbox)
  static const String baseUrl = 'https://api.sandbox-pay.aero.inc';

  /// Token generation endpoint
  static const String tokenEndpoint = '$baseUrl/token';

  /// User management endpoint
  static const String userEndpoint = '$baseUrl/user';

  /// Transaction endpoint
  static const String transactionEndpoint = '$baseUrl/transaction';

  /// Link account from aggregator endpoint
  static const String linkAccountEndpoint =
      '$baseUrl/linkAccountFromAggregator';

  /// Confirm user endpoint (MFA)
  static const String confirmUserEndpoint = '$baseUrl/confirmUser';

  /// Aggregator credentials endpoint
  static const String aggregatorCredentialsEndpoint =
      '$baseUrl/aggregatorCredentials?aggregator=aerosync';

  /// User merchant verification endpoint (for testing)
  static const String userMerchantVerificationEndpoint =
      '$baseUrl/userMerchantVerification';

  // ============================================================================
  // API Credentials (Sandbox)
  // ============================================================================
  // TODO: Move these to environment variables or secure storage

  static const String apiKey = '8e7291d8-d637-40c6-85fa-14883892e884';
  static const String apiSecret = 'dc4d22e3-9f8a-43c6-b8a9-c515aea28850';

  // ============================================================================
  // Merchant IDs
  // ============================================================================

  /// TreeBlazz merchant ID
  static const String merchantIdTreeBlazz = '1584';

  /// Dispensary Partner merchant ID
  static const String merchantIdDispensaryPartner = '2004';

  /// Delivery Partner merchant ID
  static const String merchantIdDeliveryPartner = '2005';

  // ============================================================================
  // API Headers
  // ============================================================================

  static Map<String, String> getJsonHeaders({String? authToken}) {
    final headers = <String, String>{
      'Content-Type': 'application/json',
      'accept': 'application/json',
    };

    if (authToken != null && authToken.isNotEmpty) {
      headers['authorizationToken'] = 'Bearer $authToken';
    }

    return headers;
  }

  static Map<String, String> getJsonHeadersWithVersion({String? authToken}) {
    final headers = getJsonHeaders(authToken: authToken);
    headers['X-API-Version'] = '1.1';
    return headers;
  }

  // ============================================================================
  // Aerosync Widget Configuration
  // ============================================================================

  static const String aerosyncEnvironment = 'sandbox';
  static const String aerosyncTheme = 'light';
  static const String aerosyncAggregator = 'aerosync';

  /// Widget dimensions as percentage of screen
  static const double widgetWidthPercentage = 0.85;
  static const double widgetHeightPercentage = 0.75;
  static const String widgetBackgroundColor = '#FAFAFA';
}
