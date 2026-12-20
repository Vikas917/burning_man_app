import 'package:flutter/foundation.dart';

class HomeViewModel extends ChangeNotifier {
  int _selectedIndex = 0;

  int get selectedIndex => _selectedIndex;

  void selectIndex(int index) {
    if (index < 0 || index >= 5 || index == _selectedIndex) return;
    _selectedIndex = index;
    notifyListeners();
  }
}

