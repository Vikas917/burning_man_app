import 'package:burning_man_app/core/widgets/empty_state.dart';
import 'package:burning_man_app/features/events/models/event_model.dart';
import 'package:burning_man_app/features/events/widgets/event_card.dart';
import 'package:flutter/material.dart';

class EventList extends StatelessWidget {
  const EventList({super.key, required this.events, this.onEventTap});

  final List<EventModel> events;
  final ValueChanged<EventModel>? onEventTap;

  @override
  Widget build(BuildContext context) {
    if (events.isEmpty) return const EmptyState(message: 'No events found.');
    return ListView.builder(
      itemCount: events.length,
      itemBuilder: (context, index) {
        final event = events[index];
        return EventCard(event: event, onTap: () => onEventTap?.call(event));
      },
    );
  }
}

