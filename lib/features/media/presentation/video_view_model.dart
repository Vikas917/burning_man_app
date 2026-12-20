import 'package:flutter/foundation.dart';

class VideoViewModel extends ChangeNotifier {
  bool isLiked = false;
  bool isShared = false;
  final List<String> comments = [];

  void toggleLike() {
    isLiked = !isLiked;
    notifyListeners();
  }

  void toggleShare() {
    isShared = !isShared;
    notifyListeners();
  }

  void addComment(String comment) {
    if (comment.trim().isEmpty) return;
    comments.add(comment.trim());
    notifyListeners();
  }
}

