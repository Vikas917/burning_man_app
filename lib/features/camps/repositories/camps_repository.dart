import 'package:burning_man_app/core/constants/api_constants.dart';
import 'package:burning_man_app/core/constants/app_constants.dart';
import 'package:burning_man_app/core/network/api_client.dart';

class CampsRepository {
  CampsRepository({ApiClient? apiClient})
      : _apiClient = apiClient ?? ApiClient();

  final ApiClient _apiClient;

  Future<List<dynamic>> fetchCamps({int year = AppConstants.defaultYear}) =>
      _apiClient.getList(
        Uri.parse('${ApiConstants.burningManBaseUrl}/camp?year=$year'),
      );
}
