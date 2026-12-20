import 'package:burning_man_app/core/constants/app_constants.dart';
import 'package:burning_man_app/features/events/models/event_model.dart';
import 'package:burning_man_app/features/events/repositories/event_repository.dart';
import 'package:flutter/foundation.dart';

class EventsViewModel extends ChangeNotifier {
  EventsViewModel(this._repository);

  final EventRepository _repository;
  List<EventModel> events = [];
  bool isLoading = false;
  String? errorMessage;

  Future<void> loadEvents({int year = AppConstants.defaultYear}) async {
    isLoading = true;
    errorMessage = null;
    notifyListeners();
    try {
      events = await _repository.fetchEvents(year: year);
    } catch (error) {
      errorMessage = error.toString();
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }
}

