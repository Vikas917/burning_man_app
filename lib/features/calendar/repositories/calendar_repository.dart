import 'dart:convert';

import 'package:burning_man_app/core/services/storage_service.dart';
import 'package:intl/intl.dart';

class CalendarRepository {
  CalendarRepository({StorageService? storageService})
      : _storage = storageService ?? const StorageService();

  static const _eventsKey = 'events';
  final StorageService _storage;
  final DateFormat dateFormat = DateFormat('yyyy-MM-dd');

  Future<Map<DateTime, List<Map<String, dynamic>>>> loadGroupedEvents() async {
    final eventsData = await _storage.readStringList(_eventsKey) ?? const [];
    final grouped = <DateTime, List<Map<String, dynamic>>>{};

    for (final eventJson in eventsData) {
      final event = Map<String, dynamic>.from(jsonDecode(eventJson));
      final eventDate = dateFormat.parse(event['date'] as String);
      final key = DateTime(eventDate.year, eventDate.month, eventDate.day);
      grouped.putIfAbsent(key, () => []).add(event);
    }
    return grouped;
  }

  Future<void> saveGroupedEvents(
    Map<DateTime, List<Map<String, dynamic>>> grouped,
  ) async {
    final events = <String>[];
    for (final dayEvents in grouped.values) {
      for (final event in dayEvents) {
        events.add(jsonEncode(event));
      }
    }
    await _storage.writeStringList(_eventsKey, events);
  }
}


