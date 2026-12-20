import 'package:burning_man_app/core/constants/app_constants.dart';
import 'package:burning_man_app/features/events/models/event_model.dart';

abstract interface class EventRepository {
  Future<List<EventModel>> fetchEvents({int year = AppConstants.defaultYear});
  Future<List<EventModel>> loadCachedEvents();
}


