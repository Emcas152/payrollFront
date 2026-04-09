import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:http/http.dart' as http;
import 'package:http/browser_client.dart' show BrowserClient;
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:logger/logger.dart';

class ApiService {
  static final String baseUrl =
      dotenv.env['API_BASE_URL'] ?? 'http://localhost/rrhhpayroll/public/api';
  static const storage = FlutterSecureStorage();
  static final logger = Logger();

  // Use a dedicated client. On Web, enable credentials to support cookies (e.g., Laravel Sanctum).
  static final http.Client _client = kIsWeb
      ? (BrowserClient()..withCredentials = true)
      : http.Client();

  static Future<String?> getToken() async {
    return await storage.read(key: 'auth_token');
  }

  static Future<void> saveToken(String token) async {
    await storage.write(key: 'auth_token', value: token);
  }

  static Future<void> deleteToken() async {
    await storage.delete(key: 'auth_token');
  }

  static Map<String, String> _getHeaders({bool requiresAuth = true}) {
    final headers = {
      'Content-Type': 'application/json',
      'Accept': 'application/json',
    };
    
    return headers;
  }

  static Future<Map<String, String>> _getAuthHeaders() async {
    final token = await getToken();
    final headers = <String, String>{
      'Content-Type': 'application/json',
      'Accept': 'application/json',
    };
    if (token != null && token.isNotEmpty) {
      headers['Authorization'] = 'Bearer $token';
    }
    return headers;
  }

  // GET Request
  static Future<dynamic> get(String endpoint, {bool requiresAuth = true}) async {
    try {
      final headers = requiresAuth ? await _getAuthHeaders() : _getHeaders(requiresAuth: false);
      final response = await _client.get(
        Uri.parse('$baseUrl$endpoint'),
        headers: headers,
      );

      logger.d('GET $baseUrl$endpoint - Status: ${response.statusCode}');
      return _handleResponse(response);
    } catch (e) {
      logger.e('Error in GET request: $e');
      rethrow;
    }
  }

  // POST Request
  static Future<dynamic> post(String endpoint, dynamic data, {bool requiresAuth = true}) async {
    try {
      final headers = requiresAuth ? await _getAuthHeaders() : _getHeaders(requiresAuth: false);
      final response = await _client.post(
        Uri.parse('$baseUrl$endpoint'),
        headers: headers,
        body: jsonEncode(data),
      );

      logger.d('POST $baseUrl$endpoint - Status: ${response.statusCode}');
      return _handleResponse(response);
    } catch (e) {
      logger.e('Error in POST request: $e');
      rethrow;
    }
  }

  // PUT Request
  static Future<dynamic> put(String endpoint, dynamic data, {bool requiresAuth = true}) async {
    try {
      final headers = requiresAuth ? await _getAuthHeaders() : _getHeaders(requiresAuth: false);
      final response = await _client.put(
        Uri.parse('$baseUrl$endpoint'),
        headers: headers,
        body: jsonEncode(data),
      );

      logger.d('PUT $baseUrl$endpoint - Status: ${response.statusCode}');
      return _handleResponse(response);
    } catch (e) {
      logger.e('Error in PUT request: $e');
      rethrow;
    }
  }

  // DELETE Request
  static Future<dynamic> delete(String endpoint, {bool requiresAuth = true}) async {
    try {
      final headers = requiresAuth ? await _getAuthHeaders() : _getHeaders(requiresAuth: false);
      final response = await _client.delete(
        Uri.parse('$baseUrl$endpoint'),
        headers: headers,
      );

      logger.d('DELETE $baseUrl$endpoint - Status: ${response.statusCode}');
      return _handleResponse(response);
    } catch (e) {
      logger.e('Error in DELETE request: $e');
      rethrow;
    }
  }

  static dynamic _handleResponse(http.Response response) {
    final statusCode = response.statusCode;
    
    if (statusCode >= 200 && statusCode < 300) {
      if (response.body.isEmpty) {
        return {'message': 'Success'};
      }
      try {
        return jsonDecode(response.body);
      } catch (_) {
        // Non-JSON success payload
        return {'message': response.body};
      }
    } else if (statusCode == 401) {
      throw Exception('No autorizado. Por favor inicie sesión nuevamente.');
    } else if (statusCode == 404) {
      throw Exception('Recurso no encontrado');
    } else if (statusCode == 500) {
      throw Exception('Error del servidor');
    } else {
      try {
        final error = jsonDecode(response.body);
        throw Exception(error['message'] ?? 'Error desconocido');
      } catch (_) {
        throw Exception('Error desconocido');
      }
    }
  }
}
