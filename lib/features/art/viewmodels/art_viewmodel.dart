import 'package:burning_man_app/core/constants/app_constants.dart';
import 'package:burning_man_app/core/services/location_service.dart';
import 'package:burning_man_app/features/art/repositories/art_repository.dart';
import 'package:flutter/foundation.dart';

class ArtViewModel extends ChangeNotifier {
  ArtViewModel(this.repository, {LocationService? locationService})
      : _locationService = locationService ?? const LocationService();

  final ArtRepository repository;
  final LocationService _locationService;
  List<dynamic> artItems = [];
  final Map<String, String> walkingTimes = {};
  final Map<String, String> cyclingTimes = {};
  final Map<String, String> carTimes = {};
  bool isLoading = false;
  String? errorMessage;

  Future<void> fetchArt({int year = AppConstants.defaultYear}) async {
    isLoading = true;
    errorMessage = null;
    notifyListeners();
    try {
      artItems = await repository.fetchArt(year: year);
      isLoading = false;
      notifyListeners();
      await fetchTravelTimes();
    } catch (error) {
      errorMessage = error.toString();
      isLoading = false;
      notifyListeners();
    }
  }

  Future<void> fetchTravelTimes() async {
    try {
      final position = await _locationService.getCurrentPosition();
      for (final art in artItems) {
        final location = art['location'];
        final latitude = location?['gps_latitude'];
        final longitude = location?['gps_longitude'];
        final name = art['name'] as String?;
        if (latitude == null || longitude == null || name == null) continue;

        final times = await repository.fetchTravelTimes(
          originLatitude: position.latitude,
          originLongitude: position.longitude,
          destinationLatitude: (latitude as num).toDouble(),
          destinationLongitude: (longitude as num).toDouble(),
        );
        if (times == null) continue;
        walkingTimes[name] = times.walking;
        cyclingTimes[name] = times.cycling;
        carTimes[name] = times.driving;
      }
      notifyListeners();
    } catch (_) {
      // Location and routing data are optional enhancements.
    }
  }
}


