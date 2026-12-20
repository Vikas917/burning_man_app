import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class ProfileRepository {
  ProfileRepository({FirebaseAuth? auth, FirebaseFirestore? firestore})
      : _auth = auth ?? FirebaseAuth.instance,
        _firestore = firestore ?? FirebaseFirestore.instance;

  final FirebaseAuth _auth;
  final FirebaseFirestore _firestore;

  Stream<Map<String, dynamic>?> userStream() {
    final user = _auth.currentUser;
    if (user == null) return const Stream.empty();
    return _firestore
        .collection('users')
        .doc(user.uid)
        .snapshots()
        .map((snapshot) => snapshot.data());
  }

  User? get currentUser => _auth.currentUser;

  Future<Map<String, dynamic>?> loadProfile() async {
    final user = _auth.currentUser;
    if (user == null) return null;
    final snapshot = await _firestore.collection('users').doc(user.uid).get();
    return snapshot.data();
  }

  Future<void> updateProfile({String? username, String? email, String? oldPassword, String? newPassword}) async {
    final user = _auth.currentUser;
    if (user == null) return;

    if (username != null && username.isNotEmpty) {
      await _firestore.collection('users').doc(user.uid).update({'username': username});
    }

    if (email != null && email.isNotEmpty && email != user.email) {
      if (oldPassword == null || oldPassword.isEmpty) {
        throw FirebaseAuthException(code: 'requires-recent-login', message: 'Re-authentication required');
      }
      final credential = EmailAuthProvider.credential(email: user.email!, password: oldPassword);
      await user.reauthenticateWithCredential(credential);
      await user.verifyBeforeUpdateEmail(email);
      await _firestore.collection('users').doc(user.uid).update({'email': email});
    }

    if (newPassword != null && newPassword.isNotEmpty) {
      if (oldPassword == null || oldPassword.isEmpty) {
        throw FirebaseAuthException(code: 'requires-recent-login', message: 'Re-authentication required');
      }
      final credential = EmailAuthProvider.credential(email: user.email!, password: oldPassword);
      await user.reauthenticateWithCredential(credential);
      await user.updatePassword(newPassword);
    }
  }

  Future<void> signOut() => _auth.signOut();
}

