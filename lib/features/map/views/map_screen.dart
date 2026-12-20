import 'package:burning_man_app/features/map/viewmodels/map_viewmodel.dart';
import 'package:burning_man_app/core/constants/api_constants.dart';
import 'package:burning_man_app/core/constants/app_constants.dart';
import 'package:burning_man_app/features/profile/views/profile_screen.dart';
import 'package:burning_man_app/features/chat/views/chat_bot_screen.dart';
import '../models/map_marker_model.dart';
import '../widgets/map_marker_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:provider/provider.dart';

class MapScreen extends StatefulWidget {
  const MapScreen({super.key});

  @override
  State<MapScreen> createState() => _MapScreenState();
}

class _MapScreenState extends State<MapScreen> {
  final MapController _mapController = MapController();
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<MapViewModel>().loadMarkers();
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _showMarkerDialog(BuildContext context, LatLng position) async {
    final titleController = TextEditingController();
    final descriptionController = TextEditingController();

    await showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Add Marker'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(controller: titleController, decoration: const InputDecoration(labelText: 'Title')),
            TextField(controller: descriptionController, decoration: const InputDecoration(labelText: 'Description')),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(dialogContext), child: const Text('Cancel')),
          TextButton(
            onPressed: () async {
              final viewModel = context.read<MapViewModel>();
              viewModel.selectPosition(position);
              await viewModel.addMarker(titleController.text, descriptionController.text);
              if (dialogContext.mounted) Navigator.pop(dialogContext);
            },
            child: const Text('Save'),
          ),
        ],
      ),
    );
  }

  void _showMarkerInfo(BuildContext context, MarkerData marker) {
    showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(marker.title),
        content: Text(marker.description),
        actions: [
          TextButton(onPressed: () => Navigator.pop(dialogContext), child: const Text('Close')),
          TextButton(
            onPressed: () async {
              await context.read<MapViewModel>().deleteMarker(marker);
              if (dialogContext.mounted) Navigator.pop(dialogContext);
            },
            child: const Text('Delete'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<MapViewModel>();

    final markers = viewModel.markers
        .map((data) => Marker(
              point: data.position,
              width: 80,
              height: 80,
              child: MapMarkerWidget(
                marker: data,
                onTap: () => _showMarkerInfo(context, data),
              ),
            ))
        .toList();

    return Scaffold(
      body: Stack(
        children: [
          FlutterMap(
            mapController: _mapController,
            options: MapOptions(
              initialCenter: viewModel.myLocation ??
                  const LatLng(
                    AppConstants.defaultLatitude,
                    AppConstants.defaultLongitude,
                  ),
              initialZoom: 13,
              onTap: (_, position) => viewModel.selectPosition(position),
            ),
            children: [
              TileLayer(urlTemplate: ApiConstants.osmTileTemplate),
              MarkerLayer(markers: markers),
              if (viewModel.myLocation != null)
                MarkerLayer(markers: [
                  Marker(
                    point: viewModel.myLocation!,
                    width: 80,
                    height: 80,
                    child: const Icon(Icons.location_on, color: Colors.green, size: 40),
                  ),
                ]),
            ],
          ),
          Positioned(
            top: 40,
            right: 16,
            child: FloatingActionButton.small(
              heroTag: 'profile-shortcut',
              onPressed: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => ProfilePage()),
              ),
              child: const Icon(Icons.person),
            ),
          ),
          Positioned(
            bottom: 90,
            left: 16,
            child: FloatingActionButton.small(
              heroTag: 'chat-shortcut',
              onPressed: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => ChatBotPage()),
              ),
              child: const Icon(Icons.chat),
            ),
          ),
          Positioned(
            top: 40,
            left: 15,
            right: 15,
            child: Column(
              children: [
                TextField(
                  controller: _searchController,
                  decoration: InputDecoration(
                    hintText: 'Search place...',
                    filled: true,
                    fillColor: Colors.white,
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(50), borderSide: BorderSide.none),
                    prefixIcon: const Icon(Icons.search, color: Colors.deepOrangeAccent),
                    suffixIcon: viewModel.isSearching
                        ? IconButton(
                            onPressed: () {
                              _searchController.clear();
                              viewModel.clearSearch();
                            },
                            icon: const Icon(Icons.clear),
                          )
                        : null,
                  ),
                  onTap: () => viewModel.setSearching(true),
                  onChanged: viewModel.searchPlaces,
                ),
                if (viewModel.isSearching && viewModel.searchResults.isNotEmpty)
                  Container(
                    color: Colors.white,
                    child: ListView.builder(
                      shrinkWrap: true,
                      itemCount: viewModel.searchResults.length,
                      itemBuilder: (_, index) {
                        final place = viewModel.searchResults[index];
                        return ListTile(
                          title: Text(place['display_name'] ?? ''),
                          onTap: () {
                            final location = LatLng(
                              double.parse(place['lat']),
                              double.parse(place['lon']),
                            );
                            viewModel.selectPosition(location);
                            viewModel.clearSearch();
                            _searchController.clear();
                            _mapController.move(location, 15);
                          },
                        );
                      },
                    ),
                  ),
              ],
            ),
          ),
          Positioned(
            bottom: 20,
            left: 20,
            child: FloatingActionButton(
              backgroundColor: viewModel.isDragging ? Colors.redAccent : Colors.deepOrangeAccent,
              onPressed: () => viewModel.setDragging(!viewModel.isDragging),
              child: Icon(viewModel.isDragging ? Icons.wrong_location : Icons.add_location),
            ),
          ),
          Positioned(
            bottom: 20,
            right: 20,
            child: Column(
              children: [
                FloatingActionButton(
                  backgroundColor: Colors.white,
                  foregroundColor: Colors.deepOrangeAccent,
                  onPressed: () async {
                    await viewModel.showCurrentLocation();
                    if (viewModel.myLocation != null) {
                      _mapController.move(viewModel.myLocation!, 15);
                    }
                  },
                  child: const Icon(Icons.location_searching_rounded),
                ),
                if (viewModel.isDragging)
                  Padding(
                    padding: const EdgeInsets.only(top: 20),
                    child: FloatingActionButton(
                      backgroundColor: Colors.green,
                      onPressed: () {
                        if (viewModel.draggedPosition != null) {
                          _showMarkerDialog(context, viewModel.draggedPosition!);
                        }
                        viewModel.setDragging(false);
                      },
                      child: const Icon(Icons.check),
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}


