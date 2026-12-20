import 'package:http/http.dart' as http;

class MediaRepository {
  MediaRepository({http.Client? client}) : _client = client ?? http.Client();

  final http.Client _client;

  Future<bool> videoUrlIsAvailable(String url) async {
    try {
      final response = await _client.head(Uri.parse(url));
      return response.statusCode >= 200 && response.statusCode < 400;
    } catch (_) {
      return false;
    }
  }
}

