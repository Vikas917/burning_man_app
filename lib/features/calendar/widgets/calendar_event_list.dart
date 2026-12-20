import 'package:burning_man_app/core/widgets/empty_state.dart';
import 'package:flutter/material.dart';

class CalendarEventList extends StatelessWidget {
  const CalendarEventList({super.key, required this.events});

  final List<Map<String, dynamic>> events;

  @override
  Widget build(BuildContext context) {
    if (events.isEmpty) {
      return const EmptyState(message: 'No events for this day!');
    }
    return ListView.builder(
      itemCount: events.length,
      itemBuilder: (context, index) {
        final event = events[index];
        return Card(
          margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
          child: ListTile(
            title: Text(event['title']?.toString() ?? 'Untitled'),
            subtitle: Text(event['description']?.toString() ?? ''),
          ),
        );
      },
    );
  }
}

