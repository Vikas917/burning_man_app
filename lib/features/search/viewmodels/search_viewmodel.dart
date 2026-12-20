import 'package:burning_man_app/features/events/models/event_model.dart';
import 'package:burning_man_app/features/events/repositories/event_repository.dart';
import 'package:flutter/foundation.dart';

class SearchViewModel extends ChangeNotifier {
  SearchViewModel(this._repository);

  final EventRepository _repository;
  List<EventModel> events = [];
  String query = '';
  bool isLoading = false;
  String? errorMessage;

  List<EventModel> get results {
    final normalizedQuery = query.trim().toLowerCase();
    if (normalizedQuery.isEmpty) return const [];
    return events.where((event) {
      return event.title.toLowerCase().contains(normalizedQuery) ||
          event.category.toLowerCase().contains(normalizedQuery) ||
          event.description.toLowerCase().contains(normalizedQuery);
    }).toList();
  }

  void setQuery(String value) {
    query = value;
    notifyListeners();
  }

  Future<void> loadEvents() async {
    isLoading = true;
    errorMessage = null;
    notifyListeners();
    try {
      events = await _repository.fetchEvents();
    } catch (error) {
      errorMessage = error.toString();
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }
}

