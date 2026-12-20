import 'dart:convert';

import 'package:http/http.dart' as http;

class ApiClient {
  ApiClient({http.Client? client}) : _client = client ?? http.Client();

  static const String burningManApiKey =
      '8b036b6e8f668d5267a493568078d8d1';

  final http.Client _client;

  Future<List<dynamic>> getList(
    Uri uri, {
    bool useBurningManCredentials = true,
  }) async {
    final headers = <String, String>{
      'Accept': 'application/json',
      'Content-Type': 'application/json',
    };

    if (useBurningManCredentials) {
      final encodedCredentials =
          base64Encode(utf8.encode('$burningManApiKey:'));
      headers['Authorization'] = 'Basic $encodedCredentials';
    }

    final response = await _client.get(uri, headers: headers);
    if (response.statusCode != 200) {
      throw ApiException(
        'Request failed with status ${response.statusCode}',
        response.statusCode,
      );
    }

    final decoded = json.decode(response.body);
    if (decoded is! List) {
      throw const ApiException('Expected a JSON list response', 0);
    }
    return decoded;
  }
}

class ApiException implements Exception {
  const ApiException(this.message, this.statusCode);

  final String message;
  final int statusCode;

  @override
  String toString() => 'ApiException: $message';
}

