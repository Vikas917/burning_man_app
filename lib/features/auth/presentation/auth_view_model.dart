import 'package:burning_man_app/features/auth/data/auth_repository.dart';
import 'package:flutter/foundation.dart';

class AuthViewModel extends ChangeNotifier {
  AuthViewModel(this.repository);

  final AuthRepository repository;
  bool isBusy = false;
  String? errorMessage;

  Future<bool> signIn(String email, String password) async {
    isBusy = true;
    errorMessage = null;
    notifyListeners();
    try {
      await repository.signInWithEmail(email, password);
      isBusy = false;
      notifyListeners();
      return true;
    } catch (error) {
      isBusy = false;
      errorMessage = error.toString();
      notifyListeners();
      return false;
    }
  }

  Future<bool> signUp(String username, String email, String password) async {
    isBusy = true;
    errorMessage = null;
    notifyListeners();
    try {
      await repository.signUpWithEmail(username, email, password);
      isBusy = false;
      notifyListeners();
      return true;
    } catch (error) {
      isBusy = false;
      errorMessage = error.toString();
      notifyListeners();
      return false;
    }
  }

  Future<bool> signInWithGoogle() async {
    isBusy = true;
    errorMessage = null;
    notifyListeners();
    try {
      final credential = await repository.signInWithGoogle();
      isBusy = false;
      notifyListeners();
      return credential != null;
    } catch (error) {
      isBusy = false;
      errorMessage = error.toString();
      notifyListeners();
      return false;
    }
  }

  Future<bool> resetPassword(String email) async {
    isBusy = true;
    errorMessage = null;
    notifyListeners();
    try {
      await repository.resetPassword(email);
      isBusy = false;
      notifyListeners();
      return true;
    } catch (error) {
      isBusy = false;
      errorMessage = error.toString();
      notifyListeners();
      return false;
    }
  }

  Future<void> signOut() => repository.signOut();

  bool get isLoggedIn => repository.currentUser != null;
}

