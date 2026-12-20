import 'dart:convert';

import 'package:burning_man_app/core/constants/api_constants.dart';
import 'package:burning_man_app/core/constants/app_constants.dart';
import 'package:burning_man_app/core/network/api_client.dart';
import 'package:http/http.dart' as http;

class ArtRepository {
  ArtRepository({ApiClient? apiClient, http.Client? routingClient})
      : _apiClient = apiClient ?? ApiClient(),
        _routingClient = routingClient ?? http.Client();

  final ApiClient _apiClient;
  final http.Client _routingClient;

  Future<List<dynamic>> fetchArt({int year = AppConstants.defaultYear}) =>
      _apiClient.getList(
        Uri.parse('${ApiConstants.burningManBaseUrl}/art?year=$year'),
      );

  Future<ArtTravelTimes?> fetchTravelTimes({
    required double originLatitude,
    required double originLongitude,
    required double destinationLatitude,
    required double destinationLongitude,
  }) async {
    final durations = <String, double>{};
    for (final profile in const ['walking', 'cycling', 'driving']) {
      final uri = Uri.parse(
        '${ApiConstants.osrmBaseUrl}/$profile/'
        '$originLongitude,$originLatitude;$destinationLongitude,$destinationLatitude?overview=false',
      );
      final response = await _routingClient.get(uri);
      if (response.statusCode != 200) continue;
      final body = jsonDecode(response.body) as Map<String, dynamic>;
      final routes = body['routes'] as List<dynamic>?;
      if (routes == null || routes.isEmpty) continue;
      durations[profile] =
          ((routes.first as Map<String, dynamic>)['duration'] as num).toDouble();
    }
    if (durations.length != 3) return null;
    return ArtTravelTimes(
      walking: '${(durations['walking']! / 5).toStringAsFixed(0)} min',
      cycling: '${(durations['cycling']! / 15).toStringAsFixed(0)} min',
      driving: '${(durations['driving']! / 60).toStringAsFixed(0)} min',
    );
  }
}

class ArtTravelTimes {
  const ArtTravelTimes({
    required this.walking,
    required this.cycling,
    required this.driving,
  });

  final String walking;
  final String cycling;
  final String driving;
}
