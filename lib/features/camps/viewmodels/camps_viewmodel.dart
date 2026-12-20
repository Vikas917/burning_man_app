import 'package:burning_man_app/core/constants/app_constants.dart';
import 'package:burning_man_app/features/camps/repositories/camps_repository.dart';
import 'package:flutter/foundation.dart';

class CampsViewModel extends ChangeNotifier {
  CampsViewModel(this.repository);

  final CampsRepository repository;
  List<dynamic> campItems = [];
  bool isLoading = false;
  String? errorMessage;

  Future<void> fetchCamps({int year = AppConstants.defaultYear}) async {
    isLoading = true;
    errorMessage = null;
    notifyListeners();
    try {
      campItems = await repository.fetchCamps(year: year);
    } catch (error) {
      errorMessage = error.toString();
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }
}


