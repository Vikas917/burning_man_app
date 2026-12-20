import 'package:burning_man_app/features/events/models/event_model.dart';
import 'package:burning_man_app/features/favorites/viewmodels/favorites_viewmodel.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class EventDetailsScreen extends StatelessWidget {
  const EventDetailsScreen({super.key, required this.event});

  final EventModel event;

  @override
  Widget build(BuildContext context) {
    final favoriteIds = context.watch<FavoritesViewModel>().favoriteEventIds;
    final eventId = event.id;
    final isFavorite = eventId != null && favoriteIds.contains(eventId);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Event Details'),
        backgroundColor: Colors.deepOrangeAccent,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              event.title,
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    color: Colors.deepOrangeAccent,
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const SizedBox(height: 12),
            Chip(label: Text(event.eventType ?? event.category)),
            Text(event.startTime ?? event.date),
            const SizedBox(height: 16),
            Text(event.description),
            if (event.contact != null) ...[
              const SizedBox(height: 12),
              Text('Contact: ${event.contact}'),
            ],
            if (event.otherLocation != null) ...[
              const SizedBox(height: 8),
              Text('Location: ${event.otherLocation}'),
            ],
          ],
        ),
      ),
      floatingActionButton: eventId == null
          ? null
          : FloatingActionButton(
              onPressed: () => context.read<FavoritesViewModel>().toggle(eventId),
              backgroundColor: isFavorite ? Colors.red : Colors.white,
              child: Icon(
                isFavorite ? Icons.favorite : Icons.favorite_border,
                color: isFavorite ? Colors.white : Colors.deepOrangeAccent,
              ),
            ),
    );
  }
}