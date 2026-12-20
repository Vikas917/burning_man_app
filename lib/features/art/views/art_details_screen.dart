import 'art_map_screen.dart';
import 'package:flutter/material.dart';

class ArtDetailsScreen extends StatelessWidget {
  const ArtDetailsScreen({super.key, required this.art});

  final Map<String, dynamic> art;

  @override
  Widget build(BuildContext context) {
    final location = art['location'];
    final latitude = location is Map
        ? double.tryParse(location['gps_latitude']?.toString() ?? '')
        : null;
    final longitude = location is Map
        ? double.tryParse(location['gps_longitude']?.toString() ?? '')
        : null;
    final images = art['images'];
    final imageUrl = images is List && images.isNotEmpty && images.first is Map
        ? images.first['thumbnail_url']?.toString()
        : art['image_url']?.toString();

    return Scaffold(
      appBar: AppBar(
        title: Text(art['name']?.toString() ?? 'Artwork'),
        backgroundColor: Colors.deepOrangeAccent,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          if (imageUrl != null && imageUrl.isNotEmpty)
            Image.network(
              imageUrl,
              height: 240,
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) => const Icon(Icons.broken_image, size: 48),
            ),
          const SizedBox(height: 16),
          Text(
            art['name']?.toString() ?? 'No Name',
            style: Theme.of(context).textTheme.headlineSmall,
          ),
          const SizedBox(height: 8),
          Text('Artist: ${art['artist']?.toString() ?? 'Unknown Artist'}'),
          const SizedBox(height: 12),
          Text(art['description']?.toString() ?? 'No description available.'),
          if (latitude != null && longitude != null) ...[
            const SizedBox(height: 20),
            FilledButton.icon(
              onPressed: () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => ArtMapScreen(
                    latitude: latitude,
                    longitude: longitude,
                    artName: art['name']?.toString() ?? 'Artwork',
                  ),
                ),
              ),
              icon: const Icon(Icons.map),
              label: const Text('View on map'),
            ),
          ],
        ],
      ),
    );
  }
}


