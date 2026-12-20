import 'dart:convert';

import 'package:http/http.dart' as http;

class ChatRepository {
  ChatRepository({http.Client? client}) : _client = client ?? http.Client();

  final http.Client _client;
  static const _apiKey = 'AIzaSyBg9pZ3xLOhsC3b-y-lgdeXFOzUFR2ivoU';

  Future<String> sendMessage(String message) async {
    final uri = Uri.parse(
      'https://generativelanguage.googleapis.com/v1beta/models/gemini-1.5-flash:generateContent?key=$_apiKey',
    );
    final response = await _client.post(
      uri,
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        'contents': [
          {
            'parts': [
              {'text': message}
            ]
          }
        ]
      }),
    );
    if (response.statusCode != 200) {
      throw Exception('Chat request failed with status ${response.statusCode}');
    }
    final data = json.decode(response.body) as Map<String, dynamic>;
    return data['candidates'][0]['content']['parts'][0]['text'] as String;
  }
}

