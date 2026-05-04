import 'dart:convert';

import 'package:http/http.dart' as http;

/// Minimal HTTP wrapper. Real apps should use Dio + Retrofit; here we
/// stay deliberately small so the architecture is the focus.
class ApiClient {
  ApiClient({this.baseUrl = 'https://dummyjson.com', http.Client? client})
    : _client = client ?? http.Client();

  final String baseUrl;
  final http.Client _client;

  Future<Map<String, dynamic>> getJson(String path) async {
    final response = await _client.get(Uri.parse('$baseUrl$path'));
    if (response.statusCode >= 200 && response.statusCode < 300) {
      final decoded = jsonDecode(response.body);
      if (decoded is Map<String, dynamic>) return decoded;
      throw const FormatException('Expected JSON object');
    }
    throw HttpException('HTTP ${response.statusCode}');
  }

  void close() => _client.close();
}

class HttpException implements Exception {
  HttpException(this.message);
  final String message;

  @override
  String toString() => message;
}
