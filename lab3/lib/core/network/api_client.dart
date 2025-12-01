import 'dart:convert';
import 'dart:io';
import 'dart:async';
import 'package:http/http.dart' as http;
import '../constants/api_constants.dart';
import '../error/exceptions.dart';

/// Client HTTP pentru comunicarea cu API-ul
class ApiClient {
  final http.Client client;

  ApiClient({http.Client? client}) : client = client ?? http.Client();

  /// Efectuează un GET request
  Future<Map<String, dynamic>> get(String endpoint) async {
    try {
      final uri = Uri.parse('${ApiConstants.baseUrl}$endpoint');

      final response = await client
          .get(uri)
          .timeout(ApiConstants.connectionTimeout);

      return _handleResponse(response);
    } on ServerException {
      rethrow;
    } on SocketException catch (e) {
      throw NetworkException('No internet connection: ${e.message}');
    } on TimeoutException {
      throw NetworkException('Connection timeout');
    } on http.ClientException catch (e) {
      throw NetworkException('Client error: ${e.message}');
    } catch (e) {
      throw NetworkException('Network error: ${e.toString()}');
    }
  }

  /// Procesează răspunsul HTTP
  Map<String, dynamic> _handleResponse(http.Response response) {
    if (response.statusCode == 200) {
      try {
        final decoded = json.decode(response.body);
        if (decoded is Map<String, dynamic>) {
          return decoded;
        } else {
          throw ServerException('Invalid response format');
        }
      } catch (e) {
        throw ServerException('Invalid JSON response: ${e.toString()}');
      }
    } else if (response.statusCode == 404) {
      throw ServerException('Resource not found');
    } else if (response.statusCode >= 500) {
      throw ServerException('Server error: ${response.statusCode}');
    } else {
      throw ServerException('Request failed: ${response.statusCode}');
    }
  }
}