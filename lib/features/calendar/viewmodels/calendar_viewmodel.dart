import 'package:burning_man_app/features/calendar/repositories/calendar_repository.dart';
import 'package:flutter/foundation.dart';
import 'package:intl/intl.dart';

class CalendarViewModel extends ChangeNotifier {
  CalendarViewModel(this.repository);

  final CalendarRepository repository;
  final DateFormat dateFormat = DateFormat('yyyy-MM-dd');
  Map<DateTime, List<Map<String, dynamic>>> groupedEvents = {};
  DateTime selectedDate = DateTime.now();

  Future<void> loadEvents() async {
    groupedEvents = await repository.loadGroupedEvents();
    notifyListeners();
  }

  List<Map<String, dynamic>> eventsForDay(DateTime date) {
    return groupedEvents[DateTime(date.year, date.month, date.day)] ?? const [];
  }

  void selectDate(DateTime date) {
    selectedDate = DateTime(date.year, date.month, date.day);
    notifyListeners();
  }

  Future<void> addEvent(String title, String description, DateTime date) async {
    final dateKey = DateTime(date.year, date.month, date.day);
    final event = {
      'title': title,
      'description': description,
      'date': dateFormat.format(date),
    };
    groupedEvents.putIfAbsent(dateKey, () => []).add(event);
    await repository.saveGroupedEvents(groupedEvents);
    notifyListeners();
  }
}


