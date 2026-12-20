import 'package:burning_man_app/core/widgets/empty_state.dart';
import 'package:burning_man_app/features/events/views/event_details_screen.dart';
import 'package:burning_man_app/features/events/widgets/event_card.dart';
import 'package:burning_man_app/features/favorites/viewmodels/favorites_viewmodel.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class FavoritesPage extends StatelessWidget {
  const FavoritesPage({super.key});

  @override
  Widget build(BuildContext context) {
    final favorites = context.watch<FavoritesViewModel>();
    final events = favorites.favoriteEvents;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Favorites'),
        backgroundColor: Colors.deepOrangeAccent,
      ),
      body: events.isEmpty
          ? const EmptyState(message: 'No favorites yet!')
          : ListView.builder(
              itemCount: events.length,
              itemBuilder: (context, index) {
                final event = events[index];
                return EventCard(
                  event: event,
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => EventDetailsScreen(event: event),
                    ),
                  ),
                );
              },
            ),
    );
  }
}