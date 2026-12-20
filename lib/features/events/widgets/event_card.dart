import 'package:burning_man_app/features/events/models/event_model.dart';
import 'package:flutter/material.dart';

class EventCard extends StatelessWidget {
  const EventCard({super.key, required this.event, this.onTap});

  final EventModel event;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) => Card(
        margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        child: ListTile(
          leading: const CircleAvatar(child: Icon(Icons.event)),
          title: Text(event.title),
          subtitle: Text(event.eventType ?? event.category),
          trailing: event.startTime == null
              ? null
              : Text(event.startTime!, style: Theme.of(context).textTheme.labelSmall),
          onTap: onTap,
        ),
      );
}

