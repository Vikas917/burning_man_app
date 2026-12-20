import 'package:burning_man_app/features/events/models/event_model.dart';
import 'package:flutter/foundation.dart';

class FavoritesViewModel extends ChangeNotifier {
  final Set<int> favoriteEventIds = {};
  List<EventModel> events = [];

  List<EventModel> get favoriteEvents => events
      .where((event) => event.id != null && favoriteEventIds.contains(event.id))
      .toList();

  bool isFavorite(int? eventId) =>
      eventId != null && favoriteEventIds.contains(eventId);

  void setEvents(List<EventModel> value) {
    events = value;
    notifyListeners();
  }

  void toggle(int eventId) {
    if (!favoriteEventIds.add(eventId)) favoriteEventIds.remove(eventId);
    notifyListeners();
  }
}
