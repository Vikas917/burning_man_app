import 'dart:convert';

import 'package:burning_man_app/core/services/storage_service.dart';
import 'package:burning_man_app/features/events/models/event_model.dart';

class EventLocalDataSource {
  EventLocalDataSource({StorageService? storageService})
      : _storage = storageService ?? const StorageService();

  static const _cacheKey = 'remote_events_cache';
  final StorageService _storage;

  Future<List<EventModel>> loadEvents() async {
    final values = await _storage.readStringList(_cacheKey) ?? const <String>[];
    return values
        .map((value) => EventModel.fromMap(
              Map<String, dynamic>.from(jsonDecode(value) as Map),
            ))
        .toList();
  }

  Future<void> saveEvents(List<EventModel> events) async {
    await _storage.writeStringList(
      _cacheKey,
      events.map((event) => jsonEncode(event.toMap())).toList(),
    );
  }
}

