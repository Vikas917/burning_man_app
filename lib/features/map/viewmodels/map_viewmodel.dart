import 'package:burning_man_app/features/map/repositories/map_repository.dart';
import 'package:burning_man_app/features/map/models/map_marker_model.dart';
import 'package:flutter/foundation.dart';
import 'package:latlong2/latlong.dart';

class MapViewModel extends ChangeNotifier {
  MapViewModel(this.repository);

  final MapRepository repository;
  List<MarkerData> markers = [];
  List<dynamic> searchResults = [];
  LatLng? myLocation;
  LatLng? selectedPosition;
  LatLng? draggedPosition;
  bool isDragging = false;
  bool isSearching = false;
  String? errorMessage;

  List<LatLng> routePoints = [];
  String routeDistance = '';
  String timeCar = '';
  String timeBus = '';
  String timeWalk = '';
  String timeCycle = '';

  Future<void> loadMarkers() async {
    markers = await repository.loadMarkers();
    notifyListeners();
  }

  Future<void> showCurrentLocation() async {
    try {
      final position = await repository.getCurrentPosition();
      myLocation = LatLng(position.latitude, position.longitude);
      errorMessage = null;
    } catch (error) {
      errorMessage = error.toString();
    }
    notifyListeners();
  }

  Future<void> searchPlaces(String query) async {
    searchResults = await repository.searchPlaces(query);
    notifyListeners();
  }

  void clearSearch() {
    searchResults = [];
    isSearching = false;
    notifyListeners();
  }

  void setSearching(bool value) {
    isSearching = value;
    notifyListeners();
  }

  void selectPosition(LatLng position) {
    selectedPosition = position;
    draggedPosition = position;
    notifyListeners();
  }

  void setDragging(bool value) {
    isDragging = value;
    if (!value) draggedPosition = null;
    notifyListeners();
  }

  Future<void> addMarker(String title, String description) async {
    final position = draggedPosition ?? selectedPosition;
    if (position == null) return;
    markers.add(MarkerData(position: position, title: title, description: description));
    await repository.saveMarkers(markers);
    isDragging = false;
    draggedPosition = null;
    notifyListeners();
  }

  Future<void> deleteMarker(MarkerData marker) async {
    markers.remove(marker);
    await repository.saveMarkers(markers);
    notifyListeners();
  }

  Future<void> fetchArtRoute({
    required double endLatitude,
    required double endLongitude,
  }) async {
    if (myLocation == null) return;
    final response = await repository.fetchArtRoute(
      startLatitude: myLocation!.latitude,
      startLongitude: myLocation!.longitude,
      endLatitude: endLatitude,
      endLongitude: endLongitude,
    );
    if (response == null) return;
    routePoints = response['routePoints'] as List<LatLng>;
    routeDistance = response['distance'] as String;
    timeCar = response['timeCar'] as String;
    timeBus = response['timeBus'] as String;
    timeWalk = response['timeWalk'] as String;
    timeCycle = response['timeCycle'] as String;
    notifyListeners();
  }
}

