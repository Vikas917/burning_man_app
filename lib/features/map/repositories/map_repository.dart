import 'dart:convert';

import 'package:burning_man_app/core/constants/api_constants.dart';
import 'package:burning_man_app/core/services/location_service.dart';
import 'package:burning_man_app/core/services/storage_service.dart';
import 'package:burning_man_app/features/map/models/map_marker_model.dart';
import 'package:geolocator/geolocator.dart';
import 'package:http/http.dart' as http;
import 'package:latlong2/latlong.dart';

class MapRepository {
  MapRepository({
    http.Client? client,
    LocationService? locationService,
    StorageService? storageService,
  })
      : _client = client ?? http.Client(),
        _locationService = locationService ?? const LocationService(),
        _storage = storageService ?? const StorageService();

  final http.Client _client;
  final LocationService _locationService;
  final StorageService _storage;

  Future<Position> getCurrentPosition() => _locationService.getCurrentPosition();

  Future<List<dynamic>> searchPlaces(String query) async {
    if (query.trim().isEmpty) return [];
    final response = await _client.get(
      Uri.parse(
        '${ApiConstants.placeSearchBaseUrl}?q=${Uri.encodeComponent(query)}&format=json&limit=5',
      ),
      headers: const {'User-Agent': 'BurningManApp'},
    );
    if (response.statusCode != 200) return [];
    final decoded = json.decode(response.body);
    return decoded is List ? decoded : [];
  }

  Future<List<MarkerData>> loadMarkers() async {
    final values = await _storage.readStringList('markers') ?? const [];
    return values
        .map((value) => MarkerData.fromMap(json.decode(value)))
        .toList();
  }

  Future<void> saveMarkers(List<MarkerData> markers) async {
    await _storage.writeStringList(
      'markers',
      markers.map((marker) => json.encode(marker.toMap())).toList(),
    );
  }

  Future<Map<String, dynamic>?> fetchArtRoute({
    required double startLatitude,
    required double startLongitude,
    required double endLatitude,
    required double endLongitude,
  }) async {
    Future<Map<String, dynamic>?> fetchProfile(String profile) async {
      final uri = Uri.parse(
        '${ApiConstants.osrmBaseUrl}/$profile/'
        '$startLongitude,$startLatitude;$endLongitude,$endLatitude'
        '?overview=full&geometries=geojson',
      );
      final response = await _client.get(uri);
      if (response.statusCode != 200) return null;
      final data = json.decode(response.body) as Map<String, dynamic>;
      final routes = data['routes'] as List<dynamic>?;
      if (routes == null || routes.isEmpty) return null;
      return routes.first as Map<String, dynamic>;
    }

    final car = await fetchProfile('driving');
    final cycle = await fetchProfile('cycling');
    if (car == null || cycle == null) return null;

    final carDuration = (car['duration'] as num).toDouble();
    final cycleDuration = (cycle['duration'] as num).toDouble();
    final geometry = car['geometry'] as Map<String, dynamic>?;
    final coordinates = geometry?['coordinates'] as List<dynamic>? ?? const [];
    return {
      'routePoints': coordinates
          .map((coord) => LatLng(
                (coord[1] as num).toDouble(),
                (coord[0] as num).toDouble(),
              ))
          .toList(),
      'distance': '${((car['distance'] as num) / 1000).toStringAsFixed(2)} km',
      'timeCar': '${(carDuration / 60).toStringAsFixed(0)} min by Car',
      'timeBus': '${(carDuration / 45).toStringAsFixed(0)} min by Bus',
      'timeWalk': '${(carDuration / 5).toStringAsFixed(0)} min Walking',
      'timeCycle': '${(cycleDuration / 15).toStringAsFixed(0)} min by Bicycle',
    };
  }
}



