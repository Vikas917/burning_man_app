import 'package:burning_man_app/core/constants/api_constants.dart';
import 'package:burning_man_app/core/constants/app_constants.dart';
import 'package:burning_man_app/core/network/api_client.dart';
import 'package:burning_man_app/features/events/models/event_model.dart';

class EventRemoteDataSource {
  EventRemoteDataSource({ApiClient? apiClient})
      : _apiClient = apiClient ?? ApiClient();

  final ApiClient _apiClient;

  Future<List<EventModel>> fetchEvents({int year = AppConstants.defaultYear}) async {
    final values = await _apiClient.getList(
      Uri.parse('${ApiConstants.burningManBaseUrl}/event?year=$year'),
    );
    return values
        .whereType<Map>()
        .map((value) => EventModel.fromApi(Map<String, dynamic>.from(value)))
        .toList();
  }
}

