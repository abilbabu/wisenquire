import 'package:flutter/material.dart';

class ClickActioncontroller with ChangeNotifier {
  int _selectedIndex = 0;
  bool _isDrawerOpen = false;
  int get selectedIndex => _selectedIndex;
  bool get isDrawerOpen => _isDrawerOpen;

  void changeTab(int index) {
    _selectedIndex = index;
    notifyListeners();
  }

  void setDrawerOpen(bool isOpen) {
    _isDrawerOpen = isOpen;
    notifyListeners();
  }
}
