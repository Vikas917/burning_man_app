import 'package:burning_man_app/features/profile/repositories/profile_repository.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';

class ProfileViewModel extends ChangeNotifier {
  ProfileViewModel(this.repository);

  final ProfileRepository repository;
  Map<String, dynamic>? profile;
  bool isBusy = false;
  String? errorMessage;

  Stream<Map<String, dynamic>?> get userStream => repository.userStream();

  bool get isGoogleUser {
    final user = repository.currentUser;
    return user?.providerData.any((info) => info.providerId == 'google.com') ?? false;
  }

  User? get user => repository.currentUser;
  String get email => repository.currentUser?.email ?? '';

  Future<void> loadProfile() async {
    isBusy = true;
    notifyListeners();
    try {
      profile = await repository.loadProfile();
    } catch (error) {
      errorMessage = error.toString();
    } finally {
      isBusy = false;
      notifyListeners();
    }
  }

  Future<bool> updateProfile({String? username, String? email, String? oldPassword, String? newPassword}) async {
    isBusy = true;
    errorMessage = null;
    notifyListeners();
    try {
      await repository.updateProfile(username: username, email: email, oldPassword: oldPassword, newPassword: newPassword);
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
}

