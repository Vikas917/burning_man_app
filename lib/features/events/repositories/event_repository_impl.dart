import 'package:burning_man_app/core/constants/app_constants.dart';
import 'package:burning_man_app/features/events/data/event_local_data_source.dart';
import 'package:burning_man_app/features/events/data/event_remote_data_source.dart';
import 'package:burning_man_app/features/events/models/event_model.dart';
import 'package:burning_man_app/features/events/repositories/event_repository.dart';

class EventRepositoryImpl implements EventRepository {
  EventRepositoryImpl({
    EventRemoteDataSource? remoteDataSource,
    EventLocalDataSource? localDataSource,
  })  : _remoteDataSource = remoteDataSource ?? EventRemoteDataSource(),
        _localDataSource = localDataSource ?? EventLocalDataSource();

  final EventRemoteDataSource _remoteDataSource;
  final EventLocalDataSource _localDataSource;

  @override
  Future<List<EventModel>> fetchEvents({int year = AppConstants.defaultYear}) async {
    try {
      final events = await _remoteDataSource.fetchEvents(year: year);
      await _localDataSource.saveEvents(events);
      return events;
    } catch (_) {
      final cached = await loadCachedEvents();
      if (cached.isNotEmpty) return cached;
      rethrow;
    }
  }

  @override
  Future<List<EventModel>> loadCachedEvents() => _localDataSource.loadEvents();
}

