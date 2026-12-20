import 'package:flutter/foundation.dart';

class ShortsViewModel extends ChangeNotifier {
  int currentIndex = 0;

  void selectIndex(int index) {
    currentIndex = index;
    notifyListeners();
  }
}

