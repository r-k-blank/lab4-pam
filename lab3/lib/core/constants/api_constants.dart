/// Constantele API-ului
class ApiConstants {
  static const String baseUrl = 'https://test-api-jlbn.onrender.com';
  static const String feedEndpoint = '/v1/feed';
  static const String detailsEndpoint = '/v1/feed/details';

  // Timeout-uri
  static const Duration connectionTimeout = Duration(seconds: 30);
  static const Duration receiveTimeout = Duration(seconds: 30);
}