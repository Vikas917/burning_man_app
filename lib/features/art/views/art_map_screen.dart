import 'package:burning_man_app/core/constants/api_constants.dart';
import 'package:burning_man_app/core/constants/app_constants.dart';
import 'package:burning_man_app/features/map/viewmodels/map_viewmodel.dart';
import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:provider/provider.dart';

class ArtMapScreen extends StatefulWidget {
  const ArtMapScreen({
    super.key,
    required this.latitude,
    required this.longitude,
    required this.artName,
  });

  final double latitude;
  final double longitude;
  final String artName;

  @override
  State<ArtMapScreen> createState() => _ArtMapScreenState();
}

class _ArtMapScreenState extends State<ArtMapScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      final mapViewModel = context.read<MapViewModel>();
      await mapViewModel.showCurrentLocation();
      await mapViewModel.fetchArtRoute(
        endLatitude: widget.latitude,
        endLongitude: widget.longitude,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    final mapViewModel = context.watch<MapViewModel>();
    final destination = LatLng(widget.latitude, widget.longitude);
    final currentLocation = mapViewModel.myLocation;
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.artName),
        backgroundColor: Colors.deepOrangeAccent,
      ),
      body: Stack(
        children: [
          FlutterMap(
            options: MapOptions(
              initialCenter: currentLocation ??
                  const LatLng(
                    AppConstants.defaultLatitude,
                    AppConstants.defaultLongitude,
                  ),
              initialZoom: 14,
            ),
            children: [
              TileLayer(urlTemplate: ApiConstants.osmTileTemplate),
              if (mapViewModel.routePoints.isNotEmpty)
                PolylineLayer(
                  polylines: [
                    Polyline(
                      points: mapViewModel.routePoints,
                      color: Colors.blue,
                      strokeWidth: 4,
                    ),
                  ],
                ),
              MarkerLayer(
                markers: [
                  if (currentLocation != null)
                    Marker(
                      point: currentLocation,
                      width: 40,
                      height: 40,
                      child: const Icon(
                        Icons.person_pin_circle,
                        color: Colors.blue,
                        size: 40,
                      ),
                    ),
                  Marker(
                    point: destination,
                    width: 40,
                    height: 40,
                    child: const Icon(
                      Icons.location_pin,
                      color: Colors.red,
                      size: 40,
                    ),
                  ),
                ],
              ),
            ],
          ),
          if (mapViewModel.routeDistance.isNotEmpty)
            Align(
              alignment: Alignment.bottomCenter,
              child: Card(
                margin: const EdgeInsets.all(16),
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Text(
                    '${mapViewModel.routeDistance} · ${mapViewModel.timeCar}',
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}


