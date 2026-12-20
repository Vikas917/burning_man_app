import 'package:burning_man_app/features/users/data/user_repository.dart';
import 'package:flutter/foundation.dart';

class UserViewModel extends ChangeNotifier {
  UserViewModel(this.repository);

  final UserRepository repository;
  List<dynamic> users = [];
  bool isLoading = false;
  String? errorMessage;

  Future<void> fetchUsers() async {
    isLoading = true;
    errorMessage = null;
    notifyListeners();
    try {
      users = await repository.fetchUsers();
    } catch (error) {
      errorMessage = error.toString();
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }
}

