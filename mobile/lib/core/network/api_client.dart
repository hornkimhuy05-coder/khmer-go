import 'package:http/http.dart' as http;
import 'dart:convert';
import 'api_endpoints.dart';

// TODO: Implement - HTTP client wrapper
class ApiClient {
  final http.Client _client;

  ApiClient({http.Client? client}) : _client = client ?? http.Client();

  Future<dynamic> get(String endpoint, {Map<String, String>? headers}) async {
    // TODO: Implement
    final response = await _client.get(
      Uri.parse('${ApiEndpoints.baseUrl}$endpoint'),
      headers: _defaultHeaders(headers),
    );
    return _handleResponse(response);
  }

  Future<dynamic> post(String endpoint, dynamic body,
      {Map<String, String>? headers}) async {
    // TODO: Implement
    final response = await _client.post(
      Uri.parse('${ApiEndpoints.baseUrl}$endpoint'),
      headers: _defaultHeaders(headers),
      body: jsonEncode(body),
    );
    return _handleResponse(response);
  }

  Map<String, String> _defaultHeaders(Map<String, String>? extra) {
    return {
      'Content-Type': 'application/json',
      ...?extra,
    };
  }

  dynamic _handleResponse(http.Response response) {
    if (response.statusCode >= 200 && response.statusCode < 300) {
      return jsonDecode(response.body);
    }
    throw Exception('HTTP Error ${response.statusCode}: ${response.body}');
  }
}
