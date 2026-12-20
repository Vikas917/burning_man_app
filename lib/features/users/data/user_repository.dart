import 'dart:convert';

import 'package:http/http.dart' as http;

class UserRepository {
  UserRepository({http.Client? client}) : _client = client ?? http.Client();

  final http.Client _client;

  Future<List<dynamic>> fetchUsers() async {
    final encoded = base64Encode(utf8.encode('coalition:skills-test'));
    final response = await _client.get(
      Uri.parse('https://fedskillstest.coalitiontechnologies.workers.dev'),
      headers: {'Authorization': 'Basic $encoded'},
    );
    if (response.statusCode != 200) {
      throw Exception('Failed to load users: ${response.statusCode}');
    }

    final decoded = jsonDecode(response.body);
    if (decoded is List) return decoded;
    if (decoded is Map && decoded['results'] is List) {
      return decoded['results'] as List<dynamic>;
    }
    return [];
  }
}

