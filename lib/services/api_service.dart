import 'dart:convert';
import 'package:http/http.dart' as http;

/// A comprehensive API service for handling HTTP requests.
/// You can add authentication tokens, interceptors, or custom error handling here.
class ApiService {
  // Base URL of your backend API
  static const String _baseUrl = 'https://your-api-domain.com/api';

  /// Common headers used in all requests.
  /// Add authorization tokens here if needed.
  static Map<String, String> get _defaultHeaders => {
    'Content-Type': 'application/json',
    'Accept': 'application/json',
    // Example Authorization header:
    // 'Authorization': 'Bearer YOUR_ACCESS_TOKEN',
  };

  /// Generic GET request.
  /// [endpoint] is the relative path after the base URL.
  /// Returns decoded JSON data on success.
  static Future<dynamic> get(String endpoint) async {
    final Uri url = Uri.parse('$_baseUrl/$endpoint');

    try {
      final response = await http.get(url, headers: _defaultHeaders);

      _checkResponseStatus(response);

      return json.decode(response.body);
    } catch (error) {
      // You can customize error handling or logging here
      throw Exception('GET request error: $error');
    }
  }

  /// Generic POST request.
  /// [endpoint] is the relative API path.
  /// [data] is the body sent as JSON.
  /// Returns decoded JSON response on success.
  static Future<dynamic> post(String endpoint, Map<String, dynamic> data) async {
    final Uri url = Uri.parse('$_baseUrl/$endpoint');

    try {
      final response = await http.post(
        url,
        headers: _defaultHeaders,
        body: json.encode(data),
      );

      _checkResponseStatus(response);

      return json.decode(response.body);
    } catch (error) {
      throw Exception('POST request error: $error');
    }
  }

  /// Generic PUT request.
  /// Used to update existing resources.
  /// Returns decoded JSON response on success.
  static Future<dynamic> put(String endpoint, Map<String, dynamic> data) async {
    final Uri url = Uri.parse('$_baseUrl/$endpoint');

    try {
      final response = await http.put(
        url,
        headers: _defaultHeaders,
        body: json.encode(data),
      );

      _checkResponseStatus(response);

      return json.decode(response.body);
    } catch (error) {
      throw Exception('PUT request error: $error');
    }
  }

  /// Generic DELETE request.
  /// Used to delete a resource identified by [endpoint].
  /// Returns decoded JSON response or status on success.
  static Future<dynamic> delete(String endpoint) async {
    final Uri url = Uri.parse('$_baseUrl/$endpoint');

    try {
      final response = await http.delete(
        url,
        headers: _defaultHeaders,
      );

      _checkResponseStatus(response);

      // Some APIs return an empty body on DELETE
      if (response.body.isNotEmpty) {
        return json.decode(response.body);
      } else {
        return {'status': 'deleted'};
      }
    } catch (error) {
      throw Exception('DELETE request error: $error');
    }
  }

  /// Private helper to validate HTTP response status codes.
  /// Throws detailed exceptions on error status codes.
  static void _checkResponseStatus(http.Response response) {
    if (response.statusCode >= 200 && response.statusCode < 300) {
      // Success responses (200-299)
      return;
    } else if (response.statusCode == 400) {
      throw Exception('Bad request: ${response.body}');
    } else if (response.statusCode == 401) {
      throw Exception('Unauthorized: ${response.body}');
    } else if (response.statusCode == 403) {
      throw Exception('Forbidden: ${response.body}');
    } else if (response.statusCode == 404) {
      throw Exception('Not Found: ${response.body}');
    } else if (response.statusCode >= 500) {
      throw Exception('Server error: ${response.statusCode}');
    } else {
      throw Exception('HTTP error: ${response.statusCode} - ${response.body}');
    }
  }
}
