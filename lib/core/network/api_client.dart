import 'dart:convert';
import 'package:http/http.dart' as http;
import '../constants/app_constants.dart';

class ApiClient {
  final http.Client _client;
  String? _token;

  ApiClient({http.Client? client}) : _client = client ?? http.Client();

  /// Configura el token para todas las peticiones futuras
  void setToken(String? token) {
    _token = token;
  }

  Future<dynamic> get(String endpoint, {String? token}) async {
    try {
      final response = await _client.get(
        Uri.parse('${AppConstants.baseUrl}$endpoint'),
        headers: _buildHeaders(token: token ?? _token),
      );
      return _processResponse(response);
    } catch (e) {
      throw Exception('Failed to perform GET request: $e');
    }
  }

  Future<dynamic> post(String endpoint, {Map<String, dynamic>? body, String? token}) async {
    try {
      final response = await _client.post(
        Uri.parse('${AppConstants.baseUrl}$endpoint'),
        headers: _buildHeaders(token: token ?? _token),
        body: body != null ? jsonEncode(body) : null,
      );
      return _processResponse(response);
    } catch (e) {
      throw Exception('Failed to perform POST request: $e');
    }
  }

  Future<dynamic> put(String endpoint, {Map<String, dynamic>? body, String? token}) async {
    try {
      final response = await _client.put(
        Uri.parse('${AppConstants.baseUrl}$endpoint'),
        headers: _buildHeaders(token: token ?? _token),
        body: body != null ? jsonEncode(body) : null,
      );
      return _processResponse(response);
    } catch (e) {
      throw Exception('Failed to perform PUT request: $e');
    }
  }

  Future<dynamic> delete(String endpoint, {String? token}) async {
    try {
      final response = await _client.delete(
        Uri.parse('${AppConstants.baseUrl}$endpoint'),
        headers: _buildHeaders(token: token ?? _token),
      );
      return _processResponse(response);
    } catch (e) {
      throw Exception('Failed to perform DELETE request: $e');
    }
  }

  // lib/core/network/api_client.dart
  Map<String, String> _buildHeaders({String? token}) {
    final headers = <String, String>{
      'Content-Type': 'application/json; charset=UTF-8',
      'ngrok-skip-browser-warning': 'true', // 👈 Importante para ngrok
    };
    if (token != null && token.isNotEmpty) {
      headers['Authorization'] = 'Bearer $token';
    }
    return headers;
  }

  dynamic _processResponse(http.Response response) {
    switch (response.statusCode) {
      case 200:
      case 201:
        if (response.body.isEmpty) return null;
        return jsonDecode(response.body);
      case 400:
        throw Exception('Bad request: ${response.body}');
      case 401:
        throw Exception('Unauthorized');
      case 404:
        throw Exception('Resource not found');
      case 500:
      default:
        throw Exception('Server error occurred: ${response.statusCode}');
    }
  }
}
